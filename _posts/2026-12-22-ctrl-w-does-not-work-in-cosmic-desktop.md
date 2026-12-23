---
layout: post
title: Ctrl+W Does Not Work in Cosmic Desktop
date: 2026-12-22
categories: [linux, cosmic]
---

![Compose Key Settings](/assets/images/disable-compose-key.png)

I'm new to the Cosmic desktop and there is one thing which bugs me: In
Firefox, ctrl+w does not seem to work--it does not close the current
tab at all. At first, I thought the problem was with Firefox, but soon
found that ctrl+w does not work with other apps as well.

Eventually, I found a setting in the Cosmic desktop which is reponsible
for this behavior: The compose key, which allows the user to type such
characters as the copyright symbol. The default compose key is the right
ctrl key. By disabling this feature, ctrl+w finally works as intended.
By the way, I have a habit of typing ctrl+w using the right ctrl key.
That means if I use the left ctrl, it will not be affected.

In order to disable the compose key:

1. Open the settings
2. Select "Input Devices"
3. Select "Keyboard"
4. Select "Compose Key"
5. Select "None"

In the last step, I can select any key other than the right ctrl key,
but I do not have any need for this feature, so I selected "None" to
disable it.

