# Docker Build Task

## Short Description

Create a Docker image using `ubuntu:24.04` that prepares a development workspace under `/opt/sources`. The image must download and extract specific source archives and clone a GitHub repository into that workspace.

## Requirements

- Use `ubuntu:24.04` as the base image.
- Install required utilities with `apt-get` during image build. At minimum, install `curl`, `git`, and `xz-utils`.
- Set the working directory to `/opt/sources` before downloading sources.
- Clone the `https://github.com/vim/vim.git` repository into a folder named `vim_project`.
- Download and extract the following archives inside `/opt/sources`:
  - `https://ftpmirror.gnu.org/gcc/gcc-13.2.0/gcc-13.2.0.tar.gz`
  - `https://invisible-mirror.net/archives/ncurses/ncurses-6.4.tar.gz`
- Keep all downloaded and cloned source content inside the `/opt/sources` directory.
- Remove any downloaded archive files after extraction to keep the image cleaner.
- Do not rely on a pre-built compiler or any external build output already present in the final image.
- Do not use a multi-stage build that deletes or hides the downloaded source files from the final image.

## Expected Results

- A `Dockerfile` should exist in the `test-task/` folder.
- The resulting image should contain the following paths:
  - `/opt/sources/vim_project/` with the cloned Vim repository
  - `/opt/sources/gcc-13.2.0/` with the extracted GCC source tree
  - `/opt/sources/ncurses-6.4/` with the extracted ncurses source tree
- Downloaded tarball files such as `gcc_src.tar.gz` and `ncurses_src.tar.gz` should be removed after extraction.

## Verification by Python Tests

Python tests will verify that:

- `test-task/Dockerfile` starts from `ubuntu:24.04`.
- The Dockerfile installs `curl`, `git`, and `xz-utils`.
- The `git clone` command uses `https://github.com/vim/vim.git` and places the checkout under `/opt/sources/vim_project`.
- The Dockerfile downloads the correct archive URLs for GCC and ncurses.
- The final image contains extracted directories `/opt/sources/gcc-13.2.0` and `/opt/sources/ncurses-6.4`.
- The downloaded archive files are removed after extraction.
