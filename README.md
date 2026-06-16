# Headroom Runtime Assets Mirror

Public `.7z` mirror for the small set of Hugging Face assets needed by the
Headroom ONNX runtime when direct Hugging Face access is blocked or unavailable.

This repo intentionally stores **no raw model files**. The assets are inside
32 MiB split archive volumes named `headroom-runtime-assets.7z.001`, `headroom-runtime-assets.7z.002`, and
so on.

Install 7-Zip first:

```bash
brew install p7zip
```

Extract manually:

```bash
git clone --depth 1 https://github.com/pankaj28843/headroom-runtime-assets.git /tmp/headroom-runtime-assets
7z x -y -o/tmp/headroom-runtime-assets/extracted \
  /tmp/headroom-runtime-assets/headroom-runtime-assets.7z.001
```

Upstream assets:

- https://huggingface.co/chopratejas/kompress-v2-base
- https://huggingface.co/answerdotai/ModernBERT-base

Both upstream repositories reported `apache-2.0`, non-gated, non-private
metadata when this mirror was prepared. See `THIRD_PARTY_NOTICES.md`.
