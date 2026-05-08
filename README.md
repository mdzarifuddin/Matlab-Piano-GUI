# MATLAB Piano GUI 🎹

An **interactive piano** built with **MATLAB GUIDE**. Each on-screen key triggers a pure-tone sinusoid at the corresponding piano-note frequency, played back through MATLAB's `sound()` function. Submitted as part of **EEE 4416 — Communication Engineering Lab** at IUT.

> **Course:** EEE 4416 — Communication Engineering Lab (4th Semester, BSc)
> **Institution:** Islamic University of Technology (IUT)
> **Author:** Md Zarif Uddin

---

## How It Works

Every key on the GUI is wired to a `pushbutton` callback that does:

```matlab
fs = 5e3;
t  = 0 : 1/fs : 1;
key = 0.5 * sin(2*pi*f*t);   % f = note frequency in Hz
sound(key, 30000);           % play at 30 kHz output rate
```

Different keys map to standard piano frequencies — for example:

| Key | Note (≈) | Frequency (Hz) |
| --- | --- | --- |
| `k1` | A0 | 27.50 |
| `k2` | B0 | 30.87 |
| `k3` | C1 | 32.70 |
| `k4` | D1 | 36.71 |
| `k5` | E1 | 41.20 |
| `k6` | F1 | 43.65 |
| `k7` | G1 | 49.00 |
| `L1` | A♯/B♭ | 29.14 |
| `L2` | C♯/D♭ | 34.65 |
| `L3` | D♯/E♭ | 38.89 |
| … | … | … |

White keys are exposed as `k1…k7` and black keys as `L1…L?`, following standard equal-temperament tuning.

---

## Repository Structure

```
.
├── piano_1.m                      # Main GUIDE callback file (entry point)
├── piano_1.fig                    # GUIDE figure file (the GUI layout)
├── EEE-4416-Experiment-2.pdf      # Lab manual — Experiment 2
└── EEE-4416-Experiment-3.docx     # Lab manual — Experiment 3
```

---

## How to Run

1. Open **MATLAB R2018a** (or newer with GUIDE support).
2. `cd` into this folder.
3. In the MATLAB command window:
   ```matlab
   piano_1
   ```
4. Click the on-screen keys — your speakers will play the corresponding notes.

> ⚠️ MATLAB's GUIDE was deprecated in R2019a in favor of **App Designer**. The `.fig` file still loads in modern MATLAB, but you may see a deprecation warning. To migrate, run `guide piano_1.fig` and use the *Convert to App Designer* tool.

---

## Tweak It

- **Change the duration** — modify `t = 0:1/fs:1` (currently 1 second per key press).
- **Change the timbre** — replace the `sin` with a sum of harmonics, or apply an ADSR envelope, to get a less "beep-like" sound.
- **Add polyphony** — buffer multiple key callbacks instead of calling `sound()` synchronously.

---

## License

Released under the [MIT License](LICENSE).
