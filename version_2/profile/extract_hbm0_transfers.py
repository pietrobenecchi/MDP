#!/usr/bin/env python3

import argparse
import csv
import re
from decimal import Decimal, InvalidOperation, ROUND_HALF_UP
from pathlib import Path


HBM_GROUP_RE = re.compile(r"^(?P<port>[^,]+)-(?P<memory>HBM\[\d+\])(?:\((?P<bundle>.+)\))?$")
NS_PER_MS = Decimal("1000000")


def ms_to_ns(value: str) -> int:
    return int((Decimal(value) * NS_PER_MS).to_integral_value(rounding=ROUND_HALF_UP))


def decimal_to_str(value: Decimal) -> str:
    text = format(value, "f")
    if "." in text:
        text = text.rstrip("0").rstrip(".")
    return text or "0"


def parse_row_mapping(trace_path: Path) -> dict[int, dict[str, str]]:
    row_mapping: dict[int, dict[str, str]] = {}
    section = None
    current_hbm_group = None

    with trace_path.open(newline="") as handle:
        reader = csv.reader(handle)
        for row in reader:
            if not row:
                continue

            label = row[0].strip()
            if label in {"HEADER", "STRUCTURE", "MAPPING", "EVENTS", "DEPENDENCIES"}:
                section = label
                if label != "STRUCTURE":
                    current_hbm_group = None
                continue

            if section != "STRUCTURE":
                continue

            if label == "Group_Start" and len(row) >= 2:
                match = HBM_GROUP_RE.match(row[1].strip())
                if not match:
                    current_hbm_group = None
                    continue

                bundle = match.group("bundle") or match.group("port")
                current_hbm_group = {
                    "port_name": match.group("port"),
                    "memory": match.group("memory"),
                    "bundle_name": bundle,
                }
                continue

            if label == "Group_End":
                current_hbm_group = None
                continue

            if label == "Static_Row" and current_hbm_group and len(row) >= 3:
                try:
                    row_id = int(row[1].strip())
                except ValueError:
                    continue

                channel_name = row[2].strip().lower()
                if channel_name.startswith("read"):
                    operation = "read"
                elif channel_name.startswith("write"):
                    operation = "write"
                else:
                    continue

                if current_hbm_group["memory"] != "HBM[0]":
                    continue

                row_mapping[row_id] = {
                    "operation": operation,
                    "bundle_name": current_hbm_group["bundle_name"],
                    "port_name": current_hbm_group["port_name"],
                    "memory": current_hbm_group["memory"],
                }

    return row_mapping


def extract_transfers(trace_path: Path) -> list[dict[str, object]]:
    row_mapping = parse_row_mapping(trace_path)
    pending: dict[int, dict[str, object]] = {}
    extracted: list[dict[str, object]] = []
    section = None

    with trace_path.open(newline="") as handle:
        reader = csv.reader(handle)
        for row in reader:
            if not row:
                continue

            label = row[0].strip()
            if label in {"HEADER", "STRUCTURE", "MAPPING", "EVENTS", "DEPENDENCIES"}:
                section = label
                continue

            if section != "EVENTS" or len(row) < 5:
                continue

            try:
                event_id = int(row[0].strip())
                parent_id = int(row[1].strip())
                row_id = int(row[3].strip())
                timestamp_ms_raw = row[2].strip()
                timestamp_ms = Decimal(timestamp_ms_raw)
                timestamp_ns = ms_to_ns(timestamp_ms_raw)
            except (ValueError, InvalidOperation):
                continue

            row_info = row_mapping.get(row_id)
            if not row_info:
                continue

            event_type = row[4].strip()
            if event_type not in {"KERNEL_READ", "KERNEL_WRITE"}:
                continue

            if parent_id == 0:
                pending[event_id] = {
                    "start_event_id": event_id,
                    "operation": row_info["operation"],
                    "bundle_name": row_info["bundle_name"],
                    "port_name": row_info["port_name"],
                    "memory": row_info["memory"],
                    "start_ms": timestamp_ms,
                    "start_ns": timestamp_ns,
                    "row_id": row_id,
                }
                continue

            start = pending.get(parent_id)
            if not start or start["row_id"] != row_id:
                continue

            duration_ms = timestamp_ms - start["start_ms"]
            extracted.append(
                {
                    "start_event_id": start["start_event_id"],
                    "end_event_id": event_id,
                    "operation": start["operation"],
                    "bundle_name": start["bundle_name"],
                    "port_name": start["port_name"],
                    "memory": start["memory"],
                    "start_ns": start["start_ns"],
                    "end_ns": timestamp_ns,
                    "duration_ns": decimal_to_str(duration_ms * NS_PER_MS),
                }
            )

    return extracted


def write_csv(output_path: Path, rows: list[dict[str, object]]) -> None:
    fieldnames = [
        "start_event_id",
        "end_event_id",
        "operation",
        "bundle_name",
        "port_name",
        "memory",
        "start_ns",
        "end_ns",
        "duration_ns",
    ]
    with output_path.open("w", newline="") as handle:
        writer = csv.DictWriter(handle, fieldnames=fieldnames)
        writer.writeheader()
        writer.writerows(rows)


def default_output_path(input_path: Path) -> Path:
    return input_path.with_name(f"{input_path.stem}_hbm0_transfers.csv")


def build_parser() -> argparse.ArgumentParser:
    parser = argparse.ArgumentParser(
        description="Extract HBM[0] read/write transfers from an XRT device trace."
    )
    parser.add_argument("input_csv", type=Path, help="Path to the input device trace CSV")
    parser.add_argument(
        "-o",
        "--output",
        type=Path,
        help="Path to the output CSV. Default: <input>_hbm0_transfers.csv",
    )
    return parser


def main() -> None:
    args = build_parser().parse_args()
    input_path = args.input_csv.resolve()
    output_path = (args.output or default_output_path(input_path)).resolve()

    rows = extract_transfers(input_path)
    if not rows:
        raise SystemExit(f"No HBM[0] read/write transfers found in {input_path}.")

    write_csv(output_path, rows)
    print(f"Generated {output_path} with {len(rows)} HBM[0] transfers.")


if __name__ == "__main__":
    main()
