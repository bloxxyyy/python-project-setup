# Common Utilities Library

This directory contains the `common` library, a collection of reusable Python utilities shared across various applications and services within the Python Playground Project monorepo.

## Table of Contents

- [Introduction](#introduction)
- [Features](#features)
- [How to Use](#how-to-use)
- [Dependencies](#dependencies)

## Introduction

The `common` library is designed to encapsulate shared logic and helper functions that can be imported and utilized by other workspace members, such as the `api` service. This promotes code reuse and maintains consistency across the project.

## Features

Currently, the `common` library provides the following utility:

-   `get_greeting()`: A simple function that returns a greeting string.

## How to Use

To use utilities from this library in another Python package within the workspace (e.g., `apps/api`), you can import them directly:

**Example (e.g., in `apps/api/src/api/main.py`):**

```python
from common.utils import get_greeting

# ...
# message = get_greeting()
# ...
```

This is made possible by `uv`'s workspace configuration, which ensures `common` is available to other workspace members that declare it as a dependency.

## Dependencies

The `common` library currently has no external Python dependencies beyond the standard library.