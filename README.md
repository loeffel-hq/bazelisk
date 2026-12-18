# Bazelisk

A minimal, multi-arch (linux/amd64 + linux/arm64) image with [bazelisk](https://github.com/bazelbuild/bazelisk) as `bazel`.

```
ghcr.io/loeffel-hq/bazelisk:latest
```

It contains only what bazel itself needs to run: glibc, libstdc++, libgcc_s, bash and the ca certificates (debian trixie).
No compilers, no python, no git: everything else has to come hermetically from bazel, so a build that relies on the host fails here first.
bazelisk downloads the bazel version of `.bazelversion`.

## Image

`//cmd/bazelisk:bazelisk_image` (`cmd/bazelisk/BUILD.bazel`), the debian packages are pinned to a snapshot in `MODULE.bazel`.

## Push

`bazel run //deployments/production:production_bazelisk_image_push` pushes the image with the tag `latest`; the pipeline does it on `main`.
Pin the image by its digest.
