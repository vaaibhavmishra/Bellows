<div align="center">
  
# 🪗 Bellows

**Turn your MacBook into a digital harmonium.**  
*Pump the lid to build air pressure, hold chords on the keyboard, and shape your phrasing in real-time.*

[![macOS](https://img.shields.io/badge/macOS-12.0+-000000?style=for-the-badge&logo=apple&logoColor=white)](https://apple.com/macos)
[![Objective-C](https://img.shields.io/badge/Objective--C-100000?style=for-the-badge&logo=apple&logoColor=white)](https://developer.apple.com/library/archive/documentation/Cocoa/Conceptual/ProgrammingWithObjectiveC/Introduction/Introduction.html)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg?style=for-the-badge)](https://opensource.org/licenses/MIT)

</div>

---

## ✨ Features

- **💻 Hardware Bellows:** Uses your MacBook's internal lid angle sensor. Flapping the lid translates directly to air pressure and volume!
- **🎹 Stage-Ready Sounds:** Built with 40 high-quality harmonium sound samples for an authentic, rich tone.
- **🎼 Multiple Scales:** Easily lock your keyboard to specific scales including Major (Bilaval), Natural Minor, Kafi, Bhairavi, and Minor Pentatonic.
- **📖 Dual Notation:** Switch between standard Western notation (C4, D#4) and traditional Sargam (Sa, Re, Ga).
- **🎛️ Timbre Control:** Shape your output on the fly with Warm, Bright, and Vintage tone presets.
- **🌬️ Max Air Mode:** Don't have a supported lid sensor? Toggle "Max Air" to play continuously without needing to move the lid.

---

## 🎮 How to Play

### 1. Pump the Bellows
Open and close your laptop lid slightly to "pump" air into the instrument. The faster you move it, the more pressure you build, directly increasing the volume. Just like a real harmonium, if you stop pumping, the sound will naturally fade out.

### 2. Play the Keys
Use the right side of your keyboard. The app includes an on-screen visualizer to show you exactly which notes correspond to which keys based on your selected scale.

**Default Mapping:**
- **White Keys (Lower):** `M`, `,`, `.`, `/`, `J`, `K`, `L`, `;`, `'`
- **Black Keys (Upper):** `U`, `I`, `O`, `P`, `[`, `]`

---

## 🚀 Installation

1. Head over to the [Releases](../../releases) page.
2. Download the latest `Bellows.dmg` or `Bellows.app.zip`.
3. Drag **Bellows.app** to your `/Applications` folder.
4. Launch the app and start playing!

*(Note: Because this app interacts with your lid sensor directly, macOS might prompt you for necessary hardware permissions.)*

---

## 🛠️ Building from Source

Want to tinker with the code, add new scales, or try different samples? 

1. **Clone the repository:**
   ```bash
   git clone https://github.com/pranavgawaii/bellows.git
   cd bellows
   ```
2. **Open in Xcode:**
   Open the `.xcodeproj` file or the working directory in Xcode.
3. **Build & Run:**
   Select your local Mac as the build target and hit the `Play` button (⌘R).

---

## 🙏 Credits & Acknowledgements

This project stands on the shoulders of giants and is an evolution of prior open-source explorations into macOS hardware:

- **Sam Gold** for creating the original [LidAngleSensor](https://github.com/samgold1/LidAngleSensor) utility. His incredible work reverse-engineering the lid sensor made this entirely possible.
- **Rocktopus101** for creating [Hingemonium](https://github.com/Rocktopus101/Hingemonium), which first brilliantly adapted Sam's sensor into a digital harmonium. 
- **Pranav Gawai** for further refining the concept and user interface into this project.

---

<div align="center">
  Made with 🎵 and a bit of madness.
</div>
