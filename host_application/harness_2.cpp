#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <fstream>
#include <iostream>
#include <vector>

#include <fcntl.h>
#include <unistd.h>
#include <xrt/xrt_device.h>
#include <xrt/xrt_bo.h>
#include <xrt/xrt_kernel.h>
#include <experimental/xrt_ip.h>

#include "bfs.hpp"
#include "support.hpp"

#include <iostream>
#include <iomanip>

static inline void print_bo_addr(const char* name, const xrt::bo& bo)
{
    std::cout << std::left << std::setw(20) << name
              << " addr = 0x"
              << std::hex << bo.address()
              << std::dec << "\n";
}

// -------------------------------------------------------------------
// MAIN
// -------------------------------------------------------------------
int main(int argc, char* argv[])
{
    if (argc < 3) {
        std::cerr << "Uso: ./host kernel.xclbin input.data\n";
        return 1;
    }

    const char* xclbin_path = argv[1];
    const char* input_file  = argv[2];

    std::cout << "[1] Apro " << input_file << "\n";
    int fd = open(input_file, O_RDONLY);
    assert(fd > 0 && "Errore apertura input.data");

    // Alloco buffer input
    char* data = (char*)malloc(INPUT_SIZE);
    assert(data != nullptr && "Out of memory");

    std::cout << "[2] Parsing input.data...\n";
    input_to_data(fd, data);
    close(fd);

    // Cast a struct bench_args_t
    bench_args_t* data_v1 = (bench_args_t*) data;

    // Inizializzazione FPGA
    std::cout << "[3] Apertura device 0...\n";
    auto device = xrt::device(0);
    auto uuid   = device.load_xclbin(xclbin_path);
    auto krnl   = xrt::kernel(device, uuid, "panda");

    // Code per queue1/queue2
    node_index_t queue1[N_NODES + 32];
    node_index_t queue2[N_NODES + 32];
    std::memset(queue1, 0, sizeof(queue1));
    std::memset(queue2, 0, sizeof(queue2));

    // ----------------------------------------------------------
    // Allocazione buffer
    // ----------------------------------------------------------
    std::cout << "[4] Allocazione buffer\n";
        // ----------------------------------------------------------
    // Allocazione buffer (BO) - dichiarazione
    // ----------------------------------------------------------
    std::cout << "[4] Allocazione buffer\n";

    // -------------------------
    // NODES
    const size_t nodes_bytes = sizeof(data_v1->nodes);
    const size_t nodes_half  = nodes_bytes / 2;

    auto bo_nodes_0 = xrt::bo(device, nodes_half, krnl.group_id(0));
    auto bo_nodes_1 = xrt::bo(device, nodes_half, krnl.group_id(7));

    // -------------------------
    // EDGES
    const size_t edges_bytes = sizeof(data_v1->edges);
    const size_t edges_half  = edges_bytes / 2;

    auto bo_edges_0 = xrt::bo(device, edges_half, krnl.group_id(1));
    auto bo_edges_1 = xrt::bo(device, edges_half, krnl.group_id(8));

    // -------------------------
    // LEVEL
    const size_t level_bytes = sizeof(data_v1->level);
    const size_t level_half  = level_bytes / 2;

    auto bo_level_0 = xrt::bo(device, level_half, krnl.group_id(3));
    auto bo_level_1 = xrt::bo(device, level_half, krnl.group_id(9));

    // -------------------------
    // LEVEL_COUNTS
    const size_t level_counts_bytes = sizeof(data_v1->level_counts);
    const size_t level_counts_half  = level_counts_bytes / 2;

    auto bo_level_counts_0 = xrt::bo(device, level_counts_half, krnl.group_id(4));
    auto bo_level_counts_1 = xrt::bo(device, level_counts_half, krnl.group_id(10));

    // -------------------------
    // QUEUE1 (host-side array "queue1")
    const size_t queue1_bytes = sizeof(queue1);
    const size_t queue1_half  = queue1_bytes / 2;

    auto bo_queue1_0 = xrt::bo(device, queue1_half, krnl.group_id(5));
    auto bo_queue1_1 = xrt::bo(device, queue1_half, krnl.group_id(11));

    // -------------------------
    // QUEUE2 (host-side array "queue2")
    const size_t queue2_bytes = sizeof(queue2);
    const size_t queue2_half  = queue2_bytes / 2;

    auto bo_queue2_0 = xrt::bo(device, queue2_half, krnl.group_id(6));
    auto bo_queue2_1 = xrt::bo(device, queue2_half, krnl.group_id(12));

    // -------------------------
    // NODES

    const std::byte* nodes_p = reinterpret_cast<const std::byte*>(data_v1->nodes);

    bo_nodes_0.write(nodes_p,            nodes_half, 0);
    bo_nodes_1.write(nodes_p + nodes_half, nodes_half, 0);

    // -------------------------
    // EDGES


    const std::byte* edges_p = reinterpret_cast<const std::byte*>(data_v1->edges);

    bo_edges_0.write(edges_p,            edges_half, 0);
    bo_edges_1.write(edges_p + edges_half, edges_half, 0);

    // -------------------------
    // LEVEL

    const std::byte* level_p = reinterpret_cast<const std::byte*>(data_v1->level);

    bo_level_0.write(level_p,            level_half, 0);
    bo_level_1.write(level_p + level_half, level_half, 0);

    // -------------------------
    // LEVEL_COUNTS

    const std::byte* level_counts_p = reinterpret_cast<const std::byte*>(data_v1->level_counts);

    bo_level_counts_0.write(level_counts_p,                  level_counts_half, 0);
    bo_level_counts_1.write(level_counts_p + level_counts_half, level_counts_half, 0);

    // -------------------------
    // QUEUE1 (host-side array "queue1")

    const std::byte* queue1_p = reinterpret_cast<const std::byte*>(queue1);

    bo_queue1_0.write(queue1_p,             queue1_half, 0);
    bo_queue1_1.write(queue1_p + queue1_half, queue1_half, 0);

    // -------------------------
    // QUEUE2 (host-side array "queue2")

    const std::byte* queue2_p = reinterpret_cast<const std::byte*>(queue2);

    bo_queue2_0.write(queue2_p,             queue2_half, 0);
    bo_queue2_1.write(queue2_p + queue2_half, queue2_half, 0);


    // ----------------------------------------------------------
    // Copia CPU -> FPGA
    // ----------------------------------------------------------
    std::cout << "[5] Copia dati su FPGA\n";


    std::cout << "\n[4.1] Indirizzi BO (device / AXI)\n";

    print_bo_addr("nodes_0",        bo_nodes_0);
    print_bo_addr("edges_0",        bo_edges_0);
    print_bo_addr("level_0",        bo_level_0);
    print_bo_addr("level_counts_0", bo_level_counts_0);
    print_bo_addr("queue1_0",       bo_queue1_0);
    print_bo_addr("queue2_0",       bo_queue2_0);

    print_bo_addr("nodes_1",        bo_nodes_1);
    print_bo_addr("edges_1",        bo_edges_1);
    print_bo_addr("level_1",        bo_level_1);
    print_bo_addr("level_counts_1", bo_level_counts_1);
    print_bo_addr("queue1_1",       bo_queue1_1);
    print_bo_addr("queue2_1",       bo_queue2_1);

    uint32_t nodes = 
    uint32_t edges = 
    uint32_t level = 
    uint32_t level_counts = 
    uint32_t leve
    std::cout << "\n";
    // ----------------------------------------------------------
    // Lancio kernel
    // ----------------------------------------------------------
    std::cout << "[6] Lancio kernel BFS...\n";

    auto run = krnl(
        bo_nodes_0,
        bo_edges_0,
        data_v1->starting_node,
        bo_level_0,
        bo_level_counts_0,
        bo_queue1_0,
        bo_queue2_0,
        bo_nodes_1, 
        bo_edges_1, 
        bo_level_1,
        bo_level_counts_1,
        bo_queue1_1,
        bo_queue2_1
    );

    run.wait();
    std::cout << "[7] Kernel completato.\n";

    // ----------------------------------------------------------
    // Copia FPGA -> CPU
    // ----------------------------------------------------------
    bo_level_0.sync(XCL_BO_SYNC_BO_FROM_DEVICE);
    bo_level_counts_0.sync(XCL_BO_SYNC_BO_FROM_DEVICE);

    bo_level_0.read(data_v1->level);
    bo_level_counts_0.read(data_v1->level_counts);

    // ----------------------------------------------------------
    // Scrittura output.data
    // ----------------------------------------------------------
    std::cout << "[8] Scrittura output.data tramite data_to_output...\n";

    int out_fd = open("output.data", O_WRONLY | O_CREAT | O_TRUNC, 0666);

    assert(out_fd > 0 && "Couldn't open output.data file");
    data_to_output(out_fd, data);
    close(out_fd);

    std::cout << "[9] Fine esecuzione harness.\n";

    free(data); 
    return 0;
}

