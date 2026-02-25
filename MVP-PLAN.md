# The Sloth Tax — MVP Plan

**Tagline:** "I bet you $100 I'm going to start this week."

**Version:** MVP v1.0
**Date:** February 2026

---

## 1. Product Vision

The Sloth Tax is a peer-to-peer accountability app where friends place real money bets on their own goals. If you follow through, you keep your money. If you don't, your friend gets paid.

It's not a habit tracker. It's a bet between friends with real consequences.

**Core Insight:** People work harder to avoid losing $20 than they do to earn $20. Loss aversion is the most powerful motivator — this app weaponizes it.

**One-Sentence Pitch:** "Venmo meets a gym buddy meets a handshake bet — except the handshake is legally binding."

---

## 2. Target Audience

| Attribute | Detail |
|---|---|
| **Age** | 18–30 |
| **Lifestyle** | College students, young professionals, fitness beginners |
| **Motivation** | Want to improve themselves but struggle with consistency |
| **Social behavior** | Active in group chats, competitive with friends, comfortable with trash talk |
| **Tech comfort** | Mobile-first, use Venmo/Cash App/Zelle, familiar with social apps |

**Primary Use Cases (MVP):**
- "I'll go to the gym 4x this week or I owe you $30"
- "I'll finish my project by Friday or I owe you $50"
- "No fast food this week or I owe you $20"

---

## 3. MVP Scope — What We Build vs. What We Don't

### ✅ In Scope (MVP)

| Feature | Description |
|---|---|
| Bet Creation | Create a bet with a clear goal statement |
| Challenger Assignment | Select which friend is doing the bet |
| Money Stakes | Set a dollar amount on the line |
| Deadline | Calendar picker for bet expiration |
| Proof Submission | In-app camera for photo/video evidence |
| AI Proof Analysis | Image-to-text AI scans proof photos/videos, generates context tags and cheat detection to assist the verifier |
| Reflection Journal | Post-proof "How do you feel?" prompt — private journal entry that builds a personal growth timeline |
| Verification | The other person approves or rejects proof (assisted by AI analysis) |
| Early Finish | "I'm Done" button to submit before deadline |
| Settlement Tracking | Mark as "Paid" (external via Venmo/Zelle/Cash App) |
| Push Notifications | Reminders for deadlines, proof submissions, and approvals |
| Basic User Profiles | Name, profile photo, win/loss record |
| Friend Connections | Add friends via username, phone contacts, or share link |

### ❌ Out of Scope (Post-MVP / V2)

| Feature | Reason to Defer |
|---|---|
| In-app escrow / holding real money | Fintech compliance, money transmitter licenses — too complex for MVP |
| The Roast Pit (social feed) | Fun but not essential to core loop |
| Celebrity Voice Roasts | Monetization feature, build after traction |
| Group bets (3+ people) | Adds complexity to verification and settlement |
| GPS check-in proof | Photo/video is sufficient for MVP |
| Screen time screenshot proof | Niche use case, add later |
| Accountability Contracts (formal template) | Nice-to-have, not core |
| Leaderboards | Needs critical mass of users first |
| Non-money stakes (pushups, food, etc.) | Keep it simple — money only for MVP |

---

## 4. Core User Flow (7 Steps)

```
[Create Bet] → [Assign Challenger] → [Set Amount] → [Set Deadline] → [The Grind] → [Submit Proof + AI Analysis] → [Reflection Journal] → [Verify & Settle]
```

### Step 1: Create Bet
- User taps "New Bet" on home screen
- Writes a clear, specific goal: "Run 5K three times this week"
- Character limit: 150 characters (keep it punchy)

### Step 2: Assign Challenger
- Choose who's on the hook
- Pick from friends list or invite via link/phone number
- MVP: One-directional bets only (Person A bets Person B that A will do something)

### Step 3: Set the Amount
- Dollar amount: $5, $10, $20, $50, $100 (preset buttons + custom input)
- Minimum: $5 (low enough to start, high enough to sting)
- Maximum: $200 (prevents abuse, keeps it fun)

### Step 4: Set the Deadline
- Calendar picker
- Minimum: 1 day from now
- Maximum: 30 days from now
- Default suggestion: 7 days
- Time: Always expires at 11:59 PM in the user's local timezone

