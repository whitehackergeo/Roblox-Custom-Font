# 🎨 Customs Fonts for Roblox Studio

![Roblox Studio](https://img.shields.io/badge/Roblox%20Studio-Plugin-00A2FF?style=for-the-badge&logo=roblox&logoColor=white)
![Python](https://img.shields.io/badge/Python-3.10%2B-3776AB?style=for-the-badge&logo=python&logoColor=white)
![License](https://img.shields.io/badge/License-MIT-00C853?style=for-the-badge)

**Customs Fonts** lets you use `.ttf`, `.otf`, and `.ftt` font files in published Roblox games. ✨ Drag and drop font files into the Python desktop bridge (`CustomsFontsApp.py`), type text inside the Roblox Studio plugin (`Main.lua`), customize styling and layout options, and publish `ImageLabel` elements with a persistent `rbxassetid://` that every player can see in-game. 🚀

---

## 💡 Why This Exists

Loading font files locally into Roblox Studio's `content/fonts` folder only works on your own machine, resets across Studio updates, and does not appear for players in a published experience (see the [Roblox DevForum guide on custom font files](https://devforum.roblox.com/t/how-to-actually-load-custom-font-files-ttfotf-in-studio-and-use-them/4524733) for context on local font workflows). **Customs Fonts** bridges local font rendering with `EditableImage` and `AssetService:CreateAssetAsync` so custom typography can be published as a live `rbxassetid://` asset. 🛠️

---

## ✨ Key Features

- 🖱️ **Drag-and-Drop Font Import:** Drop `.ttf`, `.otf`, or `.ftt` files into **Customs Fonts Bridge** (or click to browse), storing fonts under `LocalAppData` to avoid OneDrive and folder path conflicts.
- 🔄 **Live Studio Sync:** Polls the local bridge (`http://127.0.0.1:28491`) every second while **Customs Fonts v2** is open so newly added fonts appear automatically.
- 🎨 **Typography & Layout Controls:** Configure font size (`12`–`250`), outline thickness (`0`–`12`), `BG Transparency` (`0`–`1`, defaulting to `0`), position alignment (`Center` or `Top-Left`), and color presets (`White`, `Gold`, `Red`, `Cyan`, `Green`, `Purple`, `Black`).
- ⚡ **One-Click Generation & Auto-Publish:** Writes rendered pixels into an `EditableImage`, inserts an `ImageLabel` into your selected `ScreenGui` or `Frame` (or creates `CustomFontsGui` under `StarterGui`), and publishes via `AssetService:CreateAssetAsync` when **Auto-Publish** is `ON`.
- ↩️ **Undo / Redo Support:** Records `ChangeHistoryService` waypoints before and after inserting or publishing elements so `Ctrl + Z` works cleanly.

---

## 📁 Repository Structure

```text
Customs-Fonts-Roblox/
|-- README.md
|-- LICENSE
|-- requirements.txt
|-- CustomsFontsApp.py
\-- Main.lua
```

---

## 📖 Setup & Usage

### 🐍 1. Run the Python Bridge

1. Install **Python 3.10+** from [python.org](https://www.python.org/downloads/).
2. Open a terminal inside the repository folder and install dependencies:
   -- `pip install -r requirements.txt`
3. Start the desktop bridge:
   -- `python CustomsFontsApp.py`
   A floating window titled **Customs Fonts Bridge** opens and listens on `http://127.0.0.1:28491`.
   <img width="482" height="367" alt="Customs Fonts Bridge window" src="https://github.com/user-attachments/assets/6d3a6e71-5126-446d-8db5-3e7f20228e8d" />

---

### ⚙️ 2. Configure Roblox Studio & Install the Local Plugin

1. Open your place in **Roblox Studio**.
2. Go to **Home -> Game Settings -> Security**, enable **Allow HTTP Requests**, and save.
3. Go to **File -> Beta Features**, enable **CreateAssetAsync Luau API**, and restart Roblox Studio if prompted.
4. In **Explorer**, insert a **Folder** named `CustomsFontsPlugin` inside `ServerStorage`, insert a **Script** named `Main` inside it, and paste `Main.lua`.
5. Right-click `CustomsFontsPlugin` and select **Save as Local Plugin...**, then save.

---

### 🖋️ 3. Add Fonts & Generate `ImageLabel` UI

1. Drag and drop `.ttf`, `.otf`, or `.ftt` files into **Customs Fonts Bridge** (or click the window to browse).
2. Open the **Plugins** tab in Roblox Studio and click **Customs Fonts** to open **Customs Fonts v2**.
3. Wait for the banner to turn green and display your loaded fonts.
4. Choose your **Font**, set **Size** (`12`–`250`), **Outline** (`0`–`12`), **BG Transparency** (`0`–`1`, default `0`), **Pos** (`Center` or `Top-Left`), and **Color**.
5. Keep **Auto-Publish: ON** so the plugin uploads the asset and replaces the local `EditableImage` reference with `rbxassetid://`.
6. Select a `ScreenGui` or `Frame` in **Explorer** (optional—a `CustomFontsGui` is created if none is selected), type your text, and click **Generate & Add ImageLabel**.
7. Once the status label displays `Published! ID: rbxassetid://...`, click **File -> Publish to Roblox** so all players see the updated UI in-game.

---

### 🖼️ Plugin & Script Preview

<img width="453" height="642" alt="Customs Fonts v2 plugin widget" src="https://github.com/user-attachments/assets/0ce0cc00-341f-474f-81f1-1c0a232045bd" />

<img width="1911" height="707" alt="Roblox Studio plugin and script view" src="https://github.com/user-attachments/assets/be05be61-bd9e-4646-ae71-e921282ecf01" />

---

## 🛠️ Troubleshooting

| Issue | Fix |
| :--- | :--- |
| 🔴 **Plugin banner stays red** | Verify `CustomsFontsApp.py` is running and **Allow HTTP Requests** is enabled in **Game Settings -> Security**. |
| ⚠️ **Publish fails or errors** | Sign into Roblox Studio, save as a **Local Plugin**, and enable **CreateAssetAsync Luau API** in **File -> Beta Features**. |
| 👀 **Players cannot see text in-game** | Keep **Auto-Publish: ON** so `ImageLabel` uses a published `rbxassetid://` rather than a local session preview, then click **File -> Publish to Roblox**. |

---

## 📄 License

Distributed under the **MIT License**. See `LICENSE` for details.
