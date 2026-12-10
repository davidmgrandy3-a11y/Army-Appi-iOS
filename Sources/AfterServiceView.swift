import SwiftUI

struct AfterServiceView: View {
    @ObservedObject var viewModel: ServiceGuideViewModel
    let onOpenCredits: () -> Void
    let onOpenAbout: () -> Void

    var body: some View {
        let selectedCareer = BenefitsAndLifeData.careerTranslations.first {
            $0.mosCode == viewModel.selectedCareerMosCode
        } ?? BenefitsAndLifeData.careerTranslations[0]

        NavigationStack {
            ScrollView {
                VStack(spacing: 16) {
                    HeroBannerView(
                        eyebrow: "Transition & Veteran Life",
                        trailingBadge: "LIFELONG BENEFITS",
                        title: "What to Expect After",
                        subtitle: "How SkillBridge, GI Bill degrees, VA Home Loans, and career translation launch your civilian chapter.",
                        systemImage: "graduationcap.fill"
                    )

                    SectionHeaderView(
                        eyebrow: "18-Month Countdown",
                        title: "Transition Roadmap",
                        trailingText: "Tap steps"
                    )

                    ForEach(BenefitsAndLifeData.transitionMilestones) { milestone in
                        TransitionMilestoneCardView(
                            milestone: milestone,
                            isExpanded: viewModel.expandedMilestoneId == milestone.id,
                            onTap: {
                                withAnimation(.easeInOut(duration: 0.2)) {
                                    viewModel.toggleMilestone(milestone.id)
                                }
                            }
                        )
                    }

                    SectionHeaderView(
                        eyebrow: "Earned for Life",
                        title: "Post-Service Veteran Benefits",
                        trailingText: "\(BenefitsAndLifeData.veteranBenefits.count) pillars"
                    )

                    ForEach(BenefitsAndLifeData.veteranBenefits) { vetBenefit in
                        VeteranBenefitCardView(
                            benefit: vetBenefit,
                            onTap: { viewModel.openVeteranBenefit(vetBenefit) }
                        )
                    }

                    SectionHeaderView(
                        eyebrow: "MOS to Civilian Career",
                        title: "Army-to-Civilian Decoder",
                        trailingText: "6 sample tracks"
                    )

                    CareerDecoderCardView(
                        allCareers: BenefitsAndLifeData.careerTranslations,
                        selectedCareer: selectedCareer,
                        onSelectMos: { viewModel.selectCareerMos($0) }
                    )

                    HonestTransitionCardView()

                    IndependentGuideNoticeView()
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 14)
            }
            .navigationTitle("After Service")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItemGroup(placement: .topBarTrailing) {
                    Button("Credits", action: onOpenCredits)
                    Button(action: onOpenAbout) {
                        Image(systemName: "info.circle")
                    }
                }
            }
            .sheet(item: $viewModel.activeVeteranBenefit) { benefit in
                VeteranBenefitSheetView(
                    benefit: benefit,
                    onClose: { viewModel.closeVeteranBenefit() }
                )
            }
        }
    }
}

private struct TransitionMilestoneCardView: View {
    let milestone: TransitionMilestone
    let isExpanded: Bool
    let onTap: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack(alignment: .center) {
                VStack(alignment: .leading, spacing: 5) {
                    Text(milestone.timelineLabel)
                        .font(.caption2.bold())
                        .padding(.horizontal, 9)
                        .padding(.vertical, 4)
                        .background(ArmyPalette.gold.opacity(0.22))
                        .clipShape(Capsule())
                    Text(milestone.title)
                        .font(.headline)
                }
                Spacer()
                Image(systemName: isExpanded ? "chevron.up" : "chevron.down")
                    .font(.subheadline.bold())
                    .foregroundStyle(ArmyPalette.oliveLight)
            }

            Text(milestone.summary)
                .font(.subheadline)
                .foregroundStyle(.secondary)

            if isExpanded {
                Divider().padding(.vertical, 4)

                VStack(alignment: .leading, spacing: 4) {
                    Text("Why It Matters")
                        .font(.subheadline.bold())
                        .foregroundStyle(ArmyPalette.oliveLight)
                    Text(milestone.whyItMatters)
                        .font(.subheadline)
                }

                VStack(alignment: .leading, spacing: 6) {
                    Text("Action Checklist")
                        .font(.subheadline.bold())
                        .foregroundStyle(ArmyPalette.oliveLight)
                    ForEach(milestone.actionItems, id: \.self) { step in
                        HStack(alignment: .top, spacing: 8) {
                            Image(systemName: "checkmark.circle.fill")
                                .foregroundStyle(ArmyPalette.oliveLight)
                            Text(step).font(.subheadline)
                        }
                    }
                }
                .padding(.top, 4)
            }
        }
        .padding(15)
        .background(Color(.secondarySystemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 14, style: .continuous)
                .stroke(isExpanded ? ArmyPalette.oliveLight : Color.clear, lineWidth: 1.5)
        )
        .onTapGesture(perform: onTap)
    }
}

