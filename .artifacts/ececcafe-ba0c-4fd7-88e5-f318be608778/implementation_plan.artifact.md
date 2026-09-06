# Implementation Plan: Premium Handshake & Infinity Splash Redesign

Redesign the Flutter splash screen to match a professional vector handshake passing through an infinity symbol, following strict design requirements for anatomy, gradients, and animation stages.

## User Review Required

> [!IMPORTANT]
> The redesign requires **anatomically correct hands** drawn in a vector style. I will be using `CustomPainter` to achieve this level of detail and control over gradients/layering.
> I will also add `google_fonts` to `pubspec.yaml` to support **Poppins** as requested.

## Proposed Changes

### Core UI Components

#### [MODIFY] [infinity_painter.dart](file:///C:/Users/user/Downloads/loato/loato/lib/features/splash/presentation/widgets/infinity_painter.dart)
- Update path logic to draw a **perfect mathematical infinity symbol (∞)** instead of two circles.
- Apply **Purple Gradient** (#6C2BFF to #4D1EFF) for the left loop and **Pink Gradient** (#FF2D95 to #FF4FB5) for the right.
- Add glossy highlights, outer shadows, and subtle depth.
- Set thickness to ~20% of loop diameter.

#### [MODIFY] [hand_painter.dart](file:///C:/Users/user/Downloads/loato/loato/lib/features/splash/presentation/widgets/hand_painter.dart)
- Completely redesign the vector paths to be **anatomically believable**:
  - Include palm, thumb, four fingers with unique widths/curves, joints, and subtle fingernails.
  - Implement **Green Gradient** (#73D13D to #4CAF50) for the left arm and **Blue Gradient** (#42A5F5 to #1E88E5) for the right.
- Adjust layering so wrists emerge from "inside" the infinity loops and hands meet at the crossing point.
- Add soft shadows between fingers and ambient occlusion for depth.

#### [MODIFY] [bottom_branding.dart](file:///C:/Users/user/Downloads/loato/loato/lib/features/splash/presentation/widgets/bottom_branding.dart)
- Update text to "Dhondoo To" (Poppins Bold, #1F2937) and "BY WHOAMI" (Poppins Medium, #6B7280).
- Adjust typography (letter spacing, font weight).

#### [MODIFY] [animated_background.dart](file:///C:/Users/user/Downloads/loato/loato/lib/features/splash/presentation/widgets/animated_background.dart)
- Update background to a very light blue gradient (#EAF7FF top to #DFF3FF bottom).
- Maintain/Refine soft floating particles.

### Animation Logic

#### [MODIFY] [splash_screen.dart](file:///C:/Users/user/Downloads/loato/loato/lib/features/splash/presentation/screens/splash_screen.dart)
- Restructure `AnimationController` intervals to follow the 7-stage sequence:
  1. **Infinity Fade**: 0 - 300ms
  2. **Green Arm Slide**: 300 - 900ms (easeOutCubic)
  3. **Blue Arm Slide**: 900 - 1500ms (easeOutCubic)
  4. **Impact/Compression**: 1500 - 1650ms (Scale 1.0 -> 0.97 -> 1.0)
  5. **Handshake Oscillation**: 1650 - 2000ms (2 horizontal/vertical oscillations)
  6. **Glow Reveal**: 2000 - 2300ms (0 -> 25% opacity)
  7. **Hold**: 2300 - 3100ms (800ms)

### Project Configuration

#### [MODIFY] [pubspec.yaml](file:///C:/Users/user/Downloads/loato/loato/pubspec.yaml)
- Add `google_fonts` dependency for Poppins support.

## Verification Plan

### Manual Verification
- Run the app and observe the splash animation to ensure:
  - Hands look anatomical and professional, not cartoonish.
  - Animation timings match the specification exactly.
  - Gradients and colors are accurate (#6C2BFF, #FF2D95, etc.).
  - Handshake happens through the infinity symbol with proper layering.
  - Text typography matches Poppins specification.
