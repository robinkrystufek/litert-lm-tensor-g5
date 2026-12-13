# Android JNI provenance

This is a locally compiled build of [LiteRT-LM](https://github.com/google-ai-edge/LiteRT-LM), copyright Google LLC and upstream contributors. Distribution is under the terms of the adjacent [Apache License 2.0](LICENSE). The release uses source revision [`ce3399a0269db601d95ad73bf1b9acbbfb7339d3`](https://github.com/robinkrystufek/litert-lm-tensor-g5/tree/ce3399a0269db601d95ad73bf1b9acbbfb7339d3). Consult the source for individual copyright and license notices. The Android toolchain and Bazel dependency versions are listed in the [build guide](STANDALONE-ANDROID.md) and the pinned source's build files.

Changes against the filtered upstream base preserve the Android JNI template and model-resource API and the NPU executor's cache and embedder integration. The corresponding modified runtime files are listed in the [source commit](https://github.com/robinkrystufek/litert-lm-tensor-g5/commit/ce3399a0269db601d95ad73bf1b9acbbfb7339d3). Upstream attribution and the original-to-filtered mapping remain in the repository.

The JNI file dynamically links the constraint provider. The separately provisioned Google constraint provider, Dawn and installed Tensor runtime are external dependencies. Their provenance and the upstream-download hashes are in [the build guide](STANDALONE-ANDROID.md).
