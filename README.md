# echo_app

A theme park sustainability companion app built with Flutter. Echo uses personalized UX to turn eco-friendly intentions into real action.

Information alone rarely changes behavior. Echo closes that gap by adapting every nudge, metric, and reward to *who the visitor is* and *where they are in the park*.

## Concept

On first launch, a visitor takes a 3-question personality quiz and is matched to one of four motivation profiles. Echo then delivers eco-action nudges tailored to that profile and the visitor's current park zone.

| Profile | Motivated by |
|---|---|
| **Competitor** | Rankings and scores |
| **Empath** | Protecting nature and animals |
| **Analyst** | Data and percentages |
| **Follower** | What most people are doing |

The same action — "use the eco-lane" — is framed differently for each profile:

- **Competitor:** "Only top visitors use the eco-lane"
- **Empath:** "Wildlife thrives when you choose green"
- **Analyst:** "Eco-lane saves 0.8 kg CO₂ per trip"
- **Follower:** "87% of visitors chose eco today"

## Features

- **Personalization** — Messages adapt to each user's motivation profile (user-centered design).
- **Feedback** — CO₂ saved, weekly charts, waste/water stats, streaks, and park rank make sustainable behavior visible and rewarding.
- **Gamification** — XP, badges, challenges, progress bars, and rankings use positive reinforcement to keep visitors engaged.
- **Simplicity** — Quick actions (*Log Waste*, *Log Water*, *Eco Lane*) keep interactions fast and low-friction.
- **Contextual Nudges** — Prompts change across five park zones: Entrance, Food Court, Ride Queue, Gift Shops, and Exit Plaza.

## Design System

| Element | Use |
|---|---|
| Black hero cards | Primary focal content |
| Lime highlights | Reward color |
| Green success states | Sustainability / confirmation |
| Blue nudge cards | Contextual prompts |
| White floating cards | Secondary content |
| Rounded corners, soft shadows | Friendly, modern feel |

Green ties the interface to sustainability; lime signals achievement and reward.

## How It Works

1. Visitor completes the 3-question quiz → assigned a profile.
2. The app detects the visitor's current park zone.
3. Echo serves a profile-matched, location-relevant eco nudge.
4. Visitor logs an action (waste, water, eco-lane, etc.).
5. Feedback and gamification update in real time (CO₂ saved, XP, streaks, rank).

## Getting Started

This project is a Flutter application.

To run the project locally:

```bash
flutter pub get
flutter run
```

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.