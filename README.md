
# 💳 Staggered Card Animation  

A sleek, modern Flutter dashboard UI showcasing a staggered, layered credit card entrance animation, numerical counters, and custom shader borders.

The project explores Flutter’s rendering system by orchestrating synchronized timeline animations, procedural canvas border drawing, and custom layout combinations.

---

## 🎬 Preview

https://github.com/user-attachments/assets/77e66014-b8a4-4eaf-91b6-a7b69d4eb565

---

## ✨ Features

- **Staggered Entrance:** Layered cards glide into place at custom offsets along a unified timeline.
- **Dynamic Counter:** Total balance text smoothly ticks upward using custom interpolation extensions.
- **Continuous Shading:** The primary card features an infinite, rotating gradient border effect.
- **Complex Transforms:** Combined micro-rotations and linear translations create realistic deck-spreading depth.
- **Modular Design:** Reusable component structures separate state controls from UI styling.

---

## 🎨 Custom Painter Rendering

The glowing border of the primary card is fully drawn using Flutter’s Canvas API, including:

- Precise `RRect` clipping matching the card's profile.
- Real-time `LinearGradient` angle rotations using customized `GradientRotation` shaders.
- Procedural `Paint` styling that eliminates heavy image border assets.

---

## 🔄 Animation System

Built using `AnimationController` and `CurvedAnimation` intervals to sequence:

- **0.0 - 0.30:** Initial card scaling and elastic entrance backing.
- **0.10 - 0.45:** Multi-directional staggered dispersion of background cards.
- **0.50 - 0.95:** Text slide-ins and fading visa branding masks.
- **0.60 - 1.00:** Numeric text interpolations calculating localized currencies.
- **Looping:** A secondary controller driving continuous border light sweeps.

---

## 🧩 Project Structure

- `main.dart` – Deep gradient backdrop and base application scaffold.
- `cards_animation.dart` – Core state controller orchestrating all tween sequences and stack layouts.
- `custom_card.dart` – Centralized layout wrapper defining universal sizing, rounding, and shadow matrices.
- `rotating_border.dart` – Procedural canvas drawer updating border gradient sweeps.
- `animated_transition.dart` – Reusable translation widget utilizing an internal `AnimatedBuilder`.
- `currency_formatter.dart` – String formatting extension that parses `double` values into localized currency.

---

## 🛠 Tech Stack

- Flutter
- Dart
- CustomPainter
- Canvas API
- AnimationController
- Interleaved Interval Tweens

---

## 🚀 Getting Started

```bash
git clone <your-repo-url>
cd staggered-card-animation
flutter pub get
flutter run

```

---

## 🧠 Notes

This project was created to explore Flutter’s capabilities in rendering highly complex UI entrance behaviors without introducing performance overhead via external animation plugins.

---

## ⭐ License

Free to use for learning and personal projects.

If you use this project or its parts, credit is appreciated.

