# Android arm64 JNI for the Tensor G5 companion

The [LiteRT-LM upstream source](https://github.com/google-ai-edge/LiteRT-LM/tree/5a1cfa11ddc9c46c81a9641224ab4204c1ae8f83) provides the Apache 2.0 base. This mirror retains upstream source history and attribution. Removing binary artifacts changed the commit IDs. [Original-to-filtered commit map](UPSTREAM-COMMIT-MAP.tsv). An all-zero filtered SHA marks a commit whose only changes were removed.

The exact JNI source built for the [Tensor G5 companion](https://github.com/robinkrystufek/tensor-g5-companion) is [`ce3399a0269db601d95ad73bf1b9acbbfb7339d3`](https://github.com/robinkrystufek/litert-lm-tensor-g5/tree/ce3399a0269db601d95ad73bf1b9acbbfb7339d3). The changes preserve JNI compatibility and the NPU executor, including cache handling and APIs used by the separate companion. The Android arm64 [release library](https://github.com/robinkrystufek/litert-lm-tensor-g5/releases/tag/v0.20.2-g5.1) is 59,864,960 bytes and has SHA-256 `234c0c83295f1b9236ebd8e9e33de726b4dda4d30ab83756115cdbe527e877d3`.

## Provision and build

Use x86-64 Linux, Bazel 7.6.1 or Bazelisk, Android SDK platform 35, and Android NDK r30. Use Git to clone this repository and switch to the pin before building. With a private repository, authenticate using your usual GitHub credentials first.

```sh
git clone https://github.com/robinkrystufek/litert-lm-tensor-g5.git
cd litert-lm-tensor-g5
git switch --detach ce3399a0269db601d95ad73bf1b9acbbfb7339d3
```

Get the Android arm64 constraint provider and Dawn files from the matching [Google upstream tree](https://github.com/google-ai-edge/LiteRT-LM/tree/5a1cfa11ddc9c46c81a9641224ab4204c1ae8f83/prebuilt/android_arm64). The following downloads the Git LFS objects directly and validates the bytes. Use an empty provision directory.

```sh
export LITERT_ANDROID_PREBUILTS="$PWD/vendor-input"
mkdir -p "$LITERT_ANDROID_PREBUILTS"
upstream=https://media.githubusercontent.com/media/google-ai-edge/LiteRT-LM/5a1cfa11ddc9c46c81a9641224ab4204c1ae8f83/prebuilt/android_arm64
for dependency in libGemmaModelConstraintProvider.so libwebgpu_dawn.so; do
  curl --fail --location --silent --show-error "$upstream/$dependency" -o "$LITERT_ANDROID_PREBUILTS/$dependency" || exit
done
(cd "$LITERT_ANDROID_PREBUILTS" && sha256sum --check "$OLDPWD/android-prebuilts.sha256")
```

```sh
export ANDROID_HOME=/path/to/android-sdk
export ANDROID_NDK_HOME=/path/to/android-ndk-r30
bash build-android-jni.sh "$PWD/out"
```

The build fetches the pinned dependencies from the upstream Bazel workspace and validates the two prebuilt inputs again before linking. Set `BAZEL=bazelisk` if using Bazelisk. The output contains `liblitertlm_jni.so` and `bazel-bin.path` for the generated headers used in the [companion build](https://github.com/robinkrystufek/tensor-g5-companion#build-from-source). The device's installed Tensor runtime is used at execution.
