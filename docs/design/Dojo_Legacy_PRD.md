# Dojo Legacy — Product Requirements & Game Design Specification
> Working design pack for implementation with Godot 4 + C#. The individual files in `design/` remain the canonical modular references for coding agents.

---

# Product Vision

## Working title
**Dojo Legacy**

## Elevator pitch
A charming isometric martial-arts RPG/management sim in which the player grows from an unknown fighter into the founder of a dojo and eventually the steward of a living martial lineage. Time constantly advances. Students train, age, argue, form friendships and rivalries, suffer setbacks, discover techniques, compete for the school, and eventually become instructors, masters or founders of branch schools. The player's philosophy is expressed through actions as much as dialogue.

## Player fantasy
The player should feel that they have created something with history: not merely a maximised building or combat build, but a recognisable school whose techniques, people, values, grudges and victories emerged from play.

## Product pillars
1. **Build people, not units.** Students are persistent characters with personality, memories, relationships and individual development.
2. **Time makes choices meaningful.** Training, travel, teaching, recovery and civic obligations compete for finite days before tournaments and life milestones.
3. **Invent a martial art.** The school's technique graph and doctrine evolve from learned moves, practice, cross-pollination, discoveries and successive masters.
4. **The dojo is an institution.** Facilities, instructors, schedules, resources, prestige and culture determine what the school can accomplish without the founder personally doing everything.
5. **Competition creates stories.** Tournaments require squad selection, scouting, matchup decisions and management of persistent fatigue/injury.
6. **The town tests the philosophy.** Contextual events force the player to decide what the school stands for, with different students reacting according to their personalities.
7. **Legacy outlives the founder.** Characters age. Leadership passes on. Techniques and grudges survive across generations.

## Visual and tonal direction
- Cute, colourful, readable 2D pixel art.
- Pseudo-isometric / elevated top-down presentation reminiscent of richly detailed GBA RPG towns rather than a sterile tycoon interface.
- Warm daily-life animation: sweeping courtyards, group forms, sparring, meals, rain, festivals, quiet evenings.
- Serious enough for rivalries, injuries, disappointment and ageing, but generally hopeful and inviting.
- Avoid grimdark martial-arts clichés as the default tone.

## Platform
Primary target: PC/Steam, with Steam Deck/controller support treated as a first-class requirement. Architecture and UI should preserve a path to console/tablet ports later. Phone is not an initial design constraint.

## Engine / language
Godot 4.x with C# for the simulation/domain layer and Godot scenes/resources for presentation, world composition and UI.

## Commercial shape
Premium standalone indie title. No energy timers, premium currency, gacha, or mechanics designed around monetised waiting.

## Non-goals
- Not a twitch fighting game.
- Not a pure city-builder.
- Not a simple stat-grinder where every decision has one dominant answer.
- Not a morality meter with universally 'good' choices.
- Not a fully procedural world with no authored identity.

---

# Core Game Loop

## Moment-to-moment loop
1. Walk through the dojo/town/world.
2. Speak with students, masters and townspeople; inspect ongoing training and issues.
3. Make time-sensitive choices: teach, train, recruit, scout, travel, intervene in events, construct facilities, rest or compete.
4. Observe simulation outcomes: growth, fatigue, relationships, discoveries, reputation and world changes.
5. Adjust schedules and priorities.

## Weekly/seasonal loop
1. Review upcoming tournament/event calendar.
2. Set individual and group training programmes.
3. Decide which fighters to develop for which roles/divisions.
4. Allocate founder/instructor time.
5. Spend resources on facilities, equipment, travel and staffing.
6. Respond to contextual events.
7. Scout rival dojos and upcoming opponents.
8. Select tournament squad/line-ups.
9. Compete and absorb consequences.
10. Use prestige/results to attract students, invitations and opportunities.

## Long-term loop
Explore -> learn -> combine -> teach -> develop school -> compete -> gain prestige -> attract new students -> delegate -> expand -> evolve philosophy/style -> produce champions/instructors -> choose successor -> continue lineage.

## Pressure sources
- Days until tournament.
- Student fatigue and injury.
- Founder time.
- Funds and facility capacity.
- Student morale/loyalty.
- Age windows and competition eligibility.
- Rival dojo growth.
- Philosophy/reputation consequences.
- Seasonal travel/weather/event conditions.

## Desired decision quality
A good decision should often solve one problem while worsening another. Example: a six-hour flood rescue boosts community respect and student courage but cancels training and may injure a tournament fighter nine days before Regionals.

---

# Time & Calendar System

## Purpose
Time is a strategic resource. The player should routinely think, 'There are 19 days until the qualifier; what can realistically be achieved?'

