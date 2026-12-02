# Claude Code handoff: source-only port optimization

## Goal
Analyze and improve this copy of the VIctory-NVIDIA port source for the user's PC, then build a separate custom `victory.exe` if the code changes compile.

## Target PC and current result
- CPU: AMD Ryzen 7 5700X (8 cores)
- GPU: NVIDIA GeForce RTX 5060 Ti, 16 GB VRAM
- RAM: 32 GB
- Current reported performance: about 10 FPS

## Strict scope
- Work only inside this project copy: `C:\Users\belal\Desktop\GTA\VIctory-NVIDIA-5060Ti-ClaudeCode`.
- Analyze and edit only the port's source code, project documentation, and build configuration in this folder.
- Do not open, inspect, hash, copy, move, modify, or launch any game executable, dump, save, game config, game log, or game asset.
- Do not access any path outside this project folder, including the original project checkout and the user's game folder.
- Do not ask the user to upload or copy game files into the project.
- Do not claim the game is playable or faster without in-game validation. The user will test a built executable manually and can report FPS or F3 readings.

## Project context
This repository is an Xbox Series compatibility layer with a Windows graphics/runtime backend. It is not the game's source code and cannot turn the Xbox executable into a wholly native Windows game through a simple AI conversion. The practical task is to inspect and optimize this layer for the user's hardware, preserving compatibility and image correctness.

## Workflow
1. Read the source and existing performance notes before proposing changes.
2. Identify likely CPU, GPU, synchronization, memory, or shader bottlenecks from code and existing diagnostics.
3. Make focused, reversible edits in this copy only. Do not weaken visual correctness or stability just to raise a synthetic number.
4. Build a separate executable in this copy and report exactly what changed and what was not verified.
5. If game-specific measurement is needed, stop before accessing game files and tell the user what data they can collect manually.

## Existing files
- `AI_HANDOFF.md`: this task summary.
- `target/diag/victory.exe`: the diagnostics build prepared from the current source, if present.
- `docs/findings.md`: prior performance measurements and bottleneck investigations.
