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
