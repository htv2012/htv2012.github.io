---
layout: post
title: A Better Environment Variable Search
date: 2026-12-24
categories: [linux, shell]
---

When we are in a Linux shell, we often need to search the environment
variables for a specific value. For example, in order to search the
environment variables for "user", regardless of case, we often need
to type:

```
printenv | grep -i user
```

This is not hard, but there must be a better command which provides:

1. Less typing
2. When invoke without any argument, displays *all* environment variables
3. With argument, search for it

The result is a simple shell function:

```
# Displays environment variables with optional search capability
e(){
    printenv | grep -E --color=auto -i "${@:-.}"
}
```

Usage:

```
e # Show all vars
e user # Search for lines containing user, regardless of case
```

The name `e` was choosen so we can type less. If this name is too
terse, we can rename it to envgrep, or something similar.
