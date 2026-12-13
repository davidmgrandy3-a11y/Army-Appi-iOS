import SwiftUI

private struct RankComparisonRow: Identifiable {
    let grade: PayGradeOption
    let basePayYr: Int
    let housingYr: Int
    let foodYr: Int
    let healthYr: Int
    let retEduYr: Int
    let taxGrossUpYr: Int
    let isBarracks: Bool

    var id: String { grade.code }
    var armyPackageYr: Int { basePayYr + housingYr + foodYr + healthYr + retEduYr }
    var civilianNeededYr: Int { armyPackageYr + taxGrossUpYr }
    var savingsAndCoveredMo: Int { (housingYr + foodYr + healthYr + retEduYr + taxGrossUpYr) / 12 }
}

private func buildComparisonRow(
    grade: PayGradeOption,
    hasDependents: Bool,
    livesOnBaseBarracks: Bool
) -> RankComparisonRow {
    let useBarracks = livesOnBaseBarracks && !hasDependents &&
        ["E-1", "E-2", "E-3", "E-4"].contains(grade.code)
    let housingMo: Int
    if hasDependents {
        housingMo = grade.monthlyBahDependents
    } else if useBarracks {
        housingMo = Int(Double(grade.monthlyBahSingle) * 0.85)
    } else {
        housingMo = grade.monthlyBahSingle
    }
    let foodMo = grade.monthlyBas
    let healthMo = hasDependents ? 1450 : 650
    let retEduMo = Int(Double(grade.monthlyBasePay) * 0.05) + 375
    let taxBoostMo = Int(Double(housingMo + foodMo) * 0.22)

    return RankComparisonRow(
        grade: grade,
        basePayYr: grade.monthlyBasePay * 12,
        housingYr: housingMo * 12,
        foodYr: foodMo * 12,
        healthYr: healthMo * 12,
        retEduYr: retEduMo * 12,
        taxGrossUpYr: taxBoostMo * 12,
        isBarracks: useBarracks
    )
}

struct CivilianComparisonView: View {
    @ObservedObject var viewModel: ServiceGuideViewModel
    let onClose: () -> Void

    var body: some View {
        let enlistedGrades = BenefitsAndLifeData.payGrades.filter { !$0.isOfficer }
        let selectedEnlisted = enlistedGrades.first { $0.code == viewModel.selectedPayGrade.code }
            ?? enlistedGrades.first { $0.code == "E-4" }
            ?? enlistedGrades[0]

        let rows = enlistedGrades.map { grade in
            buildComparisonRow(
                grade: grade,
                hasDependents: viewModel.hasDependents,
                livesOnBaseBarracks: viewModel.livesOnBaseBarracks
            )
        }
        let activeRow = rows.first { $0.grade.code == selectedEnlisted.code } ?? rows[0]
        let canChooseBarracks = !viewModel.hasDependents &&
            ["E-1", "E-2", "E-3", "E-4"].contains(selectedEnlisted.code)

        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 14) {
                    VStack(alignment: .leading, spacing: 12) {
                        Text("See what a civilian job has to pay before taxes to match an enlisted Soldier's housing, meals, medical care, and retirement.")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)

                        Toggle(isOn: Binding(
                            get: { viewModel.hasDependents },
                            set: { viewModel.setHasDependents($0) }
                        )) {
                            VStack(alignment: .leading, spacing: 2) {
                                Text("Family / Dependents").font(.subheadline.weight(.semibold))
                                Text("Applies dependent BAH & family TRICARE")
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
                                    Text("Applies to single E-1 through E-4")
                                        .font(.caption).foregroundStyle(.secondary)
                                }
                            }
                        }
                    }
                    .padding(16)
                    .background(Color(.secondarySystemBackground))
                    .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))

                    VStack(alignment: .leading, spacing: 6) {
                        Text("SELECT RANK TO COMPARE")
                            .font(.caption2.bold())
                            .foregroundStyle(.secondary)

                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack(spacing: 8) {
                                ForEach(enlistedGrades) { option in
                                    let selected = option.code == activeRow.grade.code
                                    Button {
                                        viewModel.selectPayGrade(option)
                                    } label: {
                                        Text(option.code)
                                            .font(.caption.bold())
                                            .padding(.horizontal, 12)
                                            .padding(.vertical, 7)
                                            .background(selected ? ArmyPalette.olive : Color(.secondarySystemBackground))
                                            .foregroundStyle(selected ? .white : .primary)
                                            .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))
                                    }
                                    .buttonStyle(.plain)
                                }
                            }
                        }
                    }

                    SideBySideDetailCard(row: activeRow)

                    Text("ALL RANKS SIDE-BY-SIDE (E-1 TO E-8)")
                        .font(.caption2.bold())
                        .foregroundStyle(.secondary)
                        .padding(.top, 4)

                    ForEach(rows) { row in
                        let isSelected = row.grade.code == activeRow.grade.code
                        Button {
                            viewModel.selectPayGrade(row.grade)
                        } label: {
                            HStack(alignment: .center) {
                                VStack(alignment: .leading, spacing: 2) {
                                    Text("\(row.grade.code) · \(row.grade.title)")
                                        .font(.subheadline.bold())
                                        .foregroundStyle(.primary)
                                    Text("Base: \(formatUsd(row.grade.monthlyBasePay))/mo")
                                        .font(.caption)
                                        .foregroundStyle(.secondary)
                                }
                                Spacer()
                                VStack(alignment: .trailing, spacing: 2) {
                                    Text("Army Value").font(.caption2).foregroundStyle(.secondary)
                                    Text("\(formatUsd(row.armyPackageYr))/yr")
                                        .font(.caption.weight(.semibold))
                                        .foregroundStyle(.primary)
                                }
                                .padding(.trailing, 8)
                                VStack(alignment: .trailing, spacing: 2) {
                                    Text("Civilian Needed").font(.caption2.bold()).foregroundStyle(ArmyPalette.oliveLight)
                                    Text("\(formatUsd(row.civilianNeededYr))/yr")
                                        .font(.subheadline.bold())
                                        .foregroundStyle(ArmyPalette.oliveLight)
                                }
                            }
                            .padding(14)
                            .background(isSelected ? ArmyPalette.olive.opacity(0.14) : Color(.secondarySystemBackground))
                            .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                            .overlay(
                                RoundedRectangle(cornerRadius: 12, style: .continuous)
                                    .stroke(isSelected ? ArmyPalette.oliveLight : Color.clear, lineWidth: 1.5)
                            )
                        }
                        .buttonStyle(.plain)
                    }

                    IndependentGuideNoticeView()
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 14)
            }
            .navigationTitle("Enlisted vs. Civilian")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Done", action: onClose)
                }
            }
        }
    }
}