## Calendar hierarchy
- Minute / hour: local activities and travel within a settlement.
- Day: schedules, recovery, lessons and event resolution.
- Week: training-plan review and tournament preparation.
- Season: event pools, weather, competitions and recruitment rhythms.
- Year: ageing, rankings, championships and institutional history.

## Clock behaviour
- World time advances while exploring and during activities.
- Management/detail screens pause by default unless explicitly designated as simulation views.
- Speed controls: pause, 1x, 2x, 4x (exact values subject to playtest).
- Long activities advance time as a block but show consequential interruptions.

## Example daily schedule
06:00 Conditioning
08:00 Breakfast
09:00 Technique class
12:00 Lunch
13:00 Sparring
15:00 Rest / chores
17:00 Individual study
19:00 Free time
22:00 Sleep

## Scheduling model
Each character has scheduled blocks and can also be interrupted by events, injury, travel or player orders. Schedules may be templates (Beginner, Tournament Prep, Recovery, Instructor Duty) with per-character overrides.

## Founder time
The playable master is not an omnipresent cursor. Personal teaching, scouting, travel, administration and self-training consume the founder's clock. Delegation is therefore a primary progression vector.

## Deadlines
Tournaments, applications, invitations, seasonal festivals and travel windows appear on the calendar. Missing one is allowed. The game should not assume the player can complete all content in one generation.

## Travel
Travel consumes hours/days depending on route. Training retreats can create meaningful gambles: e.g. 2 days outbound + 10 training days + 2 days return with Nationals in 23 days.

## Ageing pace
Target initially: approximately 8-12 hours of normal play per in-game year, tunable after prototype. Time compression must allow multi-generation play without making individual students feel disposable.

---

# Characters, Traits & Relationships

## Character types
- Playable founder/master.
- Students.
- Senior students / instructors.
- Rival students and masters.
- Town NPCs.
- Family/legacy characters where relevant.
- Officials, nobles/patrons, travelling masters, merchants and organisers.

## Core physical/combat attributes
Initial candidate set:
- Power: striking/throwing force.
- Speed: action and movement speed.
- Agility: evasive movement/body control.
- Endurance: sustainable exertion.
- Toughness: resistance to damage/injury.
- Technique: execution quality and technical ceiling modifier.
- Balance: stance stability and resistance to displacement.
- Reach: largely anatomical/equipment-derived, not freely trained.

## Mental/development attributes
- Discipline: ability to follow programmes and train unsupervised.
- Courage: behaviour under pressure and risk.
- Judgement: tactical/event decision quality.
- Focus: learning/technique retention.
- Creativity: chance to discover variants/new combinations.
- Leadership: effectiveness leading groups and instructing.
- Teaching: ability to transmit known techniques.
- Confidence: performance under attention; can become overconfidence.
- Resilience: psychological recovery from defeat/setbacks.

## Personality dimensions
Use continuous underlying dimensions, with named traits emerging from thresholds/combinations rather than fixed immutable labels.
- Aggression
- Discipline
- Compassion
- Confidence
- Independence
- Ambition
- Patience
- Sociability
- Tradition vs experimentation
- Loyalty tendency
- Risk tolerance
- Pride

Examples:
- High aggression + high confidence -> Bold / Hot-headed.
- High discipline + high patience -> Methodical.
- High independence + high experimentation -> Maverick.
- High compassion + high courage -> Protective.

## Aptitudes
Aptitudes are relatively stable learning affinities, not current skill levels:
- Striking
- Kicking
- Grappling
- Throws
- Defence
- Footwork
- Conditioning
- Weapon disciplines if ever added
- Teaching
- Leadership

A low-aptitude student can still become good through time, instruction and discipline; aptitude primarily shapes rate/ceiling, not hard locks.

## Physical profile
- Age
- Height
- Weight / weight class
- Dominant side
- Body type tendencies
- Current health
- Fatigue
- Injury state(s)

## Social state
- Loyalty to dojo
- Respect for master
- Morale
- Sense of belonging
- Homesickness (for residents)
- Rivalries
- Friendships
- Mentor relationship
- Romantic/family systems are optional later, not MVP-critical.

## Pairwise relationships
Each important character pair can track dimensions such as:
- Affection
- Respect
- Rivalry
- Trust
- Resentment
- Familiarity

These values influence sparring intensity, teaching, arguments, event options, transfer/defection risk and team performance.

## Memories
Significant events become persistent memory records:
- Joined school.
- First tournament victory.
- Humiliating loss.
- Master trusted student with responsibility.
- Injured by rival.
- Helped rescue villagers.
- Was denied tournament selection.
- Disagreed with master's philosophical choice.

