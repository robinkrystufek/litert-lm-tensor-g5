# Android arm64 JNI for the Tensor G5 companion

This private source mirror derives from [upstream LiteRT-LM v0.20.2](https://github.com/google-ai-edge/LiteRT-LM/tree/5a1cfa11ddc9c46c81a9641224ab4204c1ae8f83). Its source-history commits retain upstream attribution and topology where possible. Commit IDs changed when runtime binaries, model fixtures and related binary artifacts were removed from history. Use the public repository for the original upstream refs and optional test assets. See [the complete original-to-filtered commit map](UPSTREAM-COMMIT-MAP.tsv). An all-zero filtered SHA identifies a commit removed during filtering.

The local changes preserve the tested Kotlin JNI compatibility, NPU executor and cache changes, and exported APIs used by the [G5 companion](https://github.com/robinkrystufek/tensor-g5-companion). The companion is a separate executable. The source base retains its Apache 2.0 license and copyright notices.

Use Linux with Bazel 7.6.1 or Bazelisk, Android SDK platform 35 and the Android NDK r30. Put the Android arm64 constraint provider and Dawn libraries from the matching upstream release in a directory you provision locally. The known hashes are in `android-prebuilts.sha256`. Upstream distributes these named files via Git LFS. The build also fetches the dependencies pinned in the upstream Bazel workspace.

```sh
export ANDROID_HOME=/path/to/android-sdk
export ANDROID_NDK_HOME=/path/to/android-ndk-r30
export LITERT_ANDROID_PREBUILTS=/path/to/android-arm64-prebuilts
bash build-android-jni.sh "$PWD/out"
```

The output contains the arm64 JNI library and the location of the Bazel-generated headers. Build the companion with the same checkout and these outputs.