private struct SideBySideDetailCard: View {
    let row: RankComparisonRow

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            VStack(alignment: .leading, spacing: 2) {
                Text("\(row.grade.code) · \(row.grade.title)")
                    .font(.headline)
                Text("Typical time in service: \(row.grade.typicalYears)")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }

            HStack {
                Text("CATEGORY")
                    .font(.caption2.bold())
                    .foregroundStyle(.secondary)
                    .frame(maxWidth: .infinity, alignment: .leading)
                Text("ARMY (\(row.grade.code))")
                    .font(.caption2.bold())
                    .foregroundStyle(ArmyPalette.oliveLight)
                    .frame(maxWidth: .infinity, alignment: .trailing)
                Text("CIVILIAN JOB")
                    .font(.caption2.bold())
                    .foregroundStyle(.secondary)
                    .frame(maxWidth: .infinity, alignment: .trailing)
            }

            Divider()

            CompareRowLine(label: "Base Pay / Salary", army: "\(formatUsd(row.basePayYr))/yr", civilian: "Covers bills below")
            CompareRowLine(label: row.isBarracks ? "Housing (Barracks)" : "Housing (Tax-Free BAH)", army: "+\(formatUsd(row.housingYr))", civilian: "Paid post-tax")
            CompareRowLine(label: row.isBarracks ? "Meals (DFAC / BAS)" : "Food (Tax-Free BAS)", army: "+\(formatUsd(row.foodYr))", civilian: "Paid post-tax")
            CompareRowLine(label: "Medical & Dental", army: "+\(formatUsd(row.healthYr)) ($0)", civilian: "Premiums + copays")
            CompareRowLine(label: "5% TSP + Tuition Asst.", army: "+\(formatUsd(row.retEduYr))", civilian: "Out-of-pocket")
            CompareRowLine(label: "Tax Savings", army: "$0 extra tax", civilian: "+\(formatUsd(row.taxGrossUpYr)) tax")

            HStack(spacing: 10) {
                VStack(alignment: .leading, spacing: 2) {
                    Text("TOTAL ARMY PACKAGE").font(.caption2.bold())
                    Text("\(formatUsd(row.armyPackageYr))/yr").font(.headline.bold())
                }
                .padding(12)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(ArmyPalette.gold.opacity(0.22))
                .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))

                VStack(alignment: .leading, spacing: 2) {
                    Text("CIVILIAN NEEDED").font(.caption2.bold())
                    Text("\(formatUsd(row.civilianNeededYr))/yr").font(.headline.bold())
                }
                .padding(12)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(ArmyPalette.olive.opacity(0.18))
                .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
            }

            Text("Covered housing, food, medical, and tax-free allowances save roughly \(formatUsd(row.savingsAndCoveredMo))/mo (\(formatUsd(row.savingsAndCoveredMo * 12))/yr) compared to paying those bills on a civilian paycheck.")
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .padding(16)
        .background(Color(.secondarySystemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
    }
}

private struct CompareRowLine: View {
    let label: String
    let army: String
    let civilian: String

    var body: some View {
        VStack(spacing: 6) {
            HStack {
                Text(label)
                    .font(.caption.weight(.medium))
                    .frame(maxWidth: .infinity, alignment: .leading)
                Text(army)
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(ArmyPalette.oliveLight)
                    .frame(maxWidth: .infinity, alignment: .trailing)
                Text(civilian)
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .frame(maxWidth: .infinity, alignment: .trailing)
            }
            Divider()
        }
    }
}
