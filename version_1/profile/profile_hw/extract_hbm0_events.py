#!/usr/bin/env python3

import csv
import os
from collections import defaultdict

import matplotlib

matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.ticker import FuncFormatter


INPUT_CSV = "device_trace_0.csv"
OUTPUT_CSV = "device_trace_hbm0_events.csv"
OUTPUT_PNG = "device_trace_hbm0_boxplot.png"


def parse_trace(path):
    mapping = {}
    pending = {}
    extracted = []
    section = None

    with open(path, newline="") as handle:
        reader = csv.reader(handle)
        for row in reader:
            if not row:
                continue

            label = row[0].strip()
            if label in {"HEADER", "STRUCTURE", "MAPPING", "EVENTS", "DEPENDENCIES"}:
                section = label
                continue

            if section == "MAPPING":
                if len(row) >= 2:
                    mapping[row[0].strip()] = row[1].strip()
                continue

            if section != "EVENTS":
                continue

            if len(row) < 6:
                continue

            event_type = row[4].strip()
            if event_type not in {"KERNEL_READ", "KERNEL_WRITE"}:
                continue

            try:
                event_id = int(row[0])
                parent_id = int(row[1])
                timestamp_ms = float(row[2])
            except ValueError:
                continue

            target_id = row[5].strip()
            target_name = mapping.get(target_id, target_id)
            if target_name != "HBM[0]":
                continue

            if parent_id == 0:
                pending[event_id] = {
                    "event_type": event_type,
                    "start_event_id": event_id,
                    "start_ms": timestamp_ms,
                    "target": target_name,
                }
                continue

            start = pending.get(parent_id)
            if not start or start["event_type"] != event_type:
                continue

            operation = "read" if event_type == "KERNEL_READ" else "write"
            extracted.append(
                {
                    "operation": operation,
                    "start_event_id": start["start_event_id"],
                    "end_event_id": event_id,
                    "start_ns": start["start_ms"] * 1_000_000.0,
                    "end_ns": timestamp_ms * 1_000_000.0,
                    "duration_ns": (timestamp_ms - start["start_ms"]) * 1_000_000.0,
                }
            )

    return extracted


def write_events_csv(path, rows):
    fieldnames = [
        "operation",
        "start_event_id",
        "end_event_id",
        "start_ns",
        "end_ns",
        "duration_ns",
    ]
    with open(path, "w", newline="") as handle:
        writer = csv.DictWriter(handle, fieldnames=fieldnames)
        writer.writeheader()
        writer.writerows(rows)


def write_boxplot(path, rows):
    grouped = defaultdict(list)
    for row in rows:
        grouped[row["operation"]].append(row["duration_ns"])

    labels = ["read", "write"]
    data = [grouped[label] for label in labels if grouped[label]]
    used_labels = [label for label in labels if grouped[label]]

    fig, ax = plt.subplots(figsize=(8, 5))
    ax.boxplot(data, tick_labels=used_labels, showfliers=False)
    ax.set_title("HBM[0] transfer duration distribution")
    ax.set_ylabel("Duration (ns)")
    ax.ticklabel_format(axis="y", style="plain", useOffset=False)
    ax.yaxis.set_major_formatter(FuncFormatter(lambda value, _: f"{value:.3f}"))
    ax.grid(axis="y", linestyle=":", alpha=0.5)
    fig.tight_layout()
    fig.savefig(path, dpi=180)
    plt.close(fig)


def main():
    base_dir = os.path.dirname(os.path.abspath(__file__))
    rows = parse_trace(os.path.join(base_dir, INPUT_CSV))
    if not rows:
        raise SystemExit("No HBM[0] read/write events found.")

    write_events_csv(os.path.join(base_dir, OUTPUT_CSV), rows)
    write_boxplot(os.path.join(base_dir, OUTPUT_PNG), rows)

    counts = defaultdict(int)
    for row in rows:
        counts[row["operation"]] += 1

    print(f"Generated {OUTPUT_CSV} with {len(rows)} paired events.")
    for label in sorted(counts):
        print(f"{label}: {counts[label]}")
    print(f"Generated {OUTPUT_PNG}.")


if __name__ == "__main__":
    main()