A memory includes timestamp, participants, tags, intensity and emotional interpretation. Later events may query memories to unlock dialogue/options or modify reactions.

## Personality evolution
Personality changes slowly through repeated experiences, mentoring, success/failure and life stage. Events should move dimensions in small amounts; landmark memories may create stronger shifts.

## Playable master
The master uses the same underlying character model as students plus:
- Personal reputation.
- Teaching authority.
- School ownership/leadership role.
- Philosophy influence.
- Style authorship/contribution history.
- Administrative responsibilities.

This avoids a special 'god entity' and supports eventual succession into another character.

---

# Dojo Management

## Dojo properties
- Name
- Founding date
- Founder
- Current master
- Location
- Prestige
- Community respect
- Fear / intimidation
- Noble/institutional recognition
- Integrity / philosophical consistency
- Financial health
- Student capacity
- Residential capacity
- Training capacity by activity
- Cleanliness/maintenance
- Comfort
- Safety
- Culture tags
- Known rivals/allies
- Style(s) taught
- Branch schools

## Resources
- Money
- Food
- Training equipment durability/supply
- Medicine / recovery supplies
- Building materials (optional abstraction)
- Instructor time
- Founder time
- Facility slots / land
- Prestige/influence (not directly spendable everywhere)
- Knowledge/archive records

## Facility categories
### Core
- Training floor / courtyard
- Changing/storage area
- Office
- Kitchen / eating area

### Training
- Sparring floor
- Heavy bags / striking posts
- Training dummies
- Strength room
- Conditioning yard
- Footwork course
- Grappling mats
- Technique studio

### Recovery
- Bathhouse/showers
- Medical room
- Rest area
- Improved dormitories

### Culture / knowledge
- Meditation garden
- Shrine / philosophy hall (culturally flexible presentation)
- Library
- Archive
- Trophy/history hall

### Expansion / operations
- Dormitories
- Guest quarters
- Administration office
- Recruitment desk
- Instructor quarters
- Larger spectator hall

## Facility design principle
Avoid pure '+10% XP' upgrades when possible. A facility should unlock behaviour, capacity or autonomy.
Examples:
- Sparring floor: autonomous sparring and structured match simulations.
- Library: independent technique study; preserves research.
- Archive: protects techniques from being forgotten when holders die/leave.
- Medical room: faster recovery and better injury prognosis.
- Dormitory: accepts distant students.
- Admin office + staff: removes founder time costs from routine applications/registration.

## Institutional tech tree
Branches:
- Training
- Instruction
- Operations
- Culture
- Medicine
- Prestige/outreach
- Knowledge preservation

Unlock requirements can combine money, prestige, prerequisite facilities, staff expertise, philosophy and milestones.

## Example progression
Training Mats -> Dedicated Sparring Floor -> Advanced Coaching Stations -> Specialist Wings

Basic Lessons -> Senior Student Teaching -> Certified Instructor Roles -> Multi-Class Timetables

Notice Board -> Local Demonstrations -> Regional Invitations -> National Recognition

## Staff roles
- Master
- Senior instructor
- Specialist instructor
- Administrator
- Groundskeeper
- Cook
- Healer/doctor (late/expensive)

Most staff may originate as former students, reinforcing lineage.

## Maintenance
Larger dojos cost more and require labour. Growth should create new organisational problems instead of being an unconditional buff.

---

# Martial Art, Style & Technique System

## Central concept
The player does not simply select Karate/Kung Fu/Judo. The school's martial art emerges as a graph of learned, practised, modified and discovered techniques plus a set of principles.

## Technique properties
- Stable ID
- Display name (player-renamable for school-created techniques)
- Category: stance, strike, kick, defence, counter, movement, grapple, throw, conditioning, tactic
- Range
- Target area / trajectory
- Speed
- Power contribution
- Stamina cost
- Balance cost
- Risk/exposure
- Prerequisites
- Attribute requirements
- Technique mastery per character
- Tags (counter, evasive, rooted, aggressive, circular, etc.)
- Known-by schools/characters
- Origin/history

## Mastery
Suggested ranks: Familiar -> Practised -> Proficient -> Mastered, internally continuous XP/proficiency. Higher mastery improves reliability, efficiency and ability to teach/modify the technique.

## Technique graph
Generic fundamentals branch into specialisations. Cross-branch combinations can create discoverable synthesis nodes.

Example:
Parry III + Angle Step II + Driving Fist III -> chance to discover 'Mountain Turning Fist'.

## Discovery
Sources:
- Personal experimentation.
- Repeated sparring situations.
- Training under travelling masters.
- Observing rival techniques.
- Combining mastered prerequisites.
- A creative student's breakthrough.
- Recovering archival manuscripts (optional world content).

