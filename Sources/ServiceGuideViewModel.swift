import Foundation
import Combine

struct CompensationBreakdown {
    let monthlyBasePay: Int
    let monthlyHousingValue: Int
    let monthlyFoodValue: Int
    let monthlyHealthcareValue: Int
    let monthlyRetirementEducationValue: Int
    let isBarracksHousing: Bool

    var totalMonthlyPackage: Int {
        monthlyBasePay + monthlyHousingValue + monthlyFoodValue +
            monthlyHealthcareValue + monthlyRetirementEducationValue
    }

    var estimatedAnnualCivilianEquivalent: Int {
        let preTaxAllowanceBoost = Int(Double(monthlyHousingValue + monthlyFoodValue) * 0.22)
        return (totalMonthlyPackage + preTaxAllowanceBoost) * 12
    }
}

struct DaySimState {
    var selectedTrack: MosTrack = .infantry
    var currentChapterIndex: Int = 0
    var selectedChoicesByChapter: [String: DayChoice] = [:]
    var inspectedPopupIds: Set<String> = []
    var activeInfoPopup: ActivityInfoPopup? = nil
    var fitnessScore: Int = 50
    var camaraderieScore: Int = 50
    var careerScore: Int = 50
    var balanceScore: Int = 50
    var isDebriefVisible: Bool = false
    var hasCompletedPreviously: Bool = false

    var chapters: [DayChapter] { DaySimulatorData.chapters }

    var currentChapter: DayChapter {
        let safeIndex = min(max(currentChapterIndex, 0), chapters.count - 1)
        return chapters[safeIndex]
    }

    var currentSelection: DayChoice? {
        selectedChoicesByChapter[currentChapter.id]
    }

    var completedCount: Int {
        selectedChoicesByChapter.count
    }

    var totalPopupCount: Int {
        chapters.reduce(0) { $0 + $1.infoPopups.count }
    }
}

@MainActor
final class ServiceGuideViewModel: ObservableObject {

    private enum PrefKeys {
        static let savedBenefitIds = "sg_saved_benefit_ids"
        static let payGradeCode = "sg_pay_grade_code"
        static let mosCode = "sg_mos_code"
        static let completedDaySim = "sg_completed_day_sim"
    }

    private let defaults = UserDefaults.standard
    private let barracksGrades: Set<String> = ["E-1", "E-2", "E-3", "E-4"]

    // Benefits Tab
    @Published var selectedCategory: BenefitCategory = .all
    @Published var savedBenefitIds: Set<String>
    @Published var selectedPayGrade: PayGradeOption
    @Published var hasDependents: Bool = false
    @Published var livesOnBaseBarracks: Bool = true
    @Published var activeBenefitDetail: ArmyBenefit? = nil

    // Day Simulator Tab
    @Published var daySim: DaySimState

    // Base Life Tab
    @Published var selectedHousingIndex: Int = 0
    @Published var activeFacilityDetail: BaseFacility? = nil

    // After Service Tab
    @Published var expandedMilestoneId: String? = "m_18"
    @Published var selectedCareerMosCode: String = "11B"
    @Published var activeVeteranBenefit: VeteranBenefit? = nil

    // Global About / Disclaimer
    @Published var showAboutDialog: Bool = false

    init() {
        let savedIds = Set(defaults.stringArray(forKey: PrefKeys.savedBenefitIds) ?? [])
        let savedGradeCode = defaults.string(forKey: PrefKeys.payGradeCode) ?? "E-4"
        let matchedGrade = BenefitsAndLifeData.payGrades.first { $0.code == savedGradeCode }
            ?? BenefitsAndLifeData.payGrades[3]

        let savedMosCode = defaults.string(forKey: PrefKeys.mosCode) ?? MosTrack.infantry.code
        let matchedTrack = MosTrack.allCases.first { $0.code == savedMosCode } ?? .infantry
        let completedPrev = defaults.bool(forKey: PrefKeys.completedDaySim)

        self.savedBenefitIds = savedIds
        self.selectedPayGrade = matchedGrade
        self.daySim = DaySimState(
            selectedTrack: matchedTrack,
            hasCompletedPreviously: completedPrev
        )
    }

    var filteredBenefits: [ArmyBenefit] {
        switch selectedCategory {
        case .all:
            return BenefitsAndLifeData.benefits
        case .saved:
            return BenefitsAndLifeData.benefits.filter { savedBenefitIds.contains($0.id) }
        default:
            return BenefitsAndLifeData.benefits.filter { $0.category == selectedCategory }
        }
    }

