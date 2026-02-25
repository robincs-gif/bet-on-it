Design a complete mobile app called "Bet On It" — a peer-to-peer accountability app where friends place real money bets on their own goals. The tagline is "I bet you $100 I'm going to start this week." If you follow through on your goal, you keep your money. If you don't, your friend gets paid. Think Venmo meets a gym buddy meets a handshake bet — except the handshake is legally binding.

The tone is playful, irreverent, and slightly aggressive — like your competitive best friend, not a corporate wellness app. Copy should make users laugh, not feel lectured. The target audience is 18–30-year-olds: college students, young professionals, and fitness beginners who are active in group chats, competitive with friends, and comfortable with trash talk.

Primary use cases:
- "I'll go to the gym 4x this week or I owe you $30"
- "I'll finish my project by Friday or I owe you $50"
- "No fast food this week or I owe you $20"

---

VISUAL THEME

Dark mode primary. The overall feel should be premium and underground — like a sports betting app crossed with a scoreboard, not a to-do list or habit tracker.

Background colors:
- Primary background: near-black (#121212)
- Secondary background / card surfaces: dark gray (#1E1E1E)

Accent colors:
- Gold (#FFD700) — money, stakes, primary CTAs, the "New Bet" button, amounts displayed
- Green (#4CAF50) — wins, success, proof approval, "I'm Done" actions
- Red (#F44336) — losses, failure, proof rejection, expired bets

Text: white/light gray on dark backgrounds. Secondary text is muted gray.

Typography: Bold, large, confident. Big numbers for dollar amounts (48–64pt bold for stakes). Headlines in bold system font. The app name "BET ON IT" is displayed in 40pt black weight, gold color. Cards and badges should feel like a sports scoreboard, not a to-do list.

UI elements use rounded corners (12–16px radius). Cards have the secondary background color with 16px padding and 16px corner radius. Buttons are full-width with 14px corner radius and bold headline text. Status badges are pill-shaped capsules with a colored tint background at 20% opacity and solid colored text.

---

SCREENS TO DESIGN

1. LOGIN SCREEN
Full dark background. Centered vertically:
- "BET ON IT" in huge bold gold text (40pt black weight)
- Subtitle underneath: "Put your money where your mouth is." in muted gray
- Phone number text field with dark gray background and rounded corners
- Gold "Send Code" button (full width, bold)
- After code is sent: OTP input field appears with a gold "Verify" button
- Divider line with "or" text in the center
- "Sign in with Apple" button with Apple logo, dark gray background
- Error messages appear in red below the buttons

2. ONBOARDING SCREEN (first-time setup)
After first login, user sets up their profile:
- Display name input
- Username input (with @ prefix shown)
- Optional avatar photo picker (circular frame)
- Gold "Let's Go" confirmation button

3. THE ARENA (Home Screen)
This is the main hub. Navigation title: "The Arena"

At the top: user's profile summary bar showing their profile photo, display name, and W/L record (e.g. "5W – 2L").

Scrollable list divided into two sections:
- "Active Bets" header in bold white
- Bet cards (see card design below)
- "Past Bets" header in bold white (collapsible section, only shown if past bets exist)
- Past bet cards

Empty state: "No active bets. Time to put your money where your mouth is." centered in muted gray.

Floating Action Button (FAB) in the bottom-right corner: a gold circle (60x60) with a bold white "+" icon, with a drop shadow. This is the "New Bet" button.

BET CARD DESIGN (used throughout the app):
- Dark gray card background (#1E1E1E), 16px corner radius, 16px padding
- Top row: bet description text (headline weight, white, 2-line max) on the left, dollar amount in bold gold on the right (e.g. "$20")
- Middle row: opponent's profile photo (small circle) and name in gray
- Bottom row: status badge pill on the left, countdown timer on the right in gray caption text (e.g. "3d 5h")
- Status badge colors:
  - "Pending" — gray
  - "Active" — gold
  - "Awaiting Proof" — gold
  - "Awaiting Verdict" — gold
  - "Won" — green
  - "Lost" — red
  - "Cancelled" — gray
  - "Expired" — red
  - "UNPAID" — red (shown on settled bets where payment hasn't been confirmed)

4. BET CREATION FLOW (4-step wizard + confirmation, presented as full-screen modal)
Each step has the dark background, a large bold headline question, helper text in gray, an input area, and a full-width gold "Next" button at the bottom. A "Cancel" button in the top-left toolbar. Creating a bet should take under 60 seconds.

Step 1 — "What's the bet?"
- Large bold title: "What's the bet?"
- Helper text: "Be specific. 'Go to the gym' is weak. 'Run 5K three times' hits different."
- Text input field with dark gray background, placeholder: "e.g. Run 5K three times this week"
- Character counter below: "0/150" — turns red when over limit (max 150 characters)
- Gold "Next" button (disabled/gray when empty)

Step 2 — "Who's on the hook?"
- Large bold title: "Who's on the hook?"
- Friends list to pick from, each row showing avatar circle, display name, and W/L record
- Search bar at top to filter friends
- Option to invite via phone number or shareable link if the person isn't on the app yet
- MVP: One-directional bets only (Person A bets Person B that A will do something)

Step 3 — "What's at stake?"
- Large bold title: "What's at stake?"
- Giant dollar amount displayed in the center (64pt bold gold), e.g. "$20"
- Row of preset amount chips below: $5, $10, $20, $50, $100
  - Unselected chip: dark gray background, white text
  - Selected chip: gold background, dark text
- Custom amount input field below the presets for entering any amount between $5–$200
- Gold "Next" button

Step 4 — "When's the deadline?"
- Large bold title: "When's the deadline?"
- Calendar/date picker
- Default: 7 days from now
- Constraints: 1–30 days from now
- Note: bets always expire at 11:59 PM in the user's local timezone
- Gold "Next" button

Step 5 — Confirmation
- Summary card showing all bet details:
  - The bet description
  - Who's on the hook (challenger name + avatar)
  - Amount at stake (big gold number)
  - Deadline date and time
- Large gold "Lock It In" button at bottom — this is the final confirmation. Intentional friction so nobody bets accidentally.
- The other person gets a push notification to accept the bet

5. BET ACCEPTANCE SCREEN
When the recipient receives a bet, they see:
- The bet description in bold
- Who created it (name + avatar)
- Amount at stake in gold
- Deadline
- Two buttons: gold "Accept" and gray "Decline"
- A bet is not active until both parties accept
- If the recipient doesn't accept within 48 hours, the bet expires automatically
- Either party can cancel a bet before it's accepted

6. BET DETAIL SCREEN
Full detail view of a single bet. Dark background, scrollable.
- Bet description in bold title2 at top
- Left side: giant dollar amount (48pt bold gold)
- Right side: "Deadline" label in gray caption, countdown in bold white below it
- Divider line
- Status timeline showing progression: Created → Accepted → Proof Submitted → Verified → Settled. Each step has a dot/icon, completed steps are highlighted in gold, future steps are gray.
- Proof viewer section: once proof is submitted, the photo/video is displayed inline with its caption and timestamp
- Action area changes based on bet status:
  - If Active (and you're the challenger): green "I'm Done — Submit Proof" button
  - If Proof Submitted (and you're the verifier): side-by-side green "Approve" and red "Reject" buttons
  - If Won or Lost: gold "Settlement Details" button leading to settlement screen
  - If Pending Acceptance: "Waiting for [name] to accept..." in muted gray

7. PROOF CAPTURE SCREEN ("The Evidence Locker")
Full-screen camera viewfinder. All proof must be captured live in-app — no camera roll uploads allowed (prevents submitting old photos).
- Live camera preview fills the screen
- Bottom bar with: photo/video toggle, large circular capture button, flip camera button
- Video recording limited to 30 seconds max
- After capture: preview of the photo/video with:
  - Auto-timestamp overlay on the image
  - Auto-geotag (location recorded automatically)
  - "Retake" button and gold "Submit" button
  - Optional caption text field (e.g. "Told you I'd do it")

8. PROOF REVIEW SCREEN
Shown to the verifier after proof is submitted:
- The captured photo/video displayed large
- Caption text below if provided
- Timestamp and location info shown
- Green "Approve" button and red "Reject" button side by side at the bottom

9. SETTLEMENT SCREEN ("The Debt Collector")
Shows the outcome dramatically. Win and loss screens should be dramatic and memorable — confetti for wins, sad trombone energy for losses. These screens should be screenshot-worthy for Instagram Stories and TikTok.

- Large icon at top: green checkmark circle (win) or red X circle (loss), 80pt
- Bold title: "You won!" or "You lost."
- Personalized statement: "You owe Jordan $30." or "Jordan owes you $30."
- Giant dollar amount in gold (56pt bold)
- If lost:
  - "Time to pay up." in gray
  - Three payment deeplink buttons stacked: "Pay with Venmo", "Pay with Zelle", "Pay with Cash App" — each with dark gray background
  - Gold "Mark as Paid" button at bottom
- If won:
  - "The money stays in your pocket." in gray
  - Gold "Send Reminder" button (to nudge the loser to pay)
  - Gold "Confirm Paid" button (once the loser says they've paid)
- Both parties must tap "Confirm Paid" to fully close the bet
- Unpaid bets stay visible with a red "UNPAID" badge as social pressure

10. FRIENDS SCREEN
Navigation title: "Friends". Add-friend button (person.badge.plus icon) in gold in the top-right toolbar.
- "Pending Requests" section (only if requests exist):
  - Header in gold
  - Cards with requester name and green "Accept" button
- "Friends" section:
  - Each friend row is a card with: circular avatar (first letter of name), display name, and "W: X / L: Y" record in gray caption (head-to-head record against that friend)
- Empty state: "No friends yet. Add someone to get started."
- Add Friend sheet (modal):
  - Search by username field at top
  - Results list with "Add" button in gold for each result
  - "Invite via Phone" button to search phone contacts
  - "Share Invite Link" button to generate a shareable link

11. PROFILE SCREEN
Navigation title: "Profile"
- Circular avatar placeholder (100x100, dark gray circle with person icon)
- Display name in bold title2
- @username in gray
- Stats row: Wins count in green, Losses count in red, Active bets count in gold — side by side with labels
- Money stats: "Total Won: $X" in green, "Total Lost: $X" in red
- Divider
- "Bet History" section: scrollable list of all past bets (cards showing description, amount, outcome, date)
- Divider
- Settings section: Notifications toggle, Account settings, red "Sign Out" button

---

KEY UI PATTERNS

- All screens use the near-black (#121212) background
- Cards: dark gray (#1E1E1E) background, 16px corner radius, 16px internal padding
- Primary action buttons: gold background, dark text, full width, 14px corner radius, bold headline font
- Secondary/destructive buttons: red or gray backgrounds
- Floating Action Button: 60x60 gold circle with "+" icon, positioned bottom-right with shadow
- Status badges: pill/capsule shape, 20% opacity tinted background with solid text color
- Preset amount chips: horizontal row, toggle between gold (selected) and dark gray (unselected)
- Text fields: dark gray background, 12px corner radius, white text, gray placeholder
- Navigation: SwiftUI NavigationStack style with inline titles, standard back arrows
- Tab bar at bottom with: Arena (house icon), Friends (person.2 icon), Profile (person icon) — if using tabs. Otherwise, Arena is the home with navigation to Friends and Profile.

---

CORE USER FLOW (end to end)

1. User opens app → Login screen → enters phone number → receives OTP → verifies → lands in The Arena
2. First-time users see Onboarding → set display name, username, avatar → land in The Arena
3. User taps gold "+" FAB → Bet Creation flow opens as full-screen modal
4. Step 1: types bet description ("Run 5K three times this week") → Next
5. Step 2: picks a friend as the challenger (or invites via phone/link) → Next
6. Step 3: selects $20 from preset chips (or enters custom amount $5–$200) → Next
7. Step 4: picks deadline (7 days from now, expires at 11:59 PM local time) → Next
8. Confirmation: reviews summary → taps "Lock It In" → bet is created, friend gets push notification
9. Friend opens Bet Acceptance screen → taps "Accept" → bet is now active
10. Both users see the bet card in The Arena with "Active" badge and countdown timer
11. Daily push reminders: "3 days left on your bet with Jordan. Don't be a sloth."
12. Challenger completes the goal → opens Bet Detail → taps "I'm Done — Submit Proof"
13. Camera opens (live capture only, no gallery) → takes photo/video (30s max) → auto-timestamped and geotagged → adds caption → submits
14. Verifier gets notified → opens Proof Review → sees photo with timestamp → taps "Approve" or "Reject"
15. If approved: Bet status changes to "Won" → Settlement screen shows victory with confetti
16. If rejected or deadline missed with no proof: Bet status changes to "Lost" → Settlement screen shows loss with Venmo/Zelle/Cash App payment buttons
17. Loser pays externally → taps "Mark as Paid" → winner taps "Confirm Paid" → bet is fully closed
18. Unpaid bets stay visible with "UNPAID" badge until both parties confirm

---

DESIGN NOTES

- This is an iOS app built in SwiftUI. The designs should reflect native iOS patterns (NavigationStack, toolbars, SF Symbols for icons).
- The vibe is: sports betting app meets social accountability. High energy, bold stakes, friendly competition.
- Every screen should feel like there's money on the line. The gold accent on dollar amounts reinforces that stakes are real.
- Win/loss moments should be dramatic — big icons, big text, confetti for wins, sad trombone energy for losses. These screens should be screenshot-worthy for Instagram Stories and TikTok.
- The bet creation flow should feel fast and frictionless (under 60 seconds) but the final "Lock It In" confirmation adds intentional friction so nobody bets accidentally.
- Empty states should use the app's irreverent voice to encourage action.
- Auto-loss: if the deadline passes with no proof submitted, the challenger automatically loses.
- 24-hour proof window: after the challenger taps "I'm Done," they have 24 hours to submit proof via camera. If they don't submit within 24 hours, the bet reverts to active status.
- Auto-approve: if the verifier doesn't respond within 48 hours of proof submission, the proof is auto-approved. This prevents griefing and ghosting.
- No formal dispute system in MVP. If someone feels proof was unfairly rejected, they handle it in person (it's their friend).