Discovery can be probabilistic but should usually expose progress/insight so it is not opaque RNG.

## School style
A style is a persistent institution-level object containing:
- Name
- Founder
- Founding date
- Principle weights/tags
- Canonical technique graph
- Preferred training methods
- Tactical tendencies
- Historic contributors
- Branch variants
- Public reputation descriptors

## Style identity
Repeated teaching and tournament use produces recognisable tendencies. NPCs can describe a school as defensive, evasive, relentless, technical, brutal, experimental, etc.

## Generational evolution
Each master may contribute techniques or alter doctrine. The style history records attribution:
- Founder Era: Rooted Stance, Iron Guard.
- Second Master Haru: Charging Step, Crushing Palm branch.

## Rival styles
Rival schools use the same system. Their full technique graphs are hidden. Scouting reveals nodes/tendencies. Fighting them can create insight toward counters or inspired techniques.

## Knowledge loss
If a rare technique is known only by one character and is not recorded/taught before that character leaves or dies, it can become unavailable. Archives and multiple instructors reduce this risk.

---

# Training & Progression

## Training inputs
Progress depends on:
- Time spent
- Student aptitude
- Current mastery
- Teacher mastery
- Teacher teaching skill
- Facility quality/capacity
- Training method
- Personality / discipline / focus
- Fatigue
- Injury
- Motivation / morale
- Relationship with instructor
- Sparring partner suitability

## Training types
- Conditioning
- Technique drilling
- Forms
- Sparring
- Scenario sparring
- Strength
- Footwork
- Meditation/focus
- Tactical study
- Observation
- Independent study
- Teaching others (can reinforce mastery)
- Recovery

## Training intensity
Low / Normal / High / Extreme. Higher intensity accelerates adaptation but increases fatigue, injury probability and morale risks.

## Breakthroughs
Training may produce contextual breakthroughs rather than only linear XP:
- Mastery rank increase.
- New trait development.
- New tactical understanding.
- Technique inspiration progress.
- Relationship change after sparring.
- Bad habit if poorly coached.

## Teaching
Personal founder teaching is powerful but costs founder time. Instructors allow scaling. A student may technically know a move but be poor at teaching it.

## Sparring
Pair selection matters:
- Strong mismatch may teach survival or create frustration/injury.
- Close rivals can accelerate growth and rivalry.
- Friends may improve morale but spar less ruthlessly.
- A patient senior can mentor a beginner.

## Fatigue
Persistent across days/tournaments. High fatigue reduces training quality and combat performance and raises injury risk. Rest, sleep, food and facilities affect recovery.

## Injury
Injuries have location, severity, recovery estimate, aggravation risk and technique restrictions. Player can rest, rehabilitate, compete injured or withdraw.

## Tournament preparation
Training plans should permit targeted cycles such as:
- 21-day speed camp.
- 10-day recovery + 8-day technical sharpening.
- Opponent-specific defence practice.

There should rarely be enough time to perfect everything before a major event.

---

# Tournament System

## Purpose
Tournaments turn training/style decisions into high-pressure selection and matchup decisions. They are major calendar anchors and sources of prestige, memories and rivalry.

## Tournament hierarchy
- Village/local open
- Dojo invitational
- Prefectural/regional qualifier
- Regional championship
- National qualifier
- National championship
- Masters exhibitions / special rules events

## Formats
1. Individual bracket: nominate one fighter.
2. Team dual: schools field fighters in sequential bouts; first to N wins.
3. Weight-class team: one selected fighter per division.
4. Winner-stays-on elimination.
5. Squad elimination: defeated fighter removed; remaining roster persists.
6. Invitational special rules: technique restrictions, age brackets, rookies, masters, etc.

## Squad registration
Before an event the player registers eligible students. Some events lock rosters days before competition.

## Stage fighter selection
At each stage/bout the player selects from registered fighters, subject to rules, fatigue and injury. This creates decisions about whether to deploy the ace now or preserve them.

Example:
Iron Mountain roster: Haru (powerful/injured), Mei (technical), Taro (defensive), Jun (fast), Ken (prospect).
Round 1 lightweight: choose Jun/Ken/Mei without perfect knowledge of White Crane's choice.

## Persistent condition
Health, fatigue and injuries persist between bouts and tournament days. A fighter used repeatedly becomes a strategic liability even if undefeated.

## Scouting
Information levels:
- Unknown: name/dojo only.
- Basic: record, weight, visible traits.
- Scouted: tendencies, signature known moves.
- Deep scouting: likely line-up, weaknesses, injury rumours.

Sources include attending events, student scouts, reputation networks and prior fights.

