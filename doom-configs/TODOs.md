# TODOs

A quick file acting as a note for a refactor that I want to do.
Any agent referencing this file during an activity must submit a git commit upon
the completion of any task they undertake.
No subsequent task may start until the previous is:

1. completed
2. validated
3. documented

## Determine Best Practice

Research what the doom config dir best practices are.
Document said best practices in `doom-config-best-practices.md`.

## Questions to Answer

Ensure the best practices includes best practices on:

1. Template placement
2. Directory name for the dir holding user copied in `.el` files.
   I believe it is `lisp` but I am not sure.
3. Directory name for my scripts that either
   a. Provide my own targeted configurations without cluttering `configs.el`
   b. Wrap copied in `.el` files

## In file TODOs

Go through comments with TODO and determine best practices address them.
For unaddressed TODOs either:

1. research and document the answers to each
2. make the requested change

## Updating Methods

Some of those `.el` file instructions dictate one copy them into place.
These copied files exist in the doom-configs directory.

Research whether or not my installation copies them in or if they exist already.
Write `doom-configs-update.sh` to check each `lisp/*.el` file for updates.
