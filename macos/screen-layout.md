# My Mac screen layout

Dec 16, 2026 · @Adi Rozenson

My preferred arrangement of displays and apps, for when macOS forgets it.

## Displays (left to right)

| Position | Display | Resolution | Apps, in order |
| --- | --- | --- | --- |
| Left | DELL S2725QC (external) | 4K, set to 1920×1080 looks | **Cursor**, filling the screen |
| Center | MacBook built-in (Color LCD), main display | 2560×1664 Retina | Terminal (open while this was captured) |
| Right | DELL S2725QC (external) | 4K, set to 1920×1080 looks | **Google Chrome**, "Adi (Work)" profile, AuspeX tab group, filling the screen |

## Display arrangement

In System Settings → Displays → Arrange:

- The MacBook is the **main display** (it has the menu bar) and sits in the middle, lower than the two monitors.
- **Left Dell:** to the left of the MacBook, its top edge about 645 points above the MacBook's top.
- **Right Dell:** to the right of the MacBook, its top edge about 543 points above the MacBook's top. So it sits about 100 points lower than the left Dell.

## Other desktops (Spaces)

This capture covers only the desktop that was active. Apps on other Spaces or in full-screen mode aren't included yet.

## Re-capture the layout

Paste this into Terminal to list the displays and every open window with its position:

```
system_profiler SPDisplaysDataType | grep -E "^ {8}[^ ].*:$|Resolution|Main Display"; echo "-----"; osascript -l JavaScript -e '
const se = Application("System Events"); const out = [];
se.processes.whose({backgroundOnly:false})().forEach(p => { try {
  p.windows().forEach(w => out.push(p.name()+" | "+w.name()+" | pos "+w.position()+" | size "+w.size()));
} catch(e){} }); out.join("\n");'
```

Positions are relative to the MacBook's top-left corner. A negative x means a window is on the left monitor, and an x of 1470 or more means it's on the right monitor.