## Hidden line-ups
Depending on format, opponent selections may be simultaneous or partially concealed. This prevents deterministic counter-picking.

## Between-round decisions
- Rest fighter.
- Receive treatment.
- Change tactical instruction.
- Encourage/reprimand.
- Observe another match.
- Save a fighter for later.

## Outcomes
- Prestige changes.
- Individual confidence/memories.
- Rivalries.
- Invitations.
- Student recruitment interest.
- Technique insight.
- Injury.
- Media/public reputation descriptors (abstracted in setting-appropriate form).

## Tournament presentation
Physical venue with walkable lobby/hall where player can see rival sprites, talk to competitors and inspect a large bracket board. Avoid reducing major events to menus only.

---

# World & Dojo Events

## Principle
Events are contextual RPG situations, not random '+5 reputation' popups. They consume time and query characters, relationships, weather, reputation, philosophy and current deadlines.

## Event triggers
- Weather/season.
- Location.
- Rivalry thresholds.
- Specific characters/memories.
- Prestige thresholds.
- Facility/state conditions.
- Town prosperity/trouble.
- Calendar proximity to tournaments.
- Character personality/relationship conflicts.

## Event anatomy
- Trigger/conditions.
- Participants.
- Intro narrative.
- Available interventions and requirements.
- Time/resource cost.
- Resolution checks.
- Character-specific reactions.
- Institutional/reputation effects.
- Memories generated.
- Follow-up event hooks.

## Example: Market confrontation
Haru and Kenji argue with Red Crane students while a crowd gathers.
Options might include:
- Demand apology.
- Hear both sides (2 hours).
- Let senior student resolve it.
- Challenge rival representative.
- Threaten rival.
- Walk away.

Haru (proud/aggressive/loyal) may lose respect if publicly forced to apologise while Mei (disciplined/patient) gains respect for the same decision.

## Example: Flood rescue
Farmer's cattle are trapped after river flooding. Player can go personally, send selected students, donate resources or refuse.

A selected party uses Strength, Courage, Judgement, Agility and relationships. Success may create fatigue, injury, community respect, leadership growth and permanent memories. Training blocks are missed while participants are away.

## Event parties
Non-combat events may use a party-selection interface. Choosing the right *people* is part of play: a strong but reckless student may physically solve the problem while creating new risk.

## Consequence design
Same event outcome should affect characters differently according to:
- Personality.
- Philosophy alignment.
- Relationship to affected person.
- Personal memories.
- Ambition/current goals.

## Event chains
Important outcomes should seed future content: rescued farmer later recommends a talented child; insulted rival escalates a feud; trusted student later volunteers to lead similar relief.

---

# Philosophy & Reputation

## Philosophy
The player establishes and gradually refines principles for the school. Examples:
- Strength exists to protect others.
- Perfection of technique comes before worldly concerns.
- Never retreat.
- Adaptability defeats rigidity.
- Victory is secondary to self-mastery.

Philosophy is not only dialogue flavour. It changes training preferences, event reactions, applicant attraction and student respect.

## Integrity
The game tracks consistency between professed values and observed behaviour. Integrity is contextual rather than a generic morality score.

Example: a school teaching 'strength protects the weak' that refuses flood assistance may lose integrity and student respect, particularly among compassionate members.

## Reputation dimensions
- Martial prestige
- Community respect
- Fear/intimidation
- Noble/institutional recognition
- Integrity
- Sportsmanship/honour (if distinct from integrity)
- Innovation/tradition reputation

## Public descriptors
Derived tags communicate reputation in natural language:
- Helpful to townspeople.
- Exceptional defensive fighters.
- Brutal tournament conduct.
- Experimental school.
- Never refuses a challenge.
- Produces disciplined instructors.

## Recruitment interaction
Applicants have motives and personality. A compassionate student may seek a community-minded school; an ambitious prodigy may prefer a nationally dominant school; a traditional family may reject an experimental dojo.

## Rival relationship
School-to-school relations track respect, resentment, competitive rivalry, ideological conflict and history. Rivalry can be intense without being villainous.

---

# Ageing, Succession & Lineage

## Character lifecycle
Student -> competitor -> senior student -> instructor -> master/branch founder -> elder/retired -> deceased.

Not every character follows every stage. Some leave, change schools, retire young or remain lifelong instructors.

## Age effects
- Physical attributes peak/decline at different rates.
- Technique, judgement, teaching and leadership can continue improving after athletic peak.
- Injury recovery slows with age.
- Tournament eligibility may have age/rookie restrictions.

## Succession
The current master eventually nominates or otherwise produces a successor. Selection may affect loyalty, branch creation and philosophy direction.

On succession, control transfers to the successor using the same character systems. The founder/master remains an NPC if alive.

