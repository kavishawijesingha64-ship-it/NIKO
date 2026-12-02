# Niko animation and VRM self-awareness

## Animation system

Niko includes procedural animation states and optional VRM Animation (`.vrma`) clip import.

- **Idle:** calibrated lowered arms, breathing, subtle sway, blinking, and head/eye movement.
- **Listening:** attentive forward head/chest lean.
- **Thinking:** head tilt and a small arm gesture.
- **Speaking:** restrained gestures while audio plays.
- **Voice-to-motion:** local commands such as raise/lower arms, wave, point, nod, shake head, tilt, dance, and relax.

State transitions blend instead of snapping. If there is no imported clip for a state, procedural animation remains the fallback.

## Import VRMA clips

1. Load a VRM avatar.
2. Choose **Avatar & Personality**.
3. Select one or more licensed `.vrma` files.
4. Use filenames such as `idle.vrma`, `listening.vrma`, `thinking.vrma`, or `speaking.vrma` for auto-detection.
5. Re-import clips after refreshing the browser; imported clips are held in memory.

## VRM self-awareness

When a model is loaded, Niko extracts a limited, sanitized capability profile for the AI context. It can include available normalized humanoid bones, expressions, look-at configuration, spring-bone presence, animation solver status, and imported clips.

This is metadata about the loaded model, not a copy of the VRM file and not proof that every action is physically possible. The assistant should not claim an unsupported capability when a bone or expression is missing.

## Notes

- Use VRMA clips compatible with VRM Animation 1.0.
- The procedural solver requires mapped upper-arm, lower-arm, and hand bones on both sides.
- The runtime pose changes do not modify the original VRM file.
- Do not redistribute avatar or animation assets unless their licenses allow it.
