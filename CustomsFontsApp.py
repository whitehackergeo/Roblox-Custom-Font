import os
import json
import base64
import shutil
import threading
import tkinter as tk
from tkinter import filedialog
from tkinterdnd2 import DND_FILES, TkinterDnD
from http.server import HTTPServer, BaseHTTPRequestHandler
from PIL import Image, ImageDraw, ImageFont

FONT_DIR = os.path.join(os.environ.get("LOCALAPPDATA", os.path.expanduser("~")), "CustomsFontsRoblox")
os.makedirs(FONT_DIR, exist_ok=True)


def list_fonts():
    return sorted([f for f in os.listdir(FONT_DIR) if f.lower().endswith((".ttf", ".otf"))])


class FontHandler(BaseHTTPRequestHandler):
    def log_message(self, format, *args):
        pass

    def do_GET(self):
        self.send_response(200)
        self.send_header("Content-Type", "application/json")
        self.end_headers()
        self.wfile.write(json.dumps({"fonts": list_fonts()}).encode())

    def do_POST(self):
        length = int(self.headers.get("Content-Length", 0))
        data = json.loads(self.rfile.read(length))
        font_name = data.get("font", "")
        font_path = os.path.join(FONT_DIR, font_name)
        if not os.path.isfile(font_path):
            self.send_response(404)
            self.end_headers()
            return

        text = data.get("text", "Hello")
        size = max(12, min(250, int(data.get("size", 72))))
        outline = max(0, min(12, int(data.get("outline", 0))))
        color = tuple(data.get("color", [255, 255, 255, 255]))
        outline_color = tuple(data.get("outlineColor", [0, 0, 0, 255]))

        font = ImageFont.truetype(font_path, size)
        dummy = Image.new("RGBA", (1, 1))
        bbox = ImageDraw.Draw(dummy).textbbox((0, 0), text, font=font, stroke_width=outline)
        pad = 12 + outline
        w = max(1, bbox[2] - bbox[0] + pad * 2)
        h = max(1, bbox[3] - bbox[1] + pad * 2)

        img = Image.new("RGBA", (w, h), (0, 0, 0, 0))
        draw = ImageDraw.Draw(img)
        draw.text(
            (pad - bbox[0], pad - bbox[1]),
            text,
            font=font,
            fill=color,
            stroke_width=outline,
            stroke_fill=outline_color,
        )

        raw_b64 = base64.b64encode(img.tobytes()).decode("ascii")
        self.send_response(200)
        self.send_header("Content-Type", "application/json")
        self.end_headers()
        self.wfile.write(json.dumps({"w": w, "h": h, "pixels": raw_b64}).encode())


threading.Thread(
    target=lambda: HTTPServer(("127.0.0.1", 28491), FontHandler).serve_forever(),
    daemon=True
).start()

root = TkinterDnD.Tk()
root.title("Customs Fonts Bridge v2")
root.geometry("360x240")
root.configure(bg="#18181d")
root.attributes("-topmost", True)

status_var = tk.StringVar()


def refresh_ui():
    fonts = list_fonts()
    status_var.set(f"{len(fonts)} font(s) ready for Roblox Studio")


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
    refresh_ui()
    if added > 0:
        drop_lbl.config(text=f"Imported {added} font(s)!\nDrop more .ttf / .otf files anytime", fg="#00e68a")


def clear_fonts():
    for f in list_fonts():
        try:
            os.remove(os.path.join(FONT_DIR, f))
        except OSError:
            pass
    refresh_ui()
    drop_lbl.config(text="Cleared all fonts.\nDrag & drop .ttf / .otf files here", fg="#dcebff")


def on_drop(event):
    import_files(root.tk.splitlist(event.data))


def browse_files():
    files = filedialog.askopenfilenames(filetypes=[("Font Files", "*.ttf *.otf *.ftt")])
    if files:
        import_files(files)


drop_lbl = tk.Label(
    root,
    text="Bring here your Fonts\n\nDrag & drop .ttf / .otf files here\nor click to browse",
    bg="#242734",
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

bottom = tk.Frame(root, bg="#18181d")
bottom.pack(fill="x", padx=14, pady=(0, 12))

tk.Label(bottom, textvariable=status_var, bg="#18181d", fg="#9aa0b0", font=("Segoe UI", 9)).pack(side="left")
tk.Button(
    bottom,
    text="Clear All",
    command=clear_fonts,
    bg="#2e2e38",
    fg="#ff8585",
    relief="flat",
    padx=8,
    pady=2,
    cursor="hand2"
).pack(side="right")

refresh_ui()
root.mainloop()
