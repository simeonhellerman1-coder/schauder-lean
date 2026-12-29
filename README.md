# Schauder fixed-point theorem in Lean 4

Standalone formalization of Brouwer and Schauder fixed-point theorems. See `Schauder.Public.compact_image_fixed_point` and `schauder_fixed_point` in Schauder.lean.

## Build and audit

Requires Lean 4.19.0 and Mathlib v4.19.0.

```sh
lake update
lake exe cache get
lake build Schauder
lake env lean audit/Audit.lean
```

## Provenance

Source and 84-target manifest transferred from [certified R14](https://github.com/simeonhellerman1-coder/emb-lean-verification/tree/9b755bc3a8996b84f86e7ca3b01f18df55d01767), [original successful workflow](https://github.com/simeonhellerman1-coder/emb-lean-verification/actions/runs/52349950853). The upstream MIT notice for Math_XMUM's Scarf machinery is preserved in the source. Licensing of the remaining contributions is pending rights-holder approval. No novelty claim is made.
