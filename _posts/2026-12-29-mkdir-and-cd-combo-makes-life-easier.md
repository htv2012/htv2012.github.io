---
layout: post
title: Mkdir And Cd Combo Makes Life Easier
description: Combine mkdir and cd
tags:
  - bash
  - shell
  - linux
---

Working in Linux terminals, we often need to create a directory and jump to it:

```bash
mkdir my-dir
cd my-dir
```

For deeper directory structure, we can also use the `-p` flag:

```bash
mkdir -p path/to/new/directory
cd !$
```
The `!$` shortcut saves some typing. However, in all cases, we need to issue 2 commands: `mkdir` and `cd`.

To make life easier, we can combine these two commands into a bash/zsh function:

```bash
mcd() {
    mkdir -p "$1"
    cd "$1"
    ls
}
```

The `mkdir` command uses the `-p` flag, which has two effects:

1. It allows the creation of nested directories
2. It does not display an error message when one or more directories in the hierarchy already exists

The `cd` command is self-explatory, but why `ls`? In the case the destination already existed, it might contain some files. The `ls` command in this case will show its file contents.

This is a small bash/zsh function, but it saves time. If you like it, put it into your `~/.bashrc` or `~/.zshrc` file