### Step 5: The Grind
- Bet is now active and visible on both users' home screens
- Countdown timer shows time remaining
- Daily push notification reminder: "3 days left on your bet with Jordan. Don't be a sloth."
- Two paths forward:
  - **Wait for deadline** — proof must be submitted before expiry
  - **Tap "I'm Done"** — submit proof early

### Step 6: Submit Proof + AI Analysis
- In-app camera opens (photo or video up to 30 seconds)
- Must be taken live through the app (no camera roll uploads in MVP — prevents old photos)
- Photo/video is timestamped and geotagged automatically
- **AI scans the proof automatically** and generates context tags:
  - Image-to-text analysis: "Gym environment detected, exercise equipment visible, indoor setting"
  - Video transcription: Converts spoken words or on-screen text to a readable summary
  - Cheat detection: Flags if the image looks like a screenshot of another photo, taken from a screen, or has suspicious metadata
- AI summary is attached to the proof and shown to the verifier alongside the photo/video
- The AI does **not** approve or reject — it assists the human verifier with extra context
- Challenger adds optional caption: "Told you I'd do it 💪"
- Proof + AI analysis is sent to the other person for review

### Step 7: Reflection Journal ("How Do You Feel?")
- Immediately after submitting proof, the app prompts: **"You did it. How do you feel?"**
- Simple one-screen journal entry — a single text field, 1-2 sentences max
- This is optional but encouraged (the app nudges you with a prompt)
- Example entries:
  - "Didn't want to go but glad I did"
  - "Legs are dead but $30 stays in my pocket"
  - "Day 3 done, actually starting to like this"
- The journal entry is **private to the challenger** — the verifier doesn't see it
- Entries build a personal timeline over time — scroll back and see your progression
- AI can surface insights after multiple entries: "You've completed 12 bets in 2 months. You went from 'I hate this' to 'actually feeling good.' You've saved $240 by not being lazy."
- This turns the app from just a bet tracker into a personal growth record

### Step 8: Verify & Settle
- The verifier receives a push notification: "Jordan says he's done. Do you buy it?"
- They view the proof **and the AI analysis summary** (e.g., "AI detected: gym environment, exercise equipment, timestamp verified")
- They tap:
  - **✅ Approve** — Bet is marked as Won. No money changes hands (the challenger kept their money by following through).
  - **❌ Reject** — Bet is marked as Lost. The app prompts the loser to pay up externally.
- Settlement: "Pay via Venmo / Zelle / Cash App" deeplink + "Mark as Paid" button
- Both users confirm payment to close the bet

---

## 5. Screen-by-Screen Breakdown

### 5.1 Home Screen ("The Arena")
**Purpose:** See all your active bets at a glance.

**Elements:**
- Your profile (name, photo, W/L record at top)
- Active Bets section — cards showing:
  - Bet description
  - Opponent's name and photo
  - Amount at stake
  - Countdown timer
  - Status badge (Active / Awaiting Proof / Awaiting Verdict / Won / Lost)
- "New Bet" floating action button (FAB)
- Past Bets section (collapsible) — history of completed bets

### 5.2 Bet Creation Flow (Multi-step form)
**Purpose:** Walk the user through creating a bet in 4 quick screens.

- **Screen A:** "What's the bet?" — Text input for goal
- **Screen B:** "Who's on the hook?" — Friend picker
- **Screen C:** "What's at stake?" — Amount selector
- **Screen D:** "When's the deadline?" — Calendar picker
- **Confirmation:** Summary card with all details → "Lock It In" button
- The other person gets a push notification to accept the bet

### 5.3 Bet Detail Screen
**Purpose:** Full view of a single bet with all actions.

**Elements:**
- Bet description, amount, deadline countdown
- Status timeline (Created → Accepted → Proof Submitted → Verified → Settled)
- "I'm Done" button (for challenger)
- "Submit Proof" button (opens camera)
- Proof viewer (once submitted)
- **AI Analysis Summary** — shown to the verifier alongside the proof (e.g., "AI detected: gym environment, exercise equipment, timestamp verified, no tampering flags")
- Approve / Reject buttons (for verifier)
- Settlement prompt (once verdict is in)
- Optional: Chat/message thread between the two players about this bet

### 5.4 Proof Capture Screen ("The Evidence Locker")
**Purpose:** Take photo/video proof within the app, with AI-assisted analysis.

