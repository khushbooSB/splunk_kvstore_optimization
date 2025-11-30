# Splunk KV Store Optimization (CSV → KV Store, O(n²) → O(1))

This repository demonstrates how migrating a CSV lookup to a KV Store lookup
reduces lookup complexity from O(n²) to O(1) and drastically improves execution
time in a production Splunk environment.

## Repository structure

```
splunk-kvstore-optimization/
│
├── README.md
├── inputs/
│   └── sample_events.log
├── kvstore/
│   ├── collections.conf
│   └── transforms.conf
├── spl/
│   ├── before_optimization.spl
│   └── after_optimization.spl
└── scripts/
    └── upload_kv_data.sh
```

## Dataset used (example)
- 2.4 million input events (representative)
- 180,000 enrichment records

## Performance Benchmarks (representative)

| Metric | CSV Lookup | KV Store Lookup | Improvement |
|--------|------------|------------------|-------------|
| Search Runtime | 7–9 min | 11–14 sec | ~95% faster |
| Lookup Time (Search Inspector) | ~210 sec | ~1.4 sec | -99.3% |
| Dashboard Load Time | 20–25 sec | 2–3 sec | ~88% faster |
| Alert Latency | Up to 4 min delay | 0 sec delay | Fully resolved |
| CPU Utilization | ~85% | ~30% | -55% |

## How to use this repo (instructions)
1. Upload `kvstore/collections.conf` and `kvstore/transforms.conf` to your Splunk app's `default` or `local` directory as appropriate.
2. Create the KV Store collection using Splunk Web or REST API.
3. Populate the collection via REST (example in `scripts/upload_kv_data.sh`) or `inputlookup` replacement.
4. Run the `spl/before_optimization.spl` and `spl/after_optimization.spl` searches in your environment to compare behavior.

## Notes
- The provided numbers are representative of the production case described in the accompanying LinkedIn post; your environment and data distribution will affect absolute numbers.
- This repository is intended as a reproducible demonstration and reference. It does not contain live Splunk app packaging (.spl) or binary installers.