## Legacy records
Maintain a school history:
- Masters and reign dates.
- Tournament titles.
- Major rivalries.
- Founded techniques and contributors.
- Major civic events.
- Branch schools.
- Famous students.

## Branch schools
Senior students may request permission to establish branches. Choices:
- Approve as affiliated branch.
- Fund/support.
- Refuse.
- Allow independent departure.

Branches can mutate style doctrine over generations and later become allies or rivals.

## Death / knowledge continuity
Retired/deceased masters can leave portraits, records and techniques. Unrecorded rare knowledge may disappear. The emotional goal is for the school building and style tree to function as a visible history of people who are no longer active.

---

# World & Exploration

## Presentation
2D pixel-art world with elevated top-down/pseudo-isometric feel, dense environmental detail and small expressive character sprites. The target emotional reference is colourful GBA-era RPG exploration, not photorealism.

## Initial world scope
For MVP/vertical slice:
- One home town.
- Player dojo.
- One rival dojo.
- Market.
- Farm/riverside.
- Tournament hall.
- Inn/guest house.
- Training wilderness/retreat location.

Later expansion can add neighbouring settlements, regional travel and national hubs.

## Physicality
Important systems should have world representations when feasible:
- Students visibly perform scheduled training.
- Facilities exist in the dojo map.
- Tournament bracket is visible at venue.
- Rivals wait at the gate for challenges.
- Weather changes event possibilities.
- Evening/daytime alters NPC routines.

## Exploration activities
- Talk/relationship scenes.
- Recruit prospects.
- Scout rival schools.
- Train with masters.
- Buy equipment/supplies.
- Attend festivals/tournaments.
- Discover event locations.
- Observe techniques.

## Map design principle
The world should be compact enough that walking feels pleasant, not like wasted simulation time. Local travel must respect time without turning basic navigation into punishment.

---

# Proposed Domain/Data Model

This is an implementation-oriented sketch, not a frozen schema.

## Stable identifier policy
All persisted entities use stable string/Guid IDs. Display names are not identifiers. Data references use IDs and resolve through registries/repositories.

## Character
Fields:
- Id
- Name
- BirthDate
- HomeRegion
- PhysicalProfile
- Attributes
- PersonalityDimensions
- Aptitudes
- TechniqueMastery map<TechniqueId, MasteryState>
- Traits (derived and exceptional)
- Health/Fatigue/Injuries
- DojoMembershipHistory
- CurrentRole
- Relationships map<CharacterId, RelationshipState>
- Memories list<MemoryRecord>
- Schedule
- Goals/Ambitions
- Reputation

## Dojo
- Id, Name, FoundingDate
- FounderCharacterId, CurrentMasterId
- LocationId
- PhilosophyId/Principles
- StyleIds
- Members/Roles
- Facilities
- Resources
- ReputationDimensions
- Rivalries/Alliances
- TechUnlocks
- HistoryLog
- BranchDojoIds

## TechniqueDefinition
Mostly immutable design content:
- Id, category, tags, base mechanics, prerequisite expressions, animation/presentation keys.

## TechniqueKnowledge / Mastery
Character-specific:
- TechniqueId
- XP/proficiency
- MasteryRank
- TeachingConfidence
- DiscoveryInsight

## Style
- Id, name, founder, date
- Principle weights
- Canonical technique node graph
- Contributions/history
- Tactical identity weights
- BranchOf optional

## FacilityInstance
- DefinitionId
- Level/state
- Condition
- Capacity
- AssignedStaff
- Construction/maintenance state

## Tournament
- Id, definition/rules
- Calendar dates
- Venue
- Eligibility
- Registered dojos/squads
- Bracket/round state
- Bout results
- Prizes/prestige

## EventDefinition
Authored template:
- Id
- Trigger conditions
- Participant selectors
- Choice definitions
- Resolution scripts/rules
- Follow-up hooks

## EventInstance
- DefinitionId
- Spawn time/location
- Bound participants
- Current state
- Chosen option
- Result

## MemoryRecord
- Id/type
- Date
- Participant IDs
- Location
- Tags
- Intensity
- Emotional valence/interpretation
- Source event/tournament/bout ID

## RelationshipState
- Familiarity
- Affection
- Respect
- Trust
- Rivalry
- Resentment
- LastInteractionDate

## Simulation services
Suggested pure/mostly pure C# services:
- TimeService
- ScheduleService
- TrainingResolver
- RelationshipResolver
- EventEligibilityService
- EventResolver
- TournamentService
- CombatSimulationService
- InjuryService
- ReputationService
- PhilosophyIntegrityService
- TechniqueDiscoveryService
- RecruitmentService
- AgingService
- SuccessionService