**Elements:**
- Full-screen camera viewfinder
- Photo / Video toggle
- Capture button
- Preview with retake or submit options
- Auto-timestamp overlay on the image
- Caption input field
- **AI processing indicator** — after capture, a brief loading state: "Analyzing your proof..."
- **AI tags displayed** — e.g., "🏋️ Gym environment detected" / "📍 Location matches" / "⏰ Timestamp verified"
- If AI flags something suspicious: subtle warning shown to the challenger before they submit (e.g., "This image may be flagged — consider retaking")

### 5.5 Reflection Journal Screen ("How Do You Feel?")
**Purpose:** Quick private journal entry immediately after submitting proof.

**Elements:**
- Prompt text: "You did it. How do you feel?" (rotates between prompts like "What almost stopped you today?" / "Was it worth it?" / "What's different this time?")
- Single text input field (2-3 lines max — keep it fast)
- "Save" button and "Skip" option (never force it)
- After saving: brief positive reinforcement — "Logged. Keep going. 🔥"
- Accessible later from Profile → Journal History
- Over time, AI-generated insight cards: "You've completed 8 bets. Your entries show a shift from dreading workouts to looking forward to them."

### 5.6 Settlement Screen ("The Debt Collector")
**Purpose:** Handle payment after a bet is decided.

**Elements:**
- Clear statement: "You lost. You owe Jordan $30."
- Payment deeplinks: Venmo, Zelle, Cash App buttons
- "Mark as Paid" button (both parties must confirm)
- Or for wins: "Jordan owes you $30. Send them a reminder."

### 5.7 Profile Screen
**Purpose:** Your stats, history, and personal journal.

**Elements:**
- Profile photo, name, username
- Win / Loss / Active record
- Total money won vs. lost
- Bet history list
- **Journal History** — scrollable timeline of all reflection entries with dates
- **AI Insights** — periodic summaries of your journey (e.g., "12 bets completed, $360 saved, your consistency has improved 40% since month 1")
- Settings (notifications, account, etc.)

### 5.8 Friends Screen
**Purpose:** Manage your accountability partners.

**Elements:**
- Friends list with W/L records against each person
- "Add Friend" — via username search, phone contacts, or shareable invite link
- Pending invites

---

## 6. Notification Strategy

Notifications are critical. They're the app's heartbeat.

| Trigger | Notification Text | Timing |
|---|---|---|
| Bet received | "Jordan just bet you $30 that he'll hit the gym 4x this week. Accept?" | Immediate |
| Bet accepted | "It's on. Jordan accepted your bet. Clock starts now." | Immediate |
| Daily reminder | "3 days left. Don't let that $30 go to waste." | Daily at 9 AM |
| 24 hours left | "⏰ Last day. Submit your proof or lose $30." | 24 hours before deadline |
| Proof submitted | "Jordan says he's done. Check the evidence." | Immediate |
| Bet won | "You did it. $30 stays in your pocket. 🏆" | After approval |
| Bet lost | "You lost. Time to pay up. 💸" | After rejection or deadline miss |
| No proof by deadline | "Time's up. You didn't submit proof. Auto-loss." | At deadline |
| Verifier hasn't responded | "Jordan's waiting on your verdict. Don't leave them hanging." | 12 hours after proof submission |
| Payment reminder | "Jordan still owes you $30. Send a nudge?" | 48 hours after loss |
| Journal nudge | "You just crushed that bet. Take 10 seconds to log how you feel." | Immediately after proof submission |
| Weekly insight | "You completed 3 bets this week. Here's what your journal says about your progress." | Weekly (Sundays at 10 AM) |

---

## 7. Key Rules & Logic

### Bet Acceptance
- A bet is not active until both parties accept
- If the recipient doesn't accept within 48 hours, the bet expires
- Either party can cancel a bet before it's accepted

### Proof Rules
- Photos/videos must be captured live in-app (no gallery uploads)
- Media is timestamped and stored in the app
- Proof must be submitted before the deadline

### Auto-Loss Conditions
- Deadline passes with no proof submitted → automatic loss for challenger
- Challenger doesn't submit proof within 24 hours of tapping "I'm Done" → reverts to active

### Verification Timeout
- If the verifier doesn't approve/reject within 48 hours of proof submission → auto-approve
- This prevents griefing and ghosting

### Settlement
- MVP uses external payment (Venmo, Zelle, Cash App)
- Both parties must tap "Confirm Paid" to close the bet
- Unpaid bets stay visible with a "UNPAID" badge as social pressure