    var compensationBreakdown: CompensationBreakdown {
        let grade = selectedPayGrade
        let useBarracks = livesOnBaseBarracks && !hasDependents && !grade.isOfficer && barracksGrades.contains(grade.code)
        let housingVal: Int
        if hasDependents {
            housingVal = grade.monthlyBahDependents
        } else if useBarracks {
            housingVal = Int(Double(grade.monthlyBahSingle) * 0.85)
        } else {
            housingVal = grade.monthlyBahSingle
        }
        let healthcareVal = hasDependents ? 1450 : 650
        let tspAndEduVal = Int(Double(grade.monthlyBasePay) * 0.05) + 375
        return CompensationBreakdown(
            monthlyBasePay: grade.monthlyBasePay,
            monthlyHousingValue: housingVal,
            monthlyFoodValue: grade.monthlyBas,
            monthlyHealthcareValue: healthcareVal,
            monthlyRetirementEducationValue: tspAndEduVal,
            isBarracksHousing: useBarracks
        )
    }

    // --- Benefits Actions ---
    func selectBenefitCategory(_ category: BenefitCategory) {
        selectedCategory = category
    }

    func selectPayGrade(_ grade: PayGradeOption) {
        let canLiveInBarracks = !grade.isOfficer && barracksGrades.contains(grade.code)
        selectedPayGrade = grade
        if !(canLiveInBarracks && !hasDependents) {
            livesOnBaseBarracks = false
        }
        defaults.set(grade.code, forKey: PrefKeys.payGradeCode)
    }

    func setHasDependents(_ value: Bool) {
        hasDependents = value
        if value {
            livesOnBaseBarracks = false
        }
    }

    func setLivesOnBaseBarracks(_ onBase: Bool) {
        livesOnBaseBarracks = onBase
    }

    func toggleBookmark(_ benefitId: String) {
        if savedBenefitIds.contains(benefitId) {
            savedBenefitIds.remove(benefitId)
        } else {
            savedBenefitIds.insert(benefitId)
        }
        defaults.set(Array(savedBenefitIds), forKey: PrefKeys.savedBenefitIds)
    }

    func openBenefitDetail(_ benefit: ArmyBenefit) {
        activeBenefitDetail = benefit
    }

    func closeBenefitDetail() {
        activeBenefitDetail = nil
    }

    // --- Interactive Day Simulator Actions ---
    func selectMosTrack(_ track: MosTrack) {
        daySim.selectedTrack = track
        defaults.set(track.code, forKey: PrefKeys.mosCode)
    }

    func jumpToChapter(_ index: Int) {
        let safeIndex = min(max(index, 0), DaySimulatorData.chapters.count - 1)
        daySim.currentChapterIndex = safeIndex
        daySim.isDebriefVisible = false
    }

    func openInfoPopup(_ popup: ActivityInfoPopup) {
        daySim.activeInfoPopup = popup
        daySim.inspectedPopupIds.insert(popup.id)
    }

    func dismissInfoPopup() {
        daySim.activeInfoPopup = nil
    }

    func selectDayChoice(chapterId: String, choice: DayChoice) {
        daySim.selectedChoicesByChapter[chapterId] = choice
        let scores = recalculateScores(Array(daySim.selectedChoicesByChapter.values))
        daySim.fitnessScore = scores.0
        daySim.camaraderieScore = scores.1
        daySim.careerScore = scores.2
        daySim.balanceScore = scores.3
    }

    func advanceToNextChapter() {
        if daySim.currentChapterIndex < daySim.chapters.count - 1 {
            daySim.currentChapterIndex += 1
        } else {
            daySim.isDebriefVisible = true
            daySim.hasCompletedPreviously = true
            defaults.set(true, forKey: PrefKeys.completedDaySim)
        }
    }

    func restartDaySimulator() {
        let track = daySim.selectedTrack
        let completed = daySim.hasCompletedPreviously
        daySim = DaySimState(selectedTrack: track, hasCompletedPreviously: completed)
    }

    private func recalculateScores(_ choices: [DayChoice]) -> (Int, Int, Int, Int) {
        var fitness = 42
        var camaraderie = 42
        var career = 42
        var balance = 42
        for c in choices {
            fitness += c.fitnessDelta
            camaraderie += c.camaraderieDelta
            career += c.careerDelta
            balance += c.balanceDelta
        }
        return (
            min(max(fitness, 0), 100),
            min(max(camaraderie, 0), 100),
            min(max(career, 0), 100),
            min(max(balance, 0), 100)
        )
    }

    // --- Base Life Actions ---
    func selectHousingOption(_ index: Int) {
        selectedHousingIndex = index
    }

    func openFacilityDetail(_ facility: BaseFacility) {
        activeFacilityDetail = facility
    }

    func closeFacilityDetail() {
        activeFacilityDetail = nil
    }

    // --- After Service Actions ---
    func toggleMilestone(_ milestoneId: String) {
        expandedMilestoneId = (expandedMilestoneId == milestoneId) ? nil : milestoneId
    }

    func selectCareerMos(_ mosCode: String) {
        selectedCareerMosCode = mosCode
    }

    func openVeteranBenefit(_ benefit: VeteranBenefit) {
        activeVeteranBenefit = benefit
    }

    func closeVeteranBenefit() {
        activeVeteranBenefit = nil
    }

    // --- Global About / Disclaimer ---
    func setAboutDialogVisible(_ visible: Bool) {
        showAboutDialog = visible
    }
}