## Save philosophy
Simulation state should be serialisable independently from Godot scene state where practical. Presentation nodes should bind to domain state rather than own essential game truth.

---

# UI / UX

## Input target
Mouse/keyboard and controller from the beginning. Steam Deck target is first-class. Touch is a possible later adaptation.

## Key HUD
- Date/time/season.
- Next major event + days remaining.
- Money.
- Prestige.
- Contextual alerts.
- Time controls.

## Core management screens
- Calendar / schedule.
- Student roster.
- Student detail.
- Dojo overview.
- Facility/tech tree.
- Martial style technique graph.
- Tournament roster/bracket/scouting.
- School history/lineage.
- Reputation/philosophy.

## Student detail
Should make the person legible at a glance:
- Portrait/sprite.
- Age/role.
- physical/mental attributes.
- personality descriptors + underlying dimensions where appropriate.
- aptitudes.
- current training plan.
- technique mastery.
- fatigue/injury.
- relationships.
- key memories.
- ambitions.

## Technique graph UX
Pan/zoom graph, controller navigable. Distinguish known, teachable, in-research, hinted and unknown/synthesis nodes. Historic attribution can be inspected per node.

## Tournament UX
Roster cards with condition, fatigue, weight class, tactical traits and known matchup info. Selecting a fighter should make opportunity cost obvious.

## Information philosophy
Expose enough causality that players can learn the simulation. Avoid showing every hidden probability as a spreadsheet unless an advanced tooltip/settings mode is enabled.

---

# Technical Architecture

## Stack
- Godot 4.x
- C# / .NET supported by target Godot version
- 2D rendering
- Git
- Data authored in Godot Resources, JSON/YAML-like content pipeline, or strongly typed C# definitions; choose one primary content workflow during prototype and avoid duplicated truth.

## Architecture principle
Separate simulation/domain state from presentation.

Godot responsibilities:
- Scenes/maps
- Rendering/sprites/animation
- Input
- Camera
- Audio
- UI
- World interaction adapters

C# domain responsibilities:
- Characters
- Dojos
- Techniques/styles
- Calendar
- Training
- Events
- Tournament state
- Relationships
- Reputation
- Lineage
- Saveable simulation

## Simulation cadence
Do not update every off-screen entity every rendered frame. Use scheduled simulation ticks/events:
- Minute/hour for immediate local activity.
- End-of-block for training resolution.
- Daily tick for recovery, maintenance and broader AI.
- Event-driven tournament and relationship updates.

## Determinism
Where practical, simulation resolvers should accept an injected RNG interface/seed to make tests and bug reproduction possible.

## Testing priorities
Unit-test:
- training calculations
- event eligibility
- relationship changes
- philosophy integrity
- tournament bracket rules
- persistent fatigue/injury
- technique prerequisite/discovery logic
- ageing/succession
- save/load round trips

## Content over code
Events, facilities, techniques, tournament definitions and most balance numbers should be data-driven. Avoid adding a bespoke C# class for every piece of content.

---

# MVP / Roadmap

## Prototype: prove the loop
Scope:
- One dojo room/courtyard.
- One playable master.
- Five students.
- One rival dojo.
- ~10 techniques.
- Three facilities/upgrades.
- Basic daily schedules.
- Training/fatigue.
- One team tournament.
- Three contextual events.
- Prestige and basic recruitment.

Success question: Is train -> develop style -> select team -> compete -> gain prestige -> improve dojo/students fun with placeholder art?

## Vertical slice
Add:
- Small explorable town.
- 12-20 students over time.
- Rich personality/relationships.
- 25-40 techniques and synthesis.
- Facility tech tree.
- Tournament bracket venue.
- Rival scouting.
- 15-25 events with chains.
- Philosophy/integrity.
- First succession proof.
- Representative final-ish art/audio for one district.

## Alpha
- Multi-year campaign.
- Multiple dojos and tournament tiers.
- Branch schools.
- Broader event library.
- Robust save/load.
- Controller/Deck QA.
- Balance and onboarding.

## Explicitly defer
- Online multiplayer.
- Full procedural world generation.
- Large weapon system.
- Romance/family simulation.
- Mobile-specific UI.
- Dozens of towns before core loop proven.

---

# Content Examples

## Example player school
**Iron Mountain School**
Principle: Endure pressure; yield no ground. Strength should protect the community.
Known for: rooted defence, counterattacks, disciplined students.

## Example student: Haru
Age: 17
Background: farmer's son
Strengths: Power, Endurance, Ambition
Weaknesses: Patience, Judgement
Personality: proud, aggressive, loyal, confident
Aptitudes: strong striking, average footwork, weak teaching
Possible arc: hot-headed competitor -> protective champion -> stern instructor.