private struct VeteranBenefitCardView: View {
    let benefit: VeteranBenefit
    let onTap: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack(spacing: 12) {
                Image(systemName: benefit.iconType.systemImage)
                    .font(.title3)
                    .foregroundStyle(.white)
                    .frame(width: 42, height: 42)
                    .background(ArmyPalette.olive)
                    .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))

                VStack(alignment: .leading, spacing: 2) {
                    Text(benefit.headlineValue.uppercased())
                        .font(.caption2.bold())
                        .foregroundStyle(.secondary)
                    Text(benefit.title)
                        .font(.headline)
                }
                Spacer()
                Image(systemName: "chevron.right")
                    .foregroundStyle(ArmyPalette.oliveLight)
            }

            Text(benefit.shortSummary)
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
        .padding(15)
        .background(Color(.secondarySystemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
        .onTapGesture(perform: onTap)
    }
}

private struct CareerDecoderCardView: View {
    let allCareers: [CareerTranslation]
    let selectedCareer: CareerTranslation
    let onSelectMos: (String) -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            Text("SELECT AN ARMY SPECIALTY (MOS)")
                .font(.caption2.bold())
                .foregroundStyle(.secondary)

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 8) {
                    ForEach(allCareers) { item in
                        let selected = item.mosCode == selectedCareer.mosCode
                        Button {
                            onSelectMos(item.mosCode)
                        } label: {
                            Text(item.mosCode)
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

            VStack(alignment: .leading, spacing: 6) {
                Text("\(selectedCareer.mosCode) · \(selectedCareer.armyTitle)")
                    .font(.title3.bold())
                Text(selectedCareer.salaryContext)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }

            VStack(alignment: .leading, spacing: 6) {
                Text("Common Civilian Roles")
                    .font(.subheadline.bold())
                    .foregroundStyle(ArmyPalette.oliveLight)
                ForEach(selectedCareer.civilianRoles, id: \.self) { role in
                    Text(role)
                        .font(.caption.weight(.semibold))
                        .padding(.horizontal, 11)
                        .padding(.vertical, 6)
                        .background(ArmyPalette.olive.opacity(0.14))
                        .clipShape(Capsule())
                }
            }

            VStack(alignment: .leading, spacing: 6) {
                Text("Key Credentials & Licenses")
                    .font(.subheadline.bold())
                    .foregroundStyle(ArmyPalette.oliveLight)
                ForEach(selectedCareer.credentialsEarned, id: \.self) { cred in
                    HStack(spacing: 8) {
                        Image(systemName: "checkmark.seal.fill")
                            .foregroundStyle(ArmyPalette.gold)
                        Text(cred).font(.subheadline)
                    }
                }
            }

            HStack(alignment: .top, spacing: 10) {
                Image(systemName: "lightbulb.fill")
                    .foregroundStyle(ArmyPalette.gold)
                VStack(alignment: .leading, spacing: 3) {
                    Text("RESUME TRANSLATION TIP").font(.caption2.bold())
                    Text(selectedCareer.translationTip).font(.caption)
                }
            }
            .padding(12)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(Color(.systemBackground))
            .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
        }
        .padding(16)
        .background(Color(.secondarySystemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
    }
}

private struct HonestTransitionCardView: View {
    private let tips = [
        "Culture shock goes both ways: civilian workplaces move with more ambiguity and less direct feedback—patience and curiosity go a long way.",
        "Don't isolate: build new camaraderie quickly through Student Veterans of America (SVA), Team RWB, Team Rubicon, or local alumni chapters.",
        "Financial cushion: VA housing stipends pay in arrears (at the end of each month of classes), so keep 3 months of expenses saved before ETS."
    ]

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Label("HONEST TRANSITION REALITIES", systemImage: "heart.fill")
                .font(.caption2.bold())
                .foregroundStyle(ArmyPalette.gold)
            Text("What Veterans Wish They Knew Sooner")
                .font(.title3.bold())
            ForEach(tips, id: \.self) { tip in
                HStack(alignment: .top, spacing: 8) {
                    Image(systemName: "checkmark.circle.fill")
                        .foregroundStyle(ArmyPalette.gold)
                    Text(tip).font(.subheadline)
                }
            }
        }
        .padding(16)
        .background(ArmyPalette.gold.opacity(0.14))
        .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
    }
}

private struct VeteranBenefitSheetView: View {
    let benefit: VeteranBenefit
    let onClose: () -> Void

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 14) {
                    Text(benefit.headlineValue.uppercased())
                        .font(.caption.bold())
                        .foregroundStyle(.secondary)
                    Text(benefit.title)
                        .font(.title2.bold())
                    Text(benefit.shortSummary)
                        .font(.body)

                    VStack(alignment: .leading, spacing: 4) {
                        Text("Eligibility").font(.subheadline.bold())
                        Text(benefit.eligibility).font(.subheadline).foregroundStyle(.secondary)
                    }

                    VStack(alignment: .leading, spacing: 8) {
                        Text("How It Works").font(.subheadline.bold())
                        ForEach(benefit.details, id: \.self) { line in
                            HStack(alignment: .top, spacing: 8) {
                                Image(systemName: "checkmark.circle.fill")
                                    .foregroundStyle(ArmyPalette.oliveLight)
                                Text(line).font(.subheadline)
                            }
                        }
                    }

                    HStack(alignment: .top, spacing: 10) {
                        Image(systemName: "lightbulb.fill")
                            .foregroundStyle(ArmyPalette.gold)
                        VStack(alignment: .leading, spacing: 3) {
                            Text("VETERAN PRO TIP").font(.caption2.bold())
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
            .navigationTitle("Veteran Benefit")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Close", action: onClose)
                }
            }
        }
    }
}
