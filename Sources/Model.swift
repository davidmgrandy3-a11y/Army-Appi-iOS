import Foundation

enum BenefitCategory: String, CaseIterable, Identifiable, Hashable {
    case all = "All"
    case pay = "Pay & Allowances"
    case education = "Education"
    case healthcare = "Healthcare"
    case family = "Housing & Family"
    case retirement = "Retirement"
    case saved = "Saved"

    var id: String { rawValue }
    var label: String { rawValue }
}

enum GuideIconType: String, Hashable {
    case pay, housing, food, education, certification, healthcare, retirement
    case leave, shield, travel, formation, fitness, wrench, leadership
    case nightLife, store, recreation, community, career, homeLoan

    var systemImage: String {
        switch self {
        case .pay: return "dollarsign.circle.fill"
        case .housing: return "house.fill"
        case .food: return "fork.knife"
        case .education: return "graduationcap.fill"
        case .certification: return "checkmark.seal.fill"
        case .healthcare: return "cross.case.fill"
        case .retirement: return "chart.line.uptrend.xyaxis"
        case .leave: return "calendar.badge.clock"
        case .shield: return "shield.fill"
        case .travel: return "airplane"
        case .formation: return "person.3.fill"
        case .fitness: return "figure.run"
        case .wrench: return "wrench.and.screwdriver.fill"
        case .leadership: return "star.fill"
        case .nightLife: return "moon.stars.fill"
        case .store: return "bag.fill"
        case .recreation: return "gamecontroller.fill"
        case .community: return "person.2.fill"
        case .career: return "briefcase.fill"
        case .homeLoan: return "key.fill"
        }
    }
}

struct ArmyBenefit: Identifiable, Hashable {
    let id: String
    let title: String
    let shortBadge: String
    let category: BenefitCategory
    let headlineMetric: String
    let summary: String
    let eligibility: String
    let realWorldValue: String
    let keyHighlights: [String]
    let proTip: String
    let iconType: GuideIconType
}

struct PayGradeOption: Identifiable, Hashable {
    let code: String
    let title: String
    let typicalYears: String
    let monthlyBasePay: Int
    let monthlyBas: Int
    let monthlyBahSingle: Int
    let monthlyBahDependents: Int
    var isOfficer: Bool = false

    var id: String { code }
}

enum MosTrack: String, CaseIterable, Identifiable, Hashable {
    case infantry = "11B"
    case medic = "68W"
    case cyber = "17C"

    var id: String { rawValue }
    var code: String { rawValue }

    var title: String {
        switch self {
        case .infantry: return "Infantryman"
        case .medic: return "Combat Medic Specialist"
        case .cyber: return "Cyber Operations Specialist"
        }
    }

    var shortLabel: String {
        switch self {
        case .infantry: return "11B Infantry"
        case .medic: return "68W Medic"
        case .cyber: return "17C Cyber"
        }
    }

    var summary: String {
        switch self {
        case .infantry: return "Tactical readiness, field leadership, squad maneuvers, and weapons mastery."
        case .medic: return "Emergency trauma care, troop medical clinic rotations, and EMT certification."
        case .cyber: return "Network defense, mission cyber analysis, and high-clearance tech operations."
        }
    }
}

struct ActivityInfoPopup: Identifiable, Hashable {
    let id: String
    let triggerLabel: String
    let title: String
    let categoryTag: String
    let keyStat: String
    let militaryPurpose: String
    let personalBenefit: String
    let insiderTip: String
}

struct DayChoice: Identifiable, Hashable {
    let id: String
    let title: String
    let subtitle: String
    let outcomeNarrative: String
    let fitnessDelta: Int
    let camaraderieDelta: Int
    let careerDelta: Int
    let balanceDelta: Int
}

struct DayChapter: Identifiable, Hashable {
    let id: String
    let stepNumber: Int
    let militaryTime: String
    let timeRangeLabel: String
    let title: String
    let location: String
    let sceneNarrative: String
    let mosFlavorByTrack: [MosTrack: String]
    let iconType: GuideIconType
    let infoPopups: [ActivityInfoPopup]
    let choices: [DayChoice]
}

struct BaseFacility: Identifiable, Hashable {
    let id: String
    let title: String
    let tag: String
    let costSummary: String
    let shortSummary: String
    let detailedOverview: String
    let whatToExpect: [String]
    let insiderTip: String
    let iconType: GuideIconType
}

struct HousingOption: Identifiable, Hashable {
    let id: String
    let title: String
    let whoLivesHere: String
    let outOfPocketCost: String
    let livingSpace: String
    let highlights: [String]
    let tradeoffs: [String]
}

struct TransitionMilestone: Identifiable, Hashable {
    let id: String
    let timelineLabel: String
    let title: String
    let summary: String
    let whyItMatters: String
    let actionItems: [String]
}

struct VeteranBenefit: Identifiable, Hashable {
    let id: String
    let title: String
    let headlineValue: String
    let shortSummary: String
    let eligibility: String
    let details: [String]
    let proTip: String
    let iconType: GuideIconType
}

struct CareerTranslation: Identifiable, Hashable {
    let mosCode: String
    let armyTitle: String
    let civilianRoles: [String]
    let credentialsEarned: [String]
    let salaryContext: String
    let translationTip: String

    var id: String { mosCode }
}
