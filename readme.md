# 🎸 Chord Strummer (Godot Project)

## 🎯 Overview
This project is an interactive digital musical instrument built using Godot Engine.

It allows users to create chord progressions, control playback speed, and play them using different instruments. The system simulates guitar strumming and provides visual feedback through a fretboard-style visualizer.

---

## ✨ Features

- 🎵 Chord sequencing system
- ⏱ BPM control (speed adjustment)
- 🔄 Loop playback
- 🎸 Strumming simulation (Up / Down)
- 🧱 Per-slot chord editing (click to add/remove)
- 🎹 Instrument switching (Guitar, Piano, Violin)
- 🎨 Guitar fretboard visualizer
- 💡 Real-time interaction and visual feedback

---

## 🧠 Computational Elements

This project demonstrates:

- A custom **sequencer system** using timers
- **Pattern-based playback** of chord sequences
- **MIDI sound generation** using a SoundFont and raw MIDI messages
- Modular system design:
  - `AudioManager`
  - `SequencerManager`
  - `GuitarVisualizer`
- Use of **signals and UI interaction**
- Dynamic state-based system (auto slot filling & deletion)

---

## 🎨 Aesthetic Elements

- Interactive timeline with visual highlighting
- Guitar fretboard visualization that updates per chord
- Strumming effect simulation for more realistic sound
- Clean UI layout for musical interaction

---

## 🎮 Controls

- Click a chord → add it to the timeline
- Click a slot → remove the chord
- ▶ Play → start playback
- ■ Stop → stop and clear
- BPM Slider → adjust playback speed
- Instrument selector → change sound

---

## 🎥 Demo Video

👉 (Paste your YouTube link here)

---

## 🛠 Built With

- Godot Engine 4.x
- MIDI Player Plugin (SoundFont-based audio)

---

## 📁 Project Structure

```text
Main
├── Background
├── HeaderBar
├── ChordLibraryPanel
├── SequencerPanel
├── GuitarVisualizer
├── SequencerManager
├── MidiPlayer
└── AudioManager
```



---

## 👤 Author

Created by AidanLai

Creative Coding 2026 – AI & Data Science Students