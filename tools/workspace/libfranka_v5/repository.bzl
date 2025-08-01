# -*- mode: python -*-
# vi: set ft=python :

load(
    "@drake//tools/workspace:github.bzl",
    "github_archive",
)

def libfranka_v5_repository(
        name,
        mirrors = None):
    github_archive(
        name = name,
        repository = "frankarobotics/libfranka",
        commit = "09385a5a619d5445bda461b3a89a62d6fa40a59a",
        sha256 = "f6569d522ba8fe70f74879593ef3eb29f66e242dbf92f42419cf248654de9dc0",  # noqa
        build_file = "//tools/workspace/libfranka_v5:package.BUILD.bazel",  # noqa
        mirrors = mirrors,
        patch_args = ["-p1"],
        patches = [
            "@//tools/workspace/libfranka_v5:franka_fmt7_compat.patch",
        ],
    )