## Example student: Mei
Age: 18
Strengths: Technique, Agility, Judgement, Focus
Personality: patient, disciplined, experimental
Aptitudes: defence, counters, teaching
Possible arc: develops Flowing Counter after repeatedly failing to penetrate Haru's guard.

## Example technique chain
Rooted Stance -> Iron Guard -> Stone Counter
Angle Step -> Circular Footwork
Iron Guard + Angle Step + Driving Fist -> Mountain Turning Fist (synthesis)

## Example dojo facilities
- Basic Mats: enables safe drilling, capacity 6.
- Sparring Floor: autonomous sparring, capacity 4 pairs.
- Meditation Garden: focus/discipline training and philosophy scenes.
- Archive: records mastered school techniques and lineage attribution.
- Medical Room: diagnosis + improved recovery.

## Example tournament
Kanto Regional Championship
- 8 dojos
- registered squad of 5
- best-of-5 school duals
- one lightweight bout, one middleweight, one heavyweight, two open selections
- health/fatigue persist through same-day rounds
- rosters locked 3 days before event

## Example event: Flooded Farm
Trigger: heavy rain + farmer relationship exists.
Choice: personally lead; send selected students; donate; refuse.
Potential checks: strength, agility, courage, judgement, leadership.
Potential consequences: missed training, fatigue, ankle injury, community respect, leadership growth, philosophy integrity, memories.

## Example event: Rival Market Argument
Participants: two students + rival dojo pair.
Different intervention choices produce different respect changes based on pride, discipline, loyalty and rivalry memories.

---

# Balancing & Simulation Notes

## Core anti-pattern to avoid
Do not let the optimal strategy be 'always train hardest, enter every tournament, build every upgrade'. Time, fatigue, money and social consequences must make specialisation viable.

## Example training effectiveness model
Conceptual only:
EffectiveXP = BaseRate * Time * Aptitude * InstructorFactor * FacilityFactor * MotivationFactor * FatiguePenalty * InjuryPenalty

Use diminishing returns as mastery rises. Extremely high aptitude should accelerate growth but not eliminate time cost.

## Injury risk
Risk increases with intensity, fatigue, unsafe facilities, mismatch in sparring and pre-existing injuries. Good coaching/toughness reduce risk but never to zero.

## Event resolution
Prefer weighted outcomes with readable contributing factors over binary stat gates. Important failures should create stories, not simply waste the player's time.

## Reputation
Use bounded dimensions and diminishing gains. Winning the same low-level tournament repeatedly should cease generating major prestige.

## Prestige snowball control
Higher prestige brings stronger applicants but also:
- increased expectations
- tougher invitations/challenges
- higher operating costs
- poaching pressure
- political/social obligations
- more complex student management

## Student churn
Not every good applicant should stay forever. Ambition, poor fit, selection disappointment, philosophy mismatch, rival poaching and life events may cause departure.

## Rival growth
Rival dojos simulate at a coarser level. They recruit, train, compete and evolve styles without requiring frame-level simulation.

---

# AI Implementation Guide (Codex / Claude)

## Read order for agents
1. `README.md`
2. `design/00_PRODUCT_VISION.md`
3. Relevant mechanic spec(s)
4. `design/12_DATA_MODEL.md`
5. `design/14_TECHNICAL_ARCHITECTURE.md`
6. `design/15_MVP_ROADMAP.md`

## Rules
- Do not silently invent major mechanics that contradict the design docs.
- Prefer small vertical implementations over broad scaffolding.
- Keep simulation logic testable outside Godot nodes where practical.
- Godot Nodes should not become the sole owners of durable simulation state.
- Use stable IDs for persisted content/entities.
- Make RNG injectable/seedable in simulation services.
- Put balance values/content in data when feasible.
- Add tests for deterministic domain logic.
- Preserve save compatibility deliberately; version saved state once persistence exists.
- Document any intentional deviation from the PRD in `design/DECISIONS.md` (create when first needed).

## Suggested repository structure
```
/game
  /scenes
  /ui
  /art
  /audio
/src
  /Domain
  /Simulation
  /Application
  /GodotAdapters
/tests
  /Domain.Tests
  /Simulation.Tests
/design
/docs
```

Exact structure can be adapted to Godot C# conventions, but keep presentation and domain separation obvious.

## First implementation target
Build a headless/domain prototype before polished world art:
- GameClock
- Character + traits
- Training resolver
- Dojo
- 10 techniques
- Simple style graph
- Tournament squad + bracket
- Persistent fatigue
- Event resolver

Then bind it to one playable dojo scene.
