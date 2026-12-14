import os, json, base64, shutil, threading
import tkinter as tk
from tkinter import filedialog
from tkinterdnd2 import DND_FILES, TkinterDnD
from http.server import HTTPServer, BaseHTTPRequestHandler
from PIL import Image, ImageDraw, ImageFont

# Store fonts inside AppData so OneDrive never interferes!
FONT_DIR = os.path.join(os.environ.get("LOCALAPPDATA", os.path.expanduser("~")), "CustomsFontsRoblox")
os.makedirs(FONT_DIR, exist_ok=True)

class FontHandler(BaseHTTPRequestHandler):
    def log_message(self, format, *args):
        pass

    def do_GET(self):
        fonts = sorted([f for f in os.listdir(FONT_DIR) if f.lower().endswith((".ttf", ".otf"))])
        self.send_response(200)
        self.send_header("Content-Type", "application/json")
        self.end_headers()
        self.wfile.write(json.dumps({"fonts": fonts}).encode())

    def do_POST(self):
        length = int(self.headers.get("Content-Length", 0))
        data = json.loads(self.rfile.read(length))
        font_path = os.path.join(FONT_DIR, data["font"])
        text = data.get("text", "Hello")
        size = int(data.get("size", 72))
        color = tuple(data.get("color", [255, 255, 255, 255]))

        font = ImageFont.truetype(font_path, size)
        dummy = Image.new("RGBA", (1, 1))
        bbox = ImageDraw.Draw(dummy).textbbox((0, 0), text, font=font)
        w = max(1, bbox[2] - bbox[0] + 20)
        h = max(1, bbox[3] - bbox[1] + 20)

        img = Image.new("RGBA", (w, h), (0, 0, 0, 0))
        ImageDraw.Draw(img).text((10 - bbox[0], 10 - bbox[1]), text, font=font, fill=color)

        raw_b64 = base64.b64encode(img.tobytes()).decode("ascii")
        self.send_response(200)
        self.send_header("Content-Type", "application/json")
        self.end_headers()
        self.wfile.write(json.dumps({"w": w, "h": h, "pixels": raw_b64}).encode())

threading.Thread(target=lambda: HTTPServer(("127.0.0.1", 28491), FontHandler).serve_forever(), daemon=True).start()

# Drag-and-Drop GUI
root = TkinterDnD.Tk()
root.title("Customs Fonts Bridge")
root.geometry("340x210")
root.configure(bg="#1a1a20")
root.attributes("-topmost", True)

status_var = tk.StringVar()

def refresh_count():
    count = len([f for f in os.listdir(FONT_DIR) if f.lower().endswith((".ttf", ".otf"))])
    status_var.set(f"{count} font(s) loaded & synced with Roblox Studio")

def import_files(paths):
    added = 0
    for p in paths:
        p = p.strip("{}")
        if os.path.isfile(p) and p.lower().endswith((".ttf", ".otf", ".ftt")):
            name = os.path.basename(p)
            if name.lower().endswith(".ftt"):
                name = name[:-4] + ".ttf"
            shutil.copy2(p, os.path.join(FONT_DIR, name))
            added += 1
    refresh_count()
    if added > 0:
        drop_lbl.config(text=f"Added {added} font(s)!\nDrop more .ttf / .otf files anytime", fg="#00e68a")

def on_drop(event):
    import_files(root.tk.splitlist(event.data))

def browse_files():
    files = filedialog.askopenfilenames(filetypes=[("Font Files", "*.ttf *.otf *.ftt")])
    if files:
        import_files(files)

drop_lbl = tk.Label(
    root,
    text="Bring here your Fonts\n\nDrag & Drop .ttf / .otf files here\nor click to browse",
    bg="#252834",
    fg="#dcebff",
    font=("Segoe UI", 11, "bold"),
    relief="ridge",
    bd=2,
    cursor="hand2"
)
drop_lbl.pack(fill="both", expand=True, padx=14, pady=(14, 8))
drop_lbl.drop_target_register(DND_FILES)
drop_lbl.dnd_bind("<<Drop>>", on_drop)
drop_lbl.bind("<Button-1>", lambda e: browse_files())

tk.Label(root, textvariable=status_var, bg="#1a1a20", fg="#9aa0b0", font=("Segoe UI", 9)).pack(pady=(0, 10))
refresh_count()
root.mainloop()
