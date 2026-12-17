import SwiftUI

private let rotatedHeroImages = [
    "parachute",
    "halo",
    "wallclimb",
    "boots",
    "aast_lift",
    "army_navy_game",
    "golden_knights"
].shuffled()

private func resolveHeroImageName(for systemImage: String) -> String {
    switch systemImage {
    case "shield.fill": return rotatedHeroImages[0]
    case "safari.fill": return rotatedHeroImages[1]
    case "building.2.fill": return rotatedHeroImages[2]
    case "graduationcap.fill": return rotatedHeroImages[3]
    default: return rotatedHeroImages[0]
    }
}

func formatUsd(_ amount: Int) -> String {
    let formatter = NumberFormatter()
    formatter.numberStyle = .currency
    formatter.currencyCode = "USD"
    formatter.maximumFractionDigits = 0
    return formatter.string(from: NSNumber(value: amount)) ?? "$\(amount)"
}

enum ArmyPalette {
    static let olive = Color(red: 0.22, green: 0.30, blue: 0.16)
    static let oliveLight = Color(red: 0.31, green: 0.41, blue: 0.22)
    static let gold = Color(red: 0.80, green: 0.63, blue: 0.18)
    static let basePay = Color(red: 0.20, green: 0.45, blue: 0.72)
    static let housing = Color(red: 0.22, green: 0.56, blue: 0.38)
    static let food = Color(red: 0.83, green: 0.55, blue: 0.16)
    static let healthcare = Color(red: 0.72, green: 0.27, blue: 0.32)
    static let retirementEdu = Color(red: 0.48, green: 0.34, blue: 0.68)
}

struct HeroBannerView: View {
    let eyebrow: String
    let trailingBadge: String
    let title: String
    let subtitle: String
    let systemImage: String

    var body: some View {
        let imageName = resolveHeroImageName(for: systemImage)

        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text(eyebrow.uppercased())
                    .font(.caption2.bold())
                    .foregroundStyle(ArmyPalette.gold)
                    .padding(.horizontal, 10)
                    .padding(.vertical, 5)
                    .background(Color(red: 0.10, green: 0.15, blue: 0.11).opacity(0.82))
                    .clipShape(Capsule())
                Spacer()
                Text(trailingBadge)
                    .font(.caption2.bold())
                    .padding(.horizontal, 10)
                    .padding(.vertical, 5)
                    .background(ArmyPalette.gold)
                    .foregroundStyle(Color(red: 0.11, green: 0.09, blue: 0.02))
                    .clipShape(Capsule())
            }
            Spacer(minLength: 16)
            Text(title)
                .font(.title2.bold())
                .foregroundStyle(.white)
            Text(subtitle)
                .font(.subheadline)
                .foregroundStyle(.white.opacity(0.92))
        }
        .padding(18)
        .frame(maxWidth: .infinity, minHeight: 204, alignment: .leading)
        .background {
            ZStack {
                LinearGradient(
                    colors: [ArmyPalette.olive, ArmyPalette.oliveLight],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                Image(imageName)
                    .resizable()
                    .scaledToFill()
                LinearGradient(
                    colors: [
                        Color.black.opacity(0.22),
                        Color.black.opacity(0.45),
                        Color(red: 0.06, green: 0.09, blue: 0.07).opacity(0.88)
                    ],
                    startPoint: .top,
                    endPoint: .bottom
                )
            }
        }
        .clipped()
        .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
    }
}

struct SectionHeaderView: View {
    let eyebrow: String
    let title: String
    var trailingText: String? = nil

    var body: some View {
        HStack(alignment: .bottom) {
            VStack(alignment: .leading, spacing: 2) {
                Text(eyebrow.uppercased())
                    .font(.caption2.bold())
                    .foregroundStyle(.secondary)
                Text(title)
                    .font(.title3.bold())
            }
            Spacer()
            if let trailingText {
                Text(trailingText)
                    .font(.caption.bold())
                    .foregroundStyle(.secondary)
            }
        }
    }
}

