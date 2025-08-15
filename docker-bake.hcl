variable "REGISTRY" {
    default = "docker.io"
}

variable "REGISTRY_USER" {
    default = "cosmicbuffalo"
}

variable "RELEASE" {
    default = "2.4.5"
}

variable "RUNPODCTL_VERSION" {
    default = "v1.14.4"
}

group "default" {
    targets = [
        "py312-cu128-torch271"
    ]
}

group "all" {
    targets = [
        "py312-cu128-torch271",
        "py312-cu128-torch280"
    ]
}


target "py312-cu128-torch271" {
    dockerfile = "./Dockerfile"
    tags = ["${REGISTRY}/${REGISTRY_USER}/runpod-base:${RELEASE}-python3.12-cuda12.8.1-torch2.7.1"]
    args = {
        BASE_IMAGE            = "nvidia/cuda:12.8.1-cudnn-devel-ubuntu22.04"
        REQUIRED_CUDA_VERSION = "12.8"
        PYTHON_VERSION        = "3.12"
        RELEASE               = "${RELEASE}"
        INDEX_URL             = "https://download.pytorch.org/whl/cu128"
        TORCH_VERSION         = "2.7.1+cu128"
        XFORMERS_VERSION      = "0.0.31"
        RUNPODCTL_VERSION     = "${RUNPODCTL_VERSION}"
    }
    platforms = ["linux/amd64"]
    annotations = ["org.opencontainers.image.authors=${REGISTRY_USER}"]
}

target "py312-cu128-torch280" {
    dockerfile = "./Dockerfile"
    tags = ["${REGISTRY}/${REGISTRY_USER}/runpod-base:${RELEASE}-python3.12-cuda12.8.1-torch2.8.0"]
    args = {
        BASE_IMAGE            = "nvidia/cuda:12.8.1-cudnn-devel-ubuntu22.04"
        REQUIRED_CUDA_VERSION = "12.8"
        PYTHON_VERSION        = "3.12"
        RELEASE               = "${RELEASE}"
        INDEX_URL             = "https://download.pytorch.org/whl/cu128"
        TORCH_VERSION         = "2.8.0+cu128"
        XFORMERS_VERSION      = "0.0.32.post2"
        RUNPODCTL_VERSION     = "${RUNPODCTL_VERSION}"
    }
    platforms = ["linux/amd64"]
    annotations = ["org.opencontainers.image.authors=${REGISTRY_USER}"]
}
