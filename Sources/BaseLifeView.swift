import SwiftUI

struct BaseLifeView: View {
    @ObservedObject var viewModel: ServiceGuideViewModel
    let onOpenCredits: () -> Void
    let onOpenAbout: () -> Void

    var body: some View {
        let housingOptions = BenefitsAndLifeData.housingOptions
        let safeIndex = min(max(viewModel.selectedHousingIndex, 0), housingOptions.count - 1)
        let currentHousing = housingOptions[safeIndex]

        NavigationStack {
            ScrollView {
                VStack(spacing: 16) {
                    HeroBannerView(
                        eyebrow: "Installation Living",
                        trailingBadge: "SELF-CONTAINED CITY",
                        title: "Life on a Military Base",
                        subtitle: "From modern barracks and gated family neighborhoods to tax-free shopping, free gyms, and PCS moves.",
                        systemImage: "building.2.fill"
                    )

                    SectionHeaderView(
                        eyebrow: "Where You Live",
                        title: "Compare Housing Options",
                        trailingText: "3 pathways"
                    )

                    HousingComparisonView(
                        options: housingOptions,
                        selectedIndex: safeIndex,
                        selectedOption: currentHousing,
                        onSelectOption: { viewModel.selectHousingOption($0) }
                    )

                    SectionHeaderView(
                        eyebrow: "Around the Installation",
                        title: "Inside an Army Post",
                        trailingText: "Tap to explore"
                    )

                    ForEach(BenefitsAndLifeData.baseFacilities) { facility in
                        BaseFacilityCardView(
                            facility: facility,
                            onTap: { viewModel.openFacilityDetail(facility) }
                        )
                    }

                    IndependentGuideNoticeView()
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 14)
            }
            .navigationTitle("Base Life")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItemGroup(placement: .topBarTrailing) {
                    Button("Credits", action: onOpenCredits)
                    Button(action: onOpenAbout) {
                        Image(systemName: "info.circle")
                    }
                }
            }
            .sheet(item: $viewModel.activeFacilityDetail) { facility in
                BaseFacilitySheetView(
                    facility: facility,
                    onClose: { viewModel.closeFacilityDetail() }
                )
            }
        }
    }
}

private struct HousingComparisonView: View {
    let options: [HousingOption]
    let selectedIndex: Int
    let selectedOption: HousingOption
    let onSelectOption: (Int) -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 8) {
                    ForEach(Array(options.enumerated()), id: \.element.id) { idx, option in
                        let selected = idx == selectedIndex
                        Button {
                            onSelectOption(idx)
                        } label: {
                            Text(option.title)
                                .font(.subheadline.weight(.medium))
                                .padding(.horizontal, 12)
                                .padding(.vertical, 7)
                                .background(selected ? ArmyPalette.olive : Color(.secondarySystemBackground))
                                .foregroundStyle(selected ? .white : .primary)
                                .clipShape(Capsule())
                        }
                        .buttonStyle(.plain)
                    }
                }
            }

            VStack(alignment: .leading, spacing: 12) {
                HStack(alignment: .top) {
                    VStack(alignment: .leading, spacing: 3) {
                        Text(selectedOption.title)
                            .font(.title3.bold())
                        Text(selectedOption.whoLivesHere)
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                    Spacer()
                    Text(selectedOption.outOfPocketCost)
                        .font(.caption2.bold())
                        .padding(.horizontal, 9)
                        .padding(.vertical, 5)
                        .background(ArmyPalette.gold.opacity(0.22))
                        .clipShape(Capsule())
                }

                Text(selectedOption.livingSpace)
                    .font(.subheadline)
                    .padding(12)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(Color(.systemBackground))
                    .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))

                VStack(alignment: .leading, spacing: 6) {
                    Text("Key Advantages")
                        .font(.subheadline.bold())
                        .foregroundStyle(ArmyPalette.oliveLight)
                    ForEach(selectedOption.highlights, id: \.self) { item in
                        HStack(alignment: .top, spacing: 8) {
                            Image(systemName: "checkmark.circle.fill")
                                .foregroundStyle(ArmyPalette.oliveLight)
                            Text(item).font(.subheadline)
                        }
                    }
                }

                Divider()

                VStack(alignment: .leading, spacing: 6) {
                    Label("Real-World Tradeoffs", systemImage: "arrow.left.arrow.right")
                        .font(.subheadline.bold())
                        .foregroundStyle(ArmyPalette.gold)
                    ForEach(selectedOption.tradeoffs, id: \.self) { item in
                        HStack(alignment: .top, spacing: 8) {
                            Image(systemName: "info.circle")
                                .foregroundStyle(.secondary)
                            Text(item)
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                        }
                    }
                }
            }
            .padding(16)
            .background(Color(.secondarySystemBackground))
            .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
        }
    }
}

private struct BaseFacilityCardView: View {
    let facility: BaseFacility
    let onTap: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack(spacing: 12) {
                Image(systemName: facility.iconType.systemImage)
                    .font(.title3)
                    .foregroundStyle(.white)
                    .frame(width: 42, height: 42)
                    .background(ArmyPalette.olive)
                    .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))

                VStack(alignment: .leading, spacing: 2) {
                    Text(facility.tag)
                        .font(.caption2.bold())
                        .foregroundStyle(.secondary)
                    Text(facility.title)
                        .font(.headline)
                }
                Spacer()
            }

            Text(facility.shortSummary)
                .font(.subheadline)
                .foregroundStyle(.secondary)

            HStack {
                Text(facility.costSummary)
                    .font(.caption2.bold())
                    .padding(.horizontal, 10)
                    .padding(.vertical, 5)
                    .background(ArmyPalette.gold.opacity(0.2))
                    .clipShape(Capsule())
                Spacer()
                Label("Explore", systemImage: "chevron.right")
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

private struct BaseFacilitySheetView: View {
    let facility: BaseFacility
    let onClose: () -> Void

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 14) {
                    Text("\(facility.tag) · \(facility.costSummary)")
                        .font(.caption.bold())
                        .foregroundStyle(.secondary)
                    Text(facility.title)
                        .font(.title2.bold())
                    Text(facility.detailedOverview)
                        .font(.body)

                    VStack(alignment: .leading, spacing: 8) {
                        Text("What to Expect").font(.subheadline.bold())
                        ForEach(facility.whatToExpect, id: \.self) { item in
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
                            Text("BASE LIFE INSIDER TIP").font(.caption2.bold())
                            Text(facility.insiderTip).font(.subheadline)
                        }
                    }
                    .padding(14)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(Color(.secondarySystemBackground))
                    .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                }
                .padding(18)
            }
            .navigationTitle("Base Facility")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Close", action: onClose)
                }
            }
        }
    }
}