struct IndependentGuideNoticeView: View {
    var body: some View {
        HStack(alignment: .top, spacing: 10) {
            Image(systemName: "info.circle")
                .foregroundStyle(.secondary)
            Text("Independent educational guide. Pay, BAH, and benefit figures are illustrative estimates and not official Department of Defense or U.S. Army guidance.")
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .padding(12)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color(.secondarySystemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
    }
}

struct BenefitsView: View {
    @ObservedObject var viewModel: ServiceGuideViewModel
    let onLaunchDaySimulator: () -> Void
    let onOpenCredits: () -> Void
    let onOpenAbout: () -> Void

    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVStack(spacing: 16) {
                    HeroBannerView(
                        eyebrow: "U.S. Army Field Guide",
                        trailingBadge: "10 CORE BENEFITS",
                        title: "Total Benefits & Pay",
                        subtitle: "Explore base pay, tax-free housing, $0 healthcare, GI Bill college funding, and retirement.",
                        systemImage: "shield.fill"
                    )

                    Button(action: onLaunchDaySimulator) {
                        HStack(spacing: 12) {
                            VStack(alignment: .leading, spacing: 3) {
                                Text("INTERACTIVE SIMULATION")
                                    .font(.caption2.bold())
                                    .foregroundStyle(ArmyPalette.gold)
                                Text("Experience a Typical Day on Base")
                                    .font(.headline)
                                    .foregroundStyle(.white)
                                Text("Walk 06:00 PT, DFAC chow hall & unit tasks with Purpose & Benefit pop-ups.")
                                    .font(.caption)
                                    .foregroundStyle(.white.opacity(0.88))
                                    .multilineTextAlignment(.leading)
                            }
                            Spacer()
                            Image(systemName: "play.circle.fill")
                                .font(.system(size: 36))
                                .foregroundStyle(ArmyPalette.gold)
                        }
                        .padding(16)
                        .background(ArmyPalette.olive)
                        .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
                    }
                    .buttonStyle(.plain)

                    CompensationEstimatorCard(viewModel: viewModel)

                    SectionHeaderView(
                        eyebrow: "Benefit Explorer",
                        title: "Complete Benefits Directory",
                        trailingText: "\(viewModel.filteredBenefits.count) items"
                    )

                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 8) {
                            ForEach(BenefitCategory.allCases) { category in
                                let isSelected = viewModel.selectedCategory == category
                                let label = (category == .saved && !viewModel.savedBenefitIds.isEmpty)
                                    ? "\(category.label) (\(viewModel.savedBenefitIds.count))"
                                    : category.label
                                Button {
                                    viewModel.selectBenefitCategory(category)
                                } label: {
                                    Text(label)
                                        .font(.subheadline.weight(.medium))
                                        .padding(.horizontal, 12)
                                        .padding(.vertical, 7)
                                        .background(isSelected ? ArmyPalette.olive : Color(.secondarySystemBackground))
                                        .foregroundStyle(isSelected ? .white : .primary)
                                        .clipShape(Capsule())
                                }
                                .buttonStyle(.plain)
                            }
                        }
                    }

                    if viewModel.filteredBenefits.isEmpty {
                        VStack(spacing: 10) {
                            Image(systemName: "bookmark")
                                .font(.largeTitle)
                                .foregroundStyle(.secondary)
                            Text("No Saved Benefits Yet")
                                .font(.headline)
                            Text("Tap the bookmark icon on any Army benefit to build your personal comparison checklist.")
                                .font(.caption)
                                .foregroundStyle(.secondary)
                                .multilineTextAlignment(.center)
                            Button("Browse All Benefits") {
                                viewModel.selectBenefitCategory(.all)
                            }
                            .buttonStyle(.borderedProminent)
                            .tint(ArmyPalette.olive)
                        }
                        .padding(24)
                        .frame(maxWidth: .infinity)
                        .background(Color(.secondarySystemBackground))
                        .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
                    } else {
                        ForEach(viewModel.filteredBenefits) { benefit in
                            BenefitRowCard(
                                benefit: benefit,
                                isSaved: viewModel.savedBenefitIds.contains(benefit.id),
                                onToggleBookmark: { viewModel.toggleBookmark(benefit.id) },
                                onTap: { viewModel.openBenefitDetail(benefit) }
                            )
                        }
                    }

                    IndependentGuideNoticeView()
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 14)
            }
            .navigationTitle("Service Guide")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItemGroup(placement: .topBarTrailing) {
                    Button("Credits", action: onOpenCredits)
                    Button(action: onOpenAbout) {
                        Image(systemName: "info.circle")
                    }
                }
            }
            .sheet(item: $viewModel.activeBenefitDetail) { benefit in
                BenefitDetailSheet(
                    benefit: benefit,
                    isSaved: viewModel.savedBenefitIds.contains(benefit.id),
                    onToggleBookmark: { viewModel.toggleBookmark(benefit.id) },
                    onClose: { viewModel.closeBenefitDetail() }
                )
            }
        }
    }
}

private struct CompensationEstimatorCard: View {
    @ObservedObject var viewModel: ServiceGuideViewModel

