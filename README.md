# 🎨 Customs Fonts for Roblox Studio

![Roblox Studio](https://img.shields.io/badge/Roblox%20Studio-Plugin-00A2FF?style=for-the-badge&logo=roblox&logoColor=white)
![Python](https://img.shields.io/badge/Python-3.10%2B-3776AB?style=for-the-badge&logo=python&logoColor=white)
![License](https://img.shields.io/badge/License-MIT-00C853?style=for-the-badge)

**Customs Fonts** lets you use **any `.ttf` or `.otf` font file** in your published Roblox games.  
Simply drag and drop your fonts into the lightweight Python desktop bridge, type your text inside Roblox Studio, and automatically generate & publish crisp `ImageLabel` UI elements that every player can see in-game.

---

## 💡 Why I Made This (The Story)

While building my Roblox game, I wanted to add a custom font and started searching for how to import `.ttf` / `.otf` files into Roblox Studio. I came across this [Roblox DevForum guide](https://devforum.roblox.com/t/how-to-actually-load-custom-font-files-ttfotf-in-studio-and-use-them/4524733), which showed how to load fonts locally via Studio's `content/fonts` folder, but that method resets after Studio updates and **does not show up for players in a published game**.

After realizing how complicated it is for developers to convert and use custom fonts in live Roblox games, I decided to build a dedicated tool that makes the whole workflow automatic in just a few clicks.

---

## ✨ Key Features

- **🖱️ Drag-and-Drop Font Import:** Drop `.ttf`, `.otf`, or `.ftt` files into a clean floating desktop window with no manual folder hunting or OneDrive path conflicts.
- **🔄 Real-Time Studio Sync:** Newly dropped fonts appear automatically inside your Roblox Studio plugin widget within 1 second.
- **🎨 Custom Size & Color Presets:** Adjust font size (`12` to `250`) and switch between built-in color presets (`White`, `Gold`, `Red`, `Cyan`, `Black`) before generating.
- **⚡ 1-Click `ImageLabel` & Publish:** Renders transparent text using `EditableImage`, inserts a sized `ImageLabel` into your selected `ScreenGui` or `Frame`, and triggers Roblox's asset publish dialog for a permanent `rbxassetid://`.
- **↩️ Full Undo/Redo Support:** Integrated with `ChangeHistoryService` so `Ctrl + Z` works cleanly.

---

## 📁 Repository Structure

```text
Customs-Fonts-Roblox/
├── README.md
├── LICENSE
├── requirements.txt
├── CustomsFontsApp.py
└── Main.lua
```

---

## 📖 Tutorial: Full Setup & Walkthrough

### Part 1: Set Up the Python Font Bridge
1. Make sure **Python 3.10+** is installed on your computer ([python.org](https://www.python.org/downloads/)).
2. Download or clone this repository and open a terminal (Command Prompt) inside the `Customs-Fonts-Roblox` folder.
3. Install the required libraries:
   ```bash
   pip install -r requirements.txt
   ```
4. Launch the desktop font bridge:
   ```bash
   python CustomsFontsApp.py
   ```
   A small floating window titled **Customs Fonts Bridge** will appear on your screen. 
   <img width="482" height="367" alt="image" src="https://github.com/user-attachments/assets/6d3a6e71-5126-446d-8db5-3e7f20228e8d" />



### Part 2: Install the Roblox Studio Plugin
1. Open **Roblox Studio** and load your place.
2. In the **Explorer** panel, right-click **ServerStorage** and insert a **Folder** named `CustomsFontsPlugin`.
3. Right-click `CustomsFontsPlugin`, insert a **Script** named `Main`, and paste all the code from **`Main.lua`** into it.
4. Right-click `CustomsFontsPlugin` and select **Save as Local Plugin...**, then click **Save**.
5. In the top menu, go to **Home -> Game Settings -> Security**, turn **Allow HTTP Requests** to **ON**, and click **Save**.

### Part 3: Add Your Fonts & Create Text in Studio
1. Drag and drop any `.ttf` or `.otf` font file into the **Customs Fonts Bridge** window (or click the box to browse your computer).
2. In Roblox Studio, open the **Plugins** tab at the top and click **Customs Fonts**.
3. The plugin banner will turn green and automatically load your dropped font.
4. Click the **Font** button to cycle through your fonts, enter a **Size** (for example `72`), and pick a **Color**.
5. Select a `ScreenGui` or `Frame` in **Explorer** (optional, it creates a `ScreenGui` automatically if none is selected).
6. Type your text into the box and click **Generate & Add ImageLabel**.
7. Accept the Roblox asset publish prompt so your `ImageLabel` saves with a live `rbxassetid://` that every player can see in your published game.

## PLUGIN LOOK: <img width="453" height="642" alt="image" src="https://github.com/user-attachments/assets/0ce0cc00-341f-474f-81f1-1c0a232045bd" />




### PLUGIN + SCRIPT LOOK: <img width="1911" height="707" alt="image" src="https://github.com/user-attachments/assets/be05be61-bd9e-4646-ae71-e921282ecf01" />



---

## ❓ Troubleshooting

| Issue | Fix |
| :--- | :--- |
| **Plugin banner stays red** | Make sure `CustomsFontsApp.py` is running and **Allow HTTP Requests** is enabled in **Game Settings -> Security**. |
| **`EditableImage` error on generate** | Make sure you are logged into Roblox Studio and have access to `EditableImage` and `AssetService:CreateAssetAsync` in your place settings. |
| **Players can't see the text in-game** | Accept the Roblox asset publish prompt when generating so the `ImageLabel` saves with a cloud `rbxassetid://` instead of a local preview. |

---

## 📄 License

Distributed under the **MIT License**. See `LICENSE` for more information.
