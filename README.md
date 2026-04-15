# Docker Task

This folder contains a Docker task that builds an image from `ubuntu:24.04`.

## Files

- `Dockerfile` — Docker build definition for the task.
- `task_description.md` — task specification with requirements and expected results.

## Purpose

The image should:

- use `ubuntu:24.04`
- install `curl`, `git`, and `xz-utils`
- clone `https://github.com/vim/vim.git` into `/opt/sources/vim_project`
- download and extract `gcc-13.2.0.tar.gz` and `ncurses-6.4.tar.gz`
- keep all source files under `/opt/sources`
- remove archive files after extraction

## How to use

Build the image from this folder with:

```sh
docker build -t test_project .
```

Run the container for a quick inspection:

```sh
docker run --rm test_project
```
Or start an interactive shell to browse files inside the image:

```sh
docker run --rm -it test_project bin/bash
```
