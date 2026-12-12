#!/usr/bin/env bash
set -euo pipefail
: "${ANDROID_NDK_HOME:?Set ANDROID_NDK_HOME to Android NDK r30}"
: "${ANDROID_HOME:?Set ANDROID_HOME to the Android SDK}"
: "${LITERT_ANDROID_PREBUILTS:?Set LITERT_ANDROID_PREBUILTS to the locally provisioned arm64 libraries}"
[[ $# == 1 ]] || { echo "usage: $0 OUTPUT_DIRECTORY" >&2; exit 64; }
prebuilts=$(realpath "$LITERT_ANDROID_PREBUILTS")
output=$(realpath -m "$1")
source_root=$(cd "$(dirname "$0")" && pwd)
target=kotlin/java/com/google/ai/edge/litertlm/jni
cd "$source_root"
(
    cd "$prebuilts"
    sha256sum --check "$source_root/android-prebuilts.sha256"
)
for library in libGemmaModelConstraintProvider.so libwebgpu_dawn.so; do
    install -m 0644 "$prebuilts/$library" "prebuilt/android_arm64/$library"
done
export ANDROID_SDK_ROOT="$ANDROID_HOME"
export USE_BAZEL_VERSION=7.6.1
startup=(--batch)
if [[ -n ${BAZEL_OUTPUT_USER_ROOT:-} ]]; then
    startup+=(--output_user_root="$BAZEL_OUTPUT_USER_ROOT")
fi
options=()
if [[ -n ${BAZEL_REPOSITORY_CACHE:-} ]]; then
    options+=(--repository_cache="$BAZEL_REPOSITORY_CACHE")
fi
"${BAZEL:-bazel}" "${startup[@]}" build --config=android_arm64 \
    --jobs="${BAZEL_JOBS:-4}" --linkopt=-Wl,-z,max-page-size=16384 \
    "${options[@]}" "//$target:litertlm_jni"
mkdir -p "$output"
cp -L "bazel-bin/$target/liblitertlm_jni.so" "$output/"
printf '%s\n' "$(realpath bazel-bin)" > "$output/bazel-bin.path"