    var body: some View {
        let breakdown = viewModel.compensationBreakdown
        let grade = viewModel.selectedPayGrade
        let canChooseBarracks = !viewModel.hasDependents && !grade.isOfficer && ["E-1", "E-2", "E-3", "E-4"].contains(grade.code)

        VStack(alignment: .leading, spacing: 14) {
            HStack(alignment: .top) {
                VStack(alignment: .leading, spacing: 3) {
                    Text("TOTAL COMPENSATION ESTIMATOR")
                        .font(.caption2.bold())
                        .foregroundStyle(.secondary)
                    Text("\(grade.code) · \(grade.title)")
                        .font(.title3.bold())
                    Text("Typical experience: \(grade.typicalYears)")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
                Spacer()
                VStack(alignment: .trailing, spacing: 2) {
                    Text("CIVILIAN EQUIV.")
                        .font(.caption2.bold())
                    Text("\(formatUsd(breakdown.estimatedAnnualCivilianEquivalent))/yr")
                        .font(.headline.bold())
                }
                .padding(.horizontal, 10)
                .padding(.vertical, 7)
                .background(ArmyPalette.gold.opacity(0.22))
                .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
            }

            Text("Select Rank / Pay Grade")
                .font(.caption.bold())
                .foregroundStyle(.secondary)

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 8) {
                    ForEach(BenefitsAndLifeData.payGrades) { option in
                        let selected = option.code == grade.code
                        Button {
                            viewModel.selectPayGrade(option)
                        } label: {
                            Text(option.code)
                                .font(.caption.bold())
                                .padding(.horizontal, 12)
                                .padding(.vertical, 7)
                                .background(selected ? ArmyPalette.olive : Color(.tertiarySystemBackground))
                                .foregroundStyle(selected ? .white : .primary)
                                .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))
                        }
                        .buttonStyle(.plain)
                    }
                }
            }

            Toggle(isOn: Binding(
                get: { viewModel.hasDependents },
                set: { viewModel.setHasDependents($0) }
            )) {
                VStack(alignment: .leading, spacing: 2) {
                    Text("Family / Dependents").font(.subheadline.weight(.semibold))
                    Text("Includes higher BAH & family TRICARE value")
                        .font(.caption).foregroundStyle(.secondary)
                }
            }

            if canChooseBarracks {
                Toggle(isOn: Binding(
                    get: { viewModel.livesOnBaseBarracks },
                    set: { viewModel.setLivesOnBaseBarracks($0) }
                )) {
                    VStack(alignment: .leading, spacing: 2) {
                        Text("On-Base Barracks ($0 Rent)").font(.subheadline.weight(.semibold))
                        Text("Standard for single E-1 to E-4 Soldiers")
                            .font(.caption).foregroundStyle(.secondary)
                    }
                }
            }

            Divider()

            let segments: [(String, Int, Color)] = [
                ("Taxable Base Pay", breakdown.monthlyBasePay, ArmyPalette.basePay),
                (breakdown.isBarracksHousing ? "On-Base Barracks Value (Zero Rent)" : "Tax-Free Housing (BAH Estimate)", breakdown.monthlyHousingValue, ArmyPalette.housing),
                (breakdown.isBarracksHousing ? "DFAC Meals / BAS Value" : "Tax-Free Food Allowance (BAS)", breakdown.monthlyFoodValue, ArmyPalette.food),
                ("TRICARE Medical & Dental Value", breakdown.monthlyHealthcareValue, ArmyPalette.healthcare),
                ("5% TSP Match + Tuition Assistance", breakdown.monthlyRetirementEducationValue, ArmyPalette.retirementEdu)
            ]
            let total = max(segments.reduce(0) { $0 + $1.1 }, 1)

            HStack {
                Text("Monthly Total Package")
                    .font(.subheadline.bold())
                Spacer()
                Text("\(formatUsd(breakdown.totalMonthlyPackage))/mo")
                    .font(.subheadline.bold())
            }

            GeometryReader { geo in
                HStack(spacing: 2) {
                    ForEach(segments.indices, id: \.self) { idx in
                        let seg = segments[idx]
                        Rectangle()
                            .fill(seg.2)
                            .frame(width: max(4, geo.size.width * CGFloat(seg.1) / CGFloat(total)))
                    }
                }
                .clipShape(Capsule())
            }
            .frame(height: 12)

            VStack(spacing: 6) {
                ForEach(segments.indices, id: \.self) { idx in
                    let seg = segments[idx]
                    HStack {
                        Circle().fill(seg.2).frame(width: 9, height: 9)
                        Text(seg.0).font(.caption).foregroundStyle(.secondary)
                        Spacer()
                        Text(formatUsd(seg.1)).font(.caption.bold())
                    }
                }
            }

            Text("Illustrative educational estimate combining monthly pay, average CONUS BAH, and imputed value of $0-deductible healthcare & education perks.")
                .font(.caption2)
                .foregroundStyle(.secondary)
        }
        .padding(16)
        .background(Color(.secondarySystemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
    }
}

