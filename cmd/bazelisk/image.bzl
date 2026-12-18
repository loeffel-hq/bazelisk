load("//:vars.bzl", "docker_registry")

def image():
    return docker_registry + "/loeffel-hq/bazelisk"
