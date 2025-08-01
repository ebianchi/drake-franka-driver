# -*- mode: python -*-
# vi: set ft=python :

def pinocchio_repository():
    native.new_local_repository(
        name = "pinocchio",
        path = "/opt/openrobots",
        build_file = "//tools/workspace/pinocchio:package.BUILD.bazel",
    )