### Dispute Prevention (MVP — Keep It Simple)
- No formal dispute system in MVP
- If someone feels proof was unfairly rejected, they handle it in person (it's their friend)
- V2 can add a third-party vote or appeal system

---

## 8. Technical Architecture

### Stack Overview

| Layer | Tool | Why |
|---|---|---|
| **Platform** | iOS only (MVP) | Target demo is 18-28, heavily iPhone in the US |
| **Language** | Swift | Native performance, full camera control, smooth App Store experience |
| **UI Framework** | SwiftUI | Faster to build, modern declarative syntax, less boilerplate |
| **Architecture** | MVVM | Clean separation of views, business logic, and data |
| **Backend** | Supabase | Auth, Postgres database, storage, edge functions, realtime — all in one |
| **Database** | Supabase PostgreSQL | Relational data with Row Level Security (RLS) built in |
| **Authentication** | Supabase Auth | Phone number (OTP), Apple Sign In, social login |
| **File Storage** | Supabase Storage | Photo/video proof uploads with signed URLs |
| **Realtime** | Supabase Realtime | Live bet status updates, instant proof notifications |
| **Edge Functions** | Supabase Edge Functions (Deno) | Auto-loss on deadline, auto-approve after 48 hours, push notification triggers |
| **Push Notifications** | APNs (via Supabase Edge Functions or a lightweight service like OneSignal) | Deadline reminders, proof submissions, verdicts |
| **Camera** | AVFoundation | Live capture only, timestamping, no gallery access |
| **AI Proof Analysis** | OpenAI GPT-4o Vision API (or Claude Vision) | Image-to-text analysis, context tagging, cheat detection — called via Supabase Edge Function |
| **Payment Links** | URL deeplinks | Venmo, Zelle, Cash App — no in-app money handling |

### Why Supabase

Supabase gives you everything you need for this app without managing a separate server:
- **Auth** handles sign-up, login, and session management out of the box
- **Postgres** is a real relational database with proper foreign keys, joins, and RLS — perfect for the bets/users/proofs data model
- **Storage** handles photo and video uploads with access control baked in
- **Realtime** lets both users see bet status changes instantly without polling
- **Edge Functions** handle server-side logic like auto-loss timers and notification triggers
- **Free tier** is generous enough to build and test your MVP before spending a dollar

### Supabase Database Schema (SQL)

```sql
-- Users (extends Supabase auth.users)
create table public.profiles (
  id uuid references auth.users on delete cascade primary key,
  username text unique not null,
  display_name text not null,
  phone_number text,
  avatar_url text,
  wins int default 0,
  losses int default 0,
  created_at timestamptz default now()
);

-- Friendships
create table public.friendships (
  id uuid default gen_random_uuid() primary key,
  requester_id uuid references public.profiles(id) not null,
  recipient_id uuid references public.profiles(id) not null,
  status text check (status in ('pending', 'accepted', 'declined')) default 'pending',
  created_at timestamptz default now(),
  unique(requester_id, recipient_id)
);

-- Bets
create table public.bets (
  id uuid default gen_random_uuid() primary key,
  creator_id uuid references public.profiles(id) not null,
  challenger_id uuid references public.profiles(id) not null,  -- person who must do the thing
  verifier_id uuid references public.profiles(id) not null,    -- person who judges
  description text not null check (char_length(description) <= 150),
  amount_cents int not null check (amount_cents >= 500 and amount_cents <= 20000),  -- $5-$200
  deadline timestamptz not null,
  status text check (status in (
    'pending_acceptance', 'active', 'proof_submitted',
    'won', 'lost', 'cancelled', 'expired'
  )) default 'pending_acceptance',
  created_at timestamptz default now(),
  accepted_at timestamptz,
  completed_at timestamptz
);

-- Proofs
create table public.proofs (
  id uuid default gen_random_uuid() primary key,
  bet_id uuid references public.bets(id) not null,
  media_url text not null,
  media_type text check (media_type in ('photo', 'video')) not null,
  caption text,
  latitude double precision,
  longitude double precision,
  submitted_at timestamptz default now()
);

-- AI Proof Analysis
create table public.proof_analysis (
  id uuid default gen_random_uuid() primary key,
  proof_id uuid references public.proofs(id) not null,
  ai_description text not null,          -- what the AI sees in the image/video
  tags text[] default '{}',              -- e.g., ['gym', 'exercise_equipment', 'indoor']
  confidence_score float,                -- 0.0-1.0 confidence in relevance to bet
  cheat_flag boolean default false,      -- true if AI suspects screenshot/old photo
  cheat_reason text,                     -- explanation if flagged
  raw_response jsonb,                    -- full AI model response for debugging
  analyzed_at timestamptz default now()
);

-- Reflection Journal
create table public.journal_entries (
  id uuid default gen_random_uuid() primary key,
  user_id uuid references public.profiles(id) not null,
  bet_id uuid references public.bets(id) not null,
  entry_text text not null check (char_length(entry_text) <= 500),
  prompt_shown text,                     -- which prompt the user saw
  created_at timestamptz default now()
);

-- Settlements
create table public.settlements (
  id uuid default gen_random_uuid() primary key,
  bet_id uuid references public.bets(id) not null,
  payer_id uuid references public.profiles(id) not null,
  payee_id uuid references public.profiles(id) not null,
  amount_cents int not null,
  payment_method text check (payment_method in ('venmo', 'zelle', 'cashapp', 'other')),
  payer_confirmed boolean default false,
  payee_confirmed boolean default false,
  settled_at timestamptz
);
```

### Row Level Security (RLS) Policies

```sql
-- Users can only read/update their own profile
alter table public.profiles enable row level security;
create policy "Users can view any profile" on public.profiles for select using (true);
create policy "Users can update own profile" on public.profiles for update using (auth.uid() = id);

-- Users can only see bets they're involved in
alter table public.bets enable row level security;
create policy "Users see own bets" on public.bets for select
  using (auth.uid() = creator_id or auth.uid() = challenger_id or auth.uid() = verifier_id);

-- Users can only see proofs for their bets
alter table public.proofs enable row level security;
create policy "Users see proofs for own bets" on public.proofs for select
  using (bet_id in (select id from public.bets where auth.uid() in (creator_id, challenger_id, verifier_id)));

-- AI analysis visible to both bet participants
alter table public.proof_analysis enable row level security;
create policy "Users see analysis for own bets" on public.proof_analysis for select
  using (proof_id in (
    select p.id from public.proofs p
    join public.bets b on p.bet_id = b.id
    where auth.uid() in (b.creator_id, b.challenger_id, b.verifier_id)
  ));

-- Journal entries are private — only the author can see them
alter table public.journal_entries enable row level security;
create policy "Users see own journal entries" on public.journal_entries for select
  using (auth.uid() = user_id);
create policy "Users create own journal entries" on public.journal_entries for insert
  with check (auth.uid() = user_id);
```

### Supabase Edge Functions (Server-Side Logic)

| Function | Trigger | What It Does |
|---|---|---|
| `handle-deadline` | Cron job (runs every minute) | Checks for expired bets with no proof → sets status to 'lost', updates loser's record |
| `handle-auto-approve` | Cron job (runs every hour) | Checks for proofs pending verification >48 hours → auto-approves |
| `analyze-proof` | Database webhook (on proof insert) | Sends proof image/video to AI vision model, stores analysis tags, cheat flags, and description in proof_analysis table |
| `generate-journal-insight` | Cron job (weekly) or on-demand | Analyzes a user's journal entries over time and generates insight summaries ("You've gone from dreading workouts to enjoying them") |
| `send-push` | Database webhook (on bet status change) | Fires APNs push notification to the relevant user |
| `daily-reminder` | Cron job (runs daily at 9 AM) | Sends reminder notifications for active bets |

### Supabase Storage Buckets

```
proof-media/
  └── {bet_id}/
      └── {proof_id}.jpg / .mp4
      
avatars/
  └── {user_id}.jpg
```

### Swift Project Structure (MVVM)

```
SlothTax/
├── App/
│   └── SlothTaxApp.swift              -- App entry point
├── Models/
│   ├── Profile.swift                  -- User profile model
│   ├── Bet.swift                      -- Bet model
│   ├── Proof.swift                    -- Proof model
│   ├── ProofAnalysis.swift            -- AI analysis result model
│   ├── JournalEntry.swift             -- Reflection journal model
│   ├── Friendship.swift               -- Friendship model
│   └── Settlement.swift               -- Settlement model
├── ViewModels/
│   ├── AuthViewModel.swift            -- Login, signup, session
│   ├── BetsViewModel.swift            -- Fetch, create, update bets
│   ├── ProofViewModel.swift           -- Camera capture, upload, AI analysis
│   ├── JournalViewModel.swift         -- Journal entries, AI insights
│   ├── FriendsViewModel.swift         -- Friend list, invites
│   └── ProfileViewModel.swift         -- User stats, settings, journal history
├── Views/
│   ├── Arena/
│   │   └── ArenaView.swift            -- Home screen with active bets
│   ├── BetCreation/
│   │   ├── BetDescriptionView.swift   -- Step 1: What's the bet
│   │   ├── ChallengerPickerView.swift -- Step 2: Who's on the hook
│   │   ├── AmountPickerView.swift     -- Step 3: Set the amount
│   │   ├── DeadlinePickerView.swift   -- Step 4: Set the deadline
│   │   └── BetConfirmationView.swift  -- Summary + Lock It In
│   ├── BetDetail/
│   │   └── BetDetailView.swift        -- Full bet view with actions + AI analysis
│   ├── Proof/
│   │   ├── CameraView.swift           -- AVFoundation camera
│   │   ├── ProofReviewView.swift      -- Preview + AI tags before submitting
│   │   └── AIAnalysisView.swift       -- Display AI context tags and flags
│   ├── Journal/
│   │   ├── ReflectionPromptView.swift -- Post-proof "How do you feel?" screen
│   │   ├── JournalHistoryView.swift   -- Timeline of all past entries
│   │   └── JournalInsightView.swift   -- AI-generated progress insights
│   ├── Settlement/
│   │   └── SettlementView.swift       -- Pay up / confirm payment
│   ├── Profile/
│   │   └── ProfileView.swift          -- Stats, history, journal, settings
│   ├── Friends/
│   │   └── FriendsView.swift          -- Friend list, add friend
│   └── Auth/
│       ├── LoginView.swift            -- Phone/Apple sign in
│       └── OnboardingView.swift       -- First-time setup
├── Services/
│   ├── SupabaseService.swift          -- Supabase client config
│   ├── AuthService.swift              -- Auth methods
│   ├── BetService.swift               -- Bet CRUD operations
│   ├── StorageService.swift           -- File upload/download
│   ├── AIAnalysisService.swift        -- Trigger and fetch AI proof analysis
│   ├── JournalService.swift           -- Journal CRUD + insight fetching
│   └── NotificationService.swift      -- APNs registration + handling
└── Utilities/
    ├── Extensions.swift               -- Date formatters, helpers
    └── Constants.swift                -- App-wide constants
```

### Key Swift Dependencies (Swift Package Manager)

| Package | Purpose |
|---|---|
| `supabase-swift` | Official Supabase SDK — auth, database, storage, realtime |
| `supabase-swift` Realtime module | Live bet status updates |

The `supabase-swift` SDK covers auth, database queries, storage uploads, and realtime subscriptions in a single package. Minimal external dependencies needed.

---

## 9. Design Principles

### Tone
- Playful, irreverent, slightly aggressive
- Think: your competitive best friend, not a corporate wellness app
- Copy should make you laugh, not feel lectured

### Visual Style
- Dark mode primary (feels premium, matches the "underground betting" vibe)
- Accent colors: Green (wins/productive), Red (losses/slothful), Gold (money/stakes)
- Bold typography — big numbers, big stakes, big emotions
- Cards and badges should feel like a sports scoreboard, not a to-do list

### UX Priorities
1. **Speed:** Creating a bet should take under 60 seconds
2. **Clarity:** You should always know: What's the bet? How much? When's the deadline? What's the status?
3. **Friction in the right places:** Make it easy to create bets but require intentional confirmation (the "Lock It In" button) so nobody bets accidentally
4. **Delight in outcomes:** Win and loss screens should be dramatic and memorable (confetti for wins, sad trombone energy for losses)

---

## 10. Metrics That Matter (MVP)

| Metric | What It Tells Us | Target (First 3 Months) |
|---|---|---|
| **User Sign-ups** | Are people interested? | 1,000 |
| **Bets Created** | Are people using the core feature? | 3,000 |
| **Bet Acceptance Rate** | Are friends engaging? | >70% |
| **Proof Submission Rate** | Are people following through on goals? | >60% |
| **Bet Completion Rate** | Are bets being resolved (not abandoned)? | >80% |
| **D7 Retention** | Are users coming back? | >30% |
| **Viral Coefficient** | Is each user bringing in a friend? | >1.0 (every user invites at least 1 friend who signs up) |
| **NPS** | Do users love it? | >50 |

---

## 11. MVP Development Timeline (Estimated)

| Phase | Duration | Deliverables |
|---|---|---|
| **Phase 1: Design** | 2 weeks | Wireframes, UI mockups, user flow diagrams |
| **Phase 2: Backend** | 3 weeks | Auth, database, API endpoints, push notifications |
| **Phase 3: Frontend** | 4 weeks | All screens, camera integration, notification handling |
| **Phase 4: AI Integration** | 2 weeks | AI vision API integration, proof analysis edge function, journal insight generation |
| **Phase 5: Integration** | 2 weeks | Connect frontend to backend, payment deeplinks, file uploads, AI analysis flow |
| **Phase 6: Testing** | 2 weeks | Bug fixes, AI accuracy tuning, beta testing with 20-30 real users |
| **Phase 7: Launch Prep** | 1 week | App store submissions, landing page, launch plan |
| **Total** | ~16 weeks | Full MVP ready for public beta |

*This assumes 1-2 developers working full time. A solo developer could extend this to 18-22 weeks.*

---

## 12. Growth Strategy (Post-Launch)

### Organic / Viral
- **Built-in virality:** Every bet requires a second person → every user recruits at least one friend
- **Shareable moments:** Win/loss screens designed to be screenshot-worthy for Instagram Stories and TikTok
- **Invite rewards:** "Create your first bet free, invite a friend to unlock unlimited bets" (or similar)

### Content / Social
- **TikTok-first marketing:** Short videos of real people losing bets and paying up
- **"I lost $50 because..."** user stories — authentic, funny, relatable
- **Meme potential:** The Sloth Tax brand and terminology lend themselves to memes

### Retention
- **Streaks:** Consecutive bets won without a loss
- **Seasonal challenges:** "New Year, New Bets" — January push for gym/health goals
- **Rivalry stats:** Head-to-head records between friends fuel ongoing competition

---

## 13. Post-MVP Roadmap (V2 and Beyond)

| Priority | Feature | Description |
|---|---|---|
| **High** | The Roast Pit | Social feed where automated trash talk is posted when someone misses a deadline |
| **High** | Non-money stakes | Food, pushups, public apology — broader appeal |
| **High** | Group bets | 3+ friends, pot system, last one standing |
| **Medium** | In-app escrow | Hold real money via Stripe Connect — adds trust but adds complexity |
| **Medium** | GPS check-in proof | Auto-verify gym visits, runs, etc. |
| **Medium** | Leaderboards | Monthly rankings among friend groups |
| **Low** | Celebrity Voice Roasts | Monetization: $0.99 for a custom roast notification |
| **Low** | Accountability Contracts | Formal monthly templates with tiered penalties |
| **Low** | Betting marketplace | Public bets that anyone can join |

---

## 14. Risks & Mitigations

| Risk | Impact | Mitigation |
|---|---|---|
| Cold start problem (need two users) | High | Strong invite flow, let people create a bet and send a link that onboards the friend |
| Friends reject valid proof out of spite | Medium | Auto-approve after 48 hours, add appeal system in V2 |
| Real money disputes damage friendships | Medium | Cap bets at $200, clear rules shown before bet is locked, settlement confirmation by both |
| Low retention between bets | Medium | Push notifications suggesting new bets, streak system, rivalry stats |
| App Store rejection (gambling concerns) | High | Frame as accountability/motivation, no house taking a cut in MVP, no random chance involved — it's skill/effort-based |
| Legal concerns around holding money | High | MVP avoids this entirely — external payment only. Revisit with legal counsel for V2 escrow |

---

## Summary

The Sloth Tax MVP is a focused, two-player bet system:

1. **Create** a bet
2. **Set** the money and deadline
3. **Prove** you did it (AI analyzes your proof)
4. **Reflect** on how it felt (private journal)
5. **Get judged** by your friend (assisted by AI context)
6. **Pay up** or keep your money

Everything else is a V2 feature. Ship this core loop, get it in people's hands, and watch the screenshots start spreading.

**Build time:** ~16 weeks with 1-2 devs
**Cost to build:** Depends on team, but a scrappy build could be done for $10K-25K
**First milestone:** 100 bets completed between real friends

---

*"Don't be a lazy piece of shit, or you're buying dinner."*