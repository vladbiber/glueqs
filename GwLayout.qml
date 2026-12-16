import QtQuick

// Layout page: the layout every monitor starts in, the drift canvas and the XR band.
Column {
    spacing: 0
    GwTitle { first: true; text: "LAYOUT"; sub: "Mod+N cycles bsp, scroll and drift at any time; this is where a monitor starts." }
    GwCard {
        GwRow { label: "Starting layout"; hint: "bsp tiles, scroll is a niri-style strip, drift is a free canvas"; key: "layout"
            GwChoice { key: "layout"; options: [{ v: "bsp", label: "BSP" }, { v: "scroll", label: "SCROLL" }, { v: "drift", label: "DRIFT" }] } }
        GwRow { label: "Remember the last layout"; hint: "The layout the previous session ended in wins over the one above"; key: "remember_layout"
            GwToggle { key: "remember_layout" } }
        GwRow { label: "Log in on the overview"; hint: "Every workspace and the dash in view right after login"; key: "start_in_overview"
            GwToggle { key: "start_in_overview" } }
    }
    GwTitle { text: "DRIFT CANVAS"; sub: "Only the drift layout uses these." }
    GwCard {
        GwRow { label: "Snap distance"; hint: "Windows snap to each other within this many pixels, 0 turns it off"; key: "drift_snap"; unit: "px"
            GwNumber { key: "drift_snap"; min: 0; max: 100; unit: "px" } }
        GwRow { label: "Nudge step"; hint: "How far the keyboard moves a window"; key: "drift_nudge"; unit: "px"
            GwNumber { key: "drift_nudge"; min: 1; max: 200; unit: "px" } }
        GwRow { label: "Zoom out limit"; key: "drift_zoom_min"
            GwNumber { key: "drift_zoom_min"; min: 0.05; max: 1; step: 0.05; decimals: 2; unit: "x" } }
        GwRow { label: "Zoom in limit"; key: "drift_zoom_max"
            GwNumber { key: "drift_zoom_max"; min: 1; max: 10; step: 0.5; decimals: 1; unit: "x" } }
        GwRow { label: "Zoom step"; hint: "Multiplier per zoom keypress or wheel notch"; key: "drift_zoom_step"
            GwNumber { key: "drift_zoom_step"; min: 1.01; max: 2; step: 0.02; decimals: 2; unit: "x" } }
        GwRow { label: "Pan speed"; key: "drift_pan_speed"
            GwNumber { key: "drift_pan_speed"; min: 0.1; max: 5; step: 0.1; decimals: 1; unit: "x" } }
    }
    GwTitle { text: "XR GLASSES"; sub: "On VITURE glasses the workspaces hang side by side around you and the one you look at is focused. Head tracking needs XRLinuxDriver in virtual display mode (xr_driver_cli -vd); with xr_driver set, gluewc runs it only while the band is on. Mod+X recenters." }
    GwCard {
        GwRow { label: "Band"; hint: "Same as Mod+Shift+X and remembered after logout. Off also stops the head tracker, so it takes no memory"
            GwToggle { bound: true; value: Gluewc.xrOn; onToggled: Gluewc.toggleXr() } }
        GwRow { label: "3D stretch"; hint: "Same as Mod+Shift+D. When the glasses are in 3D (hold their mode button), a fullscreen half SBS film is stretched across both eyes. Turn it off for full SBS films"
            GwToggle { bound: true; value: Gluewc.sbsOn; onToggled: Gluewc.toggleSbs() } }
        GwRow { label: "Glasses output"; hint: "AUTO finds a VITURE, OFF never, or type a name like DP-2 from the Monitors page"; key: "xr_output"
            GwChoice { key: "xr_output"; options: [{ v: "auto", label: "AUTO" }, { v: "off", label: "OFF" }] } }
        GwRow { label: "Output name"; hint: "Only when AUTO does not find your glasses"
            GwText { key: "xr_output" } }
        GwRow { label: "Workspace size"; hint: "How much of the view one workspace takes; smaller shows more of the ones beside it"; key: "xr_size"; unit: "%"
            GwNumber { key: "xr_size"; min: 30; max: 100; step: 5; unit: "%" } }
        GwRow { label: "Field of view"; hint: "Diagonal of the glasses, 44.5 for the Pro 2; the band turns at the speed of your head when this is right"; key: "xr_fov"
            GwNumber { key: "xr_fov"; min: 30; max: 60; step: 0.5; decimals: 1; unit: "°" } }
    }
}
