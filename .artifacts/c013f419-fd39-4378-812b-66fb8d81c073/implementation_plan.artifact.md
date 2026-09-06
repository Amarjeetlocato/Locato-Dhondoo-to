# Implementation Plan - Modern Vector Handshake Splash Screen

Replace the current image-based handshake with a modern, flat vector animation inspired by the classic Nokia handshake but with Material 3 aesthetics.

## Proposed Changes

### UI Components

#### [MODIFY] [infinity_painter.dart](file:///C:/Users/user/Downloads/loato/loato/lib/features/splash/presentation/widgets/infinity_painter.dart)
- Update colors to #5B2DFF (Deep Purple) and #FF2D95 (Vibrant Pink).
- Add a soft gradient and subtle 3D depth effect (shadows/highlights) using `Paint` shaders.
- Ensure the infinity symbol is slightly larger than the hands for better visual balance.

#### [MODIFY] [hand_painter.dart](file:///C:/Users/user/Downloads/loato/loato/lib/features/splash/presentation/widgets/hand_painter.dart)
- **Revert to CustomPainter:** Remove `Image.asset` and implement a clean, flat vector design.
- **Colors:** #63C132 (Bright Green) for the left hand, #2196F3 (Blue) for the right hand.
- **Style:** Large hands with rounded edges, thick outlines, and minimal flat shadows.
- **Anatomy:** Clean, simplified finger structure that "wraps" naturally during the handshake meeting.

#### [MODIFY] [animated_background.dart](file:///C:/Users/user/Downloads/loato/loato/lib/features/splash/presentation/widgets/animated_background.dart)
- Update background to a very light sky blue (#EAF7FF).
- Refine the radial gradient and ensure particles are at 10% opacity for a subtle look.

#### [MODIFY] [splash_screen.dart](file:///C:/Users/user/Downloads/loato/loato/lib/features/splash/presentation/screens/splash_screen.dart)
- **Animation Timeline Overhaul:**
    1.  **Slide In:** Hands slide smoothly from left/right edges to the center (easeOutCubic).
    2.  **Contact:** Tiny elastic bounce when they meet.
    3.  **Hold:** Maintain the handshake for 800ms.
    4.  **Gentle Shake:** Add a 3-5px vertical "shake" movement during the hold.
    5.  **Scale Pulse:** Scale the hands to 1.05 during the handshake phase.
    6.  **Glow Reveal:** Fade in a soft blue glow behind the handshake point.

### Branding
- Maintain the "Dhondoo To BY WHOAMI" text centered below the animation.

## Verification Plan

### Manual Verification
- **Visual Audit:** Confirm colors match #63C132, #2196F3, #5B2DFF, and #FF2D95.
- **Animation Flow:** Verify the "Nokia-style" slide-in, hold, and gentle shake feel premium and smooth (60 FPS).
- **Responsiveness:** Test on various screen sizes to ensure centering and scaling are perfect.
