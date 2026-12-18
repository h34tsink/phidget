# Phidget User Guide & Help

Welcome to **Phidget**, your 3D jumping-spider (*Phidippus* × *Maratus*) desktop companion for Windows. Phidget lives directly on your monitors alongside your apps—crawling window edges and interior panels, playing fetch, helping spot typos, learning your work rhythms, and acting as an embodied AI assistant when you want one.

---

## 1. Quick Start & Controls

| Action | What Happens |
| --- | --- |
| **Left-click Phidget** | Makes him hop cheerfully in place |
| **Left-drag Phidget** | Pick him up, carry him on silk, or drop him onto any window edge |
| **Mouse wheel over him** | Gentle scroll strokes pet him (`Heart`); fast strokes startle him |
| **Right-click Phidget / Tray icon** | Opens the main quick-action menu |
| **Left-click Tray icon** | Summons Phidget to your cursor (or recalls him home if away via Webhole) |
| **Double-click empty desktop** | Summons Phidget (and friends) to that spot |
| **`Ctrl + Alt + P`** | Opens the **Quick-Action Radial Wheel** & clipboard strip |
| **`Ctrl + Alt + H`** | **Boss Key** — instantly hides or restores spiders, webs, and sound effects |
| **`Ctrl + Alt + Space`** | Toggles the **Personal Assistant** window |
| **`Ctrl + Alt + V`** | Shows your current clipboard image or text snip to Phidget |
| **`Ctrl + Alt + Enter`** | Accepts the top typo suggestion while a question bar is open |
| **`Ctrl + Alt + Z`** | Undoes the most recent automatic typo fix |
| **`Esc`** | Closes Settings, Assistant, Stats, Journal, Animation Studio, or Help |

---

## 2. Desktop Play, Toys & Arcade Games

Open **Right-Click → Play & Toys** or press **`Ctrl + Alt + P`** to start any activity:

- **Fetch & Corner-Web Hoops:** Toss a **Silk Web-Ball**, **Bouncy Marble**, **Firefly Decoy**, or **Paper Glider**. Grab and throw it with the mouse; bounce or bank it into a corner web for **Bank Shot**, **Long Shot**, and **Clean Swish** Silk XP bonuses!
  - *Tip:* Right-click any active toy on the desktop to remove it immediately, or open **Stats & Cleanup...** to clear toys, silk lines, or larder cocoons.
- **Firefly Frenzy (30s):** Team up with Phidget to swat drifting fireflies, wrap them in silk, and rack up score & XP.
- **Lighthearted Mischief & Hunts:** Phidget can chase your cursor, briefly tug it away (`Steal Mouse Cursor`), nibble a copy of a desktop icon (`Steal a Desktop Icon`), gently interact with interior app buttons/splitters (`Explore Active App`), or pluck an interesting word from screen OCR (`Hunt a Screen Word`).
  - Disable any individual prank anytime in **Settings → Behavior & Play**, or turn on **Click-Through (Do Not Disturb)** when you need clicks to pass straight through overlays.
- **Focus Buddy Sprints:** Start a **5 / 15 / 25 / 45 min** calm sprint from **Right-Click → Focus Buddy**. Phidget puts on tiny glasses, quiets mischief, and weaves a subtle golden arc in the corner until your breather.

---

## 3. Customizing Phidget, Wardrobe & Animation Studio