private struct BenefitRowCard: View {
    let benefit: ArmyBenefit
    let isSaved: Bool
    let onToggleBookmark: () -> Void
    let onTap: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack(alignment: .top, spacing: 12) {
                Image(systemName: benefit.iconType.systemImage)
                    .font(.title3)
                    .foregroundStyle(.white)
                    .frame(width: 42, height: 42)
                    .background(ArmyPalette.olive)
                    .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))

                VStack(alignment: .leading, spacing: 2) {
                    Text(benefit.shortBadge)
                        .font(.caption2.bold())
                        .foregroundStyle(.secondary)
                    Text(benefit.title)
                        .font(.headline)
                }
                Spacer()
                Button(action: onToggleBookmark) {
                    Image(systemName: isSaved ? "bookmark.fill" : "bookmark")
                        .foregroundStyle(isSaved ? ArmyPalette.gold : .secondary)
                }
                .buttonStyle(.plain)
            }

            Text(benefit.summary)
                .font(.subheadline)
                .foregroundStyle(.secondary)

            HStack {
                Text(benefit.headlineMetric)
                    .font(.caption.bold())
                    .padding(.horizontal, 10)
                    .padding(.vertical, 5)
                    .background(ArmyPalette.gold.opacity(0.2))
                    .clipShape(Capsule())
                Spacer()
                Label("Details", systemImage: "chevron.right")
                    .font(.caption.bold())
                    .foregroundStyle(ArmyPalette.oliveLight)
            }
        }
        .padding(15)
        .background(Color(.secondarySystemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
        .onTapGesture(perform: onTap)
    }
}

private struct BenefitDetailSheet: View {
    let benefit: ArmyBenefit
    let isSaved: Bool
    let onToggleBookmark: () -> Void
    let onClose: () -> Void

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 14) {
                    HStack(spacing: 12) {
                        Image(systemName: benefit.iconType.systemImage)
                            .font(.title2)
                            .foregroundStyle(.white)
                            .frame(width: 48, height: 48)
                            .background(ArmyPalette.olive)
                            .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                        VStack(alignment: .leading, spacing: 2) {
                            Text(benefit.shortBadge).font(.caption2.bold()).foregroundStyle(.secondary)
                            Text(benefit.title).font(.title3.bold())
                        }
                        Spacer()
                        Button(action: onToggleBookmark) {
                            Image(systemName: isSaved ? "bookmark.fill" : "bookmark")
                                .font(.title3)
                                .foregroundStyle(isSaved ? ArmyPalette.gold : .secondary)
                        }
                    }

                    VStack(alignment: .leading, spacing: 4) {
                        Text("REAL-WORLD IMPACT · \(benefit.headlineMetric.uppercased())")
                            .font(.caption2.bold())
                        Text(benefit.realWorldValue)
                            .font(.subheadline)
                    }
                    .padding(14)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(ArmyPalette.gold.opacity(0.18))
                    .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))

                    VStack(alignment: .leading, spacing: 4) {
                        Text("Who Qualifies").font(.subheadline.bold())
                        Text(benefit.eligibility).font(.subheadline).foregroundStyle(.secondary)
                    }

                    VStack(alignment: .leading, spacing: 8) {
                        Text("Key Details").font(.subheadline.bold())
                        ForEach(benefit.keyHighlights, id: \.self) { item in
                            HStack(alignment: .top, spacing: 8) {
                                Image(systemName: "checkmark.circle.fill")
                                    .foregroundStyle(ArmyPalette.oliveLight)
                                Text(item).font(.subheadline)
                            }
                        }
                    }

                    HStack(alignment: .top, spacing: 10) {
                        Image(systemName: "lightbulb.fill")
                            .foregroundStyle(ArmyPalette.gold)
                        VStack(alignment: .leading, spacing: 3) {
                            Text("INSIDER PRO TIP").font(.caption2.bold())
                            Text(benefit.proTip).font(.subheadline)
                        }
                    }
                    .padding(14)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(Color(.secondarySystemBackground))
                    .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                }
                .padding(18)
            }
            .navigationTitle("Benefit Details")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Close", action: onClose)
                }
            }
        }
    }
}