- **Profiles & Coat Presets (`Settings → Appearance`):** Create multiple saved profiles (stored in `%USERPROFILE%\.deskbuddy\profiles\`), choose jumping-spider morphs, adjust markings/iridescence/fuzz highlight, or swap **Silk Themes**.
- **3D Wardrobe & Colors (`Settings → Wardrobe & Colors`):** Equip headwear (Cat Ears, Wizard Hat, Crown, Propeller), face gear, back gear (Cape, Fairy Wings, Jetpack), leg gear (Neon Anklets, Pom-Poms, Knight Greaves, Mecha-01 Servos), or customize individual part colors live.
- **Journal & Loadout (`Right-Click → Journal & Trophies...`):** Earn Silk XP through play, typo catches, hoops, fireflies, and webholes to unlock all 8 **Instar Ranks**—or toggle **Sandbox Unlock-All** to try every coat and accessory right away.
- **Animation Studio + Model Tweaks (`Right-Click → Animation Studio...`):**
  - **Animations Tab:** Orbit in 3D, scrub frame-by-frame in slow motion, inspect all 8 7-segment IK leg skeletons (`Show Bones`), preview emote glyphs, or trigger moves live on your desktop Phidget.
  - **Model Tweaks Tab:** Adjust **Eye Size / Spacing**, **Head Size / Width / Forward offset**, **Abdomen Size / Waist Gap**, and **Leg Length / Thickness / Front Legs (I)** live on the 3D stage and save non-destructively per profile.

---

## 4. Brain & Behaviors (`Settings → Brain & Behaviors`)

Phidget has both an inspectable visual rule graph and local adaptive memory:

- **Visual Behavior Graph (`GraphEdit`):**
  - **Cyan nodes (Sensors):** App Switch, User Idle, Typing Burst, Cursor Near, Chat Event, Scroll Petted, Fault Detected, Periodic Pulse.
  - **Violet nodes (Conditions):** Stat Check, Not Focusing, Respect App Habit, Cooldown Gate, Random Chance.
  - **Mint nodes (Actions):** Show Emote, Play Animation, Spawn Toy, Hunt Word, Explore Window, Chat Check-In, Run Self-Check.
  - Watch **gold borders** highlight active chains in real time as Phidget thinks! Toggle any node on/off, tweak values, drag ports from right -> left to rewire, click **`+ Add Node`** to invent new behaviors, switch between **Balanced Default / Cozy Focused / Playful Chaotic** presets, or click **Auto-Layout**.
- **Adaptive Memory & Learned Habits:**
  - Phidget observes your app focus rhythms (dialling down mischief when you're calmly coding), learns your favorite toys & play styles, and remembers active hours.
  - Review learned items in plain English anytime—click **Pin** to lock a preference, **Forget** a single item, or **Reset Learned Memory** cleanly.
  - **Privacy Guard:** Excluded apps and custom privacy keywords are strictly filtered out and never recorded.

---

## 5. Embodied Personal Assistant (`Ctrl + Alt + Space`)

When opened, Phidget physically joins the conversation: scuttling to perch on the Assistant window rim, glancing toward the chat while you type or he thinks, displaying a live status pill (`Thinking...`, `Perched nearby`, etc.), and reacting with diegetic emotes when replies, approvals, or errors arrive.

- **Chat & Vision:** Drag-and-drop images/text files onto the Assistant, press **`Ctrl + V`** / **`Ctrl + Alt + V`** to inspect clipboard snips, or click **Look Here** to grab a screenshot right around Phidget (filtered by Privacy Guard).
- **Gemini & Local Ollama (`Settings → AI & Assistant`):**
  - Enter a **Gemini API key** (from Google AI Studio) or set `GEMINI_API_KEY` for Assistant chat and vision. Click **Test Gemini** to verify.
  - Or run **Ollama** locally (`http://127.0.0.1:11434`) for Typo Patrol disambiguation, or choose **None** for zero-AI local spellcheck.
- **Google Workspace (`Settings → Workspace`):** Optionally connect Gmail & Calendar via Desktop OAuth Client ID. Proposed actions never execute automatically—review and **Approve / Reject** them in **Assistant → Approvals**.

---

## 6. Squad (Multi-Spider) & Cross-PC Webholes

- **Squad (`Settings → Squad`):** Invite up to **8** extra companion spiders with unique coats, quirks, names, and wardrobe gear. They wave, race in cursor chases, pass toys, score alley-oop web hoops, and join group dance-offs.
- **Webholes (`Settings → Webholes`):** Link multiple PCs on your **LAN** (`UDP 47910`) or **Tailscale** tailnet (`TCP 47911` with optional Shared Secret):
  - Auto-detects online Tailscale/LAN peers and turns a corner web into an animated Webhole portal.
  - Send Phidget or a friend across to another PC (with optional **House-Sitter** swap), **Peek** at what they're perched near, send a **Tug / Emote / Note**, and left-click the tray icon anytime to call Phidget home (often bringing back a souvenir word cocoon).

---

## 7. Self-Diagnosis, Health Checks & Feedback Reporting

- **Stats & Cleanup (`Right-Click → Stats & Cleanup...`):** Inspect live world-reactive stats, lifetime counters, cleanup buttons, and the **Self-Diagnostics & Health** panel.
- **Wrench Alert & Safe Self-Healing:** If Phidget detects repeated errors (overlay drift, AI timeout, Webhole disconnect), he shows a non-intrusive wrench emote. Click **Run Self-Check** or any one-click repair (**Reset Overlays**, **Reload AI**, **Re-probe Webholes**, **Revalidate Profile**).
- **Approval-Gated Feedback Reporter (`Settings → Brain & Behaviors` or `Draft Report...`):**
  1. Pick **Bug Report**, **Fix Suggestion**, or **Feature Suggestion** and click **Generate Draft**.
  2. Optionally add a repro note/idea or click **Polish with AI** (Gemini).
  3. Review the editable Markdown preview—API keys, OAuth secrets, Bearer tokens, local usernames (`C:\Users\...`), and Privacy Guard keywords are automatically stripped (including any manual edits you make before exporting or submitting).
  4. Choose **Save Locally** (`%USERPROFILE%\.deskbuddy\reports\`), **Copy Markdown**, **Open GitHub Issue** (opens in browser for final review), or **Submit via `gh` CLI...** (asks confirmation first). Nothing is ever sent automatically.

---

## 8. Local Storage & Troubleshooting FAQ

All data stays local under `%USERPROFILE%\.deskbuddy\`:
- `godot-settings.json` — global settings
- `profiles\*.json` — spider appearance, wardrobe, and Model Tweaks proportions
- `data\brain-graph.json` & `data\brain-memory.json` — saved Behavior Graph & Adaptive Memory
- `data\diagnostics.json` & `reports\` — sanitized diagnostic summary & exported Markdown reports

**FAQ**
- **I can't click something underneath a spider or toy:** Hold or toggle **Click-Through (Do Not Disturb)** from right-click/tray or press `Ctrl + Alt + P`, or right-click a toy to dismiss it.
- **Auto-Pause triggered during a game/video:** Fullscreen apps pause spiders cleanly by default; disable `Auto-pause in fullscreen` under **Behavior & Play** if you prefer otherwise.
- **Phidget isn't detecting typos in a specific app:** Check **Typo Patrol → Excluded apps** and confirm the app exposes standard UIA text or screen OCR isn't blocked by Privacy Guard.
- **Updates on source checkout vs. installer:** Installed / Portable copies can auto-update with SHA-256 verification under **General & System → Updates**; running from a Git checkout notifies you to pull or download from GitHub Releases.
