import SwiftUI

private enum SimColors {
    static let fitness = Color(red: 0.22, green: 0.58, blue: 0.38)
    static let camaraderie = Color(red: 0.85, green: 0.52, blue: 0.16)
    static let career = Color(red: 0.20, green: 0.46, blue: 0.78)
    static let balance = Color(red: 0.52, green: 0.36, blue: 0.72)
}

struct DaySimulatorView: View {
    @ObservedObject var viewModel: ServiceGuideViewModel
    let onOpenCredits: () -> Void
    let onOpenAbout: () -> Void

    var body: some View {
        let sim = viewModel.daySim

        NavigationStack {
            ScrollView {
                VStack(spacing: 14) {
                    HeroBannerView(
                        eyebrow: "Interactive Narrative Module",
                        trailingBadge: sim.isDebriefVisible ? "DAY COMPLETE" : "\(sim.currentChapter.militaryTime) HRS",
                        title: "A Typical Day on Base",
                        subtitle: "Step through 06:00 PT, DFAC chow hall, and daily unit tasks—tap Purpose & Benefit pop-ups at every stop.",
                        systemImage: "safari.fill"
                    )

                    MosTrackSelectorView(
                        selectedTrack: sim.selectedTrack,
                        onSelectTrack: { viewModel.selectMosTrack($0) }
                    )

                    TacticalClockTimelineView(
                        chapters: sim.chapters,
                        currentIndex: sim.currentChapterIndex,
                        completedChapterIds: Set(sim.selectedChoicesByChapter.keys),
                        isDebriefVisible: sim.isDebriefVisible,
                        onJumpToChapter: { viewModel.jumpToChapter($0) }
                    )

                    SoldierReadinessHudView(simState: sim)

                    if sim.isDebriefVisible {
                        EndOfDayDebriefView(
                            simState: sim,
                            onRestart: { viewModel.restartDaySimulator() },
                            onReviewChapter: { viewModel.jumpToChapter($0) }
                        )
                    } else {
                        ActiveChapterView(
                            chapter: sim.currentChapter,
                            selectedTrack: sim.selectedTrack,
                            selectedChoice: sim.currentSelection,
                            inspectedPopupIds: sim.inspectedPopupIds,
                            isLastChapter: sim.currentChapterIndex == sim.chapters.count - 1,
                            onOpenInfoPopup: { viewModel.openInfoPopup($0) },
                            onSelectChoice: { viewModel.selectDayChoice(chapterId: sim.currentChapter.id, choice: $0) },
                            onAdvanceNext: { viewModel.advanceToNextChapter() }
                        )
                    }
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 14)
            }
            .navigationTitle("Day Simulator")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItemGroup(placement: .topBarTrailing) {
                    Button("Credits", action: onOpenCredits)
                    Button(action: onOpenAbout) {
                        Image(systemName: "info.circle")
                    }
                }
            }
            .sheet(item: Binding(
                get: { viewModel.daySim.activeInfoPopup },
                set: { if $0 == nil { viewModel.dismissInfoPopup() } }
            )) { popup in
                ActivityInfoPopupSheet(
                    popup: popup,
                    onDismiss: { viewModel.dismissInfoPopup() }
                )
            }
        }
    }
}

private struct MosTrackSelectorView: View {
    let selectedTrack: MosTrack
    let onSelectTrack: (MosTrack) -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack {
                Text("CHOOSE YOUR ARMY ROLE (MOS)")
                    .font(.caption2.bold())
                    .foregroundStyle(.secondary)
                Spacer()
                Text("Tailors daily unit tasks")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 8) {
                    ForEach(MosTrack.allCases) { track in
                        let selected = track == selectedTrack
                        Button {
                            onSelectTrack(track)
                        } label: {
                            Text(track.shortLabel)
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
        }
    }
}

private struct TacticalClockTimelineView: View {
    let chapters: [DayChapter]
    let currentIndex: Int
    let completedChapterIds: Set<String>
    let isDebriefVisible: Bool
    let onJumpToChapter: (Int) -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                Label("24-HR GARRISON TIMELINE", systemImage: "clock")
                    .font(.caption2.bold())
                    .foregroundStyle(.secondary)
                Spacer()
                Text("\(completedChapterIds.count)/\(chapters.count) Completed")
                    .font(.caption2.bold())
                    .foregroundStyle(.secondary)
            }

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 8) {
                    ForEach(Array(chapters.enumerated()), id: \.element.id) { idx, chapter in
                        let isCurrent = !isDebriefVisible && idx == currentIndex
                        let isCompleted = completedChapterIds.contains(chapter.id)
                        Button {
                            onJumpToChapter(idx)
                        } label: {
                            HStack(spacing: 5) {
                                if isCompleted {
                                    Image(systemName: "checkmark")
                                        .font(.caption2.bold())
                                }
                                Text(chapter.militaryTime)
                                    .font(.caption.bold())
                            }
                            .padding(.horizontal, 12)
                            .padding(.vertical, 9)
                            .background(
                                isCurrent ? ArmyPalette.olive :
                                isCompleted ? ArmyPalette.olive.opacity(0.18) :
                                Color(.tertiarySystemBackground)
                            )
                            .foregroundStyle(isCurrent ? .white : .primary)
                            .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
                            .overlay(
                                RoundedRectangle(cornerRadius: 10, style: .continuous)
                                    .stroke(isCurrent ? ArmyPalette.gold : Color.clear, lineWidth: 1.5)
                            )
                        }
                        .buttonStyle(.plain)
                    }
                }
            }
        }
        .padding(14)
        .background(Color(.secondarySystemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
    }
}

private struct SoldierReadinessHudView: View {
    let simState: DaySimState

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                Text("SOLDIER READINESS PROFILE")
                    .font(.caption2.bold())
                    .foregroundStyle(.secondary)
                Spacer()
                Text("Pop-Ups Read: \(simState.inspectedPopupIds.count)/\(simState.totalPopupCount)")
                    .font(.caption2.bold())
                    .padding(.horizontal, 9)
                    .padding(.vertical, 4)
                    .background(ArmyPalette.gold.opacity(0.22))
                    .clipShape(Capsule())
            }

            HStack(spacing: 12) {
                ReadinessBarView(label: "Fitness", score: simState.fitnessScore, color: SimColors.fitness)
                ReadinessBarView(label: "Camaraderie", score: simState.camaraderieScore, color: SimColors.camaraderie)
            }
            HStack(spacing: 12) {
                ReadinessBarView(label: "Career Growth", score: simState.careerScore, color: SimColors.career)
                ReadinessBarView(label: "Balance", score: simState.balanceScore, color: SimColors.balance)
            }
        }
        .padding(14)
        .background(Color(.secondarySystemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
    }
}

private struct ReadinessBarView: View {
    let label: String
    let score: Int
    let color: Color

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            HStack {
                Text(label).font(.caption).foregroundStyle(.secondary)
                Spacer()
                Text("\(score)").font(.caption.bold())
            }
            ProgressView(value: Double(min(max(score, 0), 100)), total: 100)
                .tint(color)
                .animation(.spring(response: 0.4, dampingFraction: 0.8), value: score)
        }
    }
}

private struct ActiveChapterView: View {
    let chapter: DayChapter
    let selectedTrack: MosTrack
    let selectedChoice: DayChoice?
    let inspectedPopupIds: Set<String>
    let isLastChapter: Bool
    let onOpenInfoPopup: (ActivityInfoPopup) -> Void
    let onSelectChoice: (DayChoice) -> Void
    let onAdvanceNext: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack(spacing: 12) {
                Image(systemName: chapter.iconType.systemImage)
                    .font(.title2)
                    .foregroundStyle(.white)
                    .frame(width: 46, height: 46)
                    .background(ArmyPalette.olive)
                    .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))

                VStack(alignment: .leading, spacing: 2) {
                    Text("ACTIVITY \(chapter.stepNumber) OF 7 · \(chapter.timeRangeLabel)")
                        .font(.caption2.bold())
                        .foregroundStyle(.secondary)
                    Text(chapter.title)
                        .font(.title3.bold())
                }
            }

            Label(chapter.location, systemImage: "mappin.and.ellipse")
                .font(.caption.weight(.medium))
                .foregroundStyle(.secondary)

            Text(chapter.sceneNarrative)
                .font(.body)

            if let mosFlavor = chapter.mosFlavorByTrack[selectedTrack] {
                VStack(alignment: .leading, spacing: 4) {
                    Text("\(selectedTrack.code) \(selectedTrack.title.uppercased()) PERSPECTIVE")
                        .font(.caption2.bold())
                        .foregroundStyle(ArmyPalette.oliveLight)
                    Text(mosFlavor)
                        .font(.subheadline)
                }
                .padding(12)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(ArmyPalette.olive.opacity(0.12))
                .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
            }

            VStack(alignment: .leading, spacing: 10) {
                Label("PURPOSE & BENEFIT POP-UPS (TAP TO LEARN)", systemImage: "info.circle.fill")
                    .font(.caption2.bold())
                    .foregroundStyle(.secondary)

                ForEach(chapter.infoPopups) { popup in
                    let isRead = inspectedPopupIds.contains(popup.id)
                    Button {
                        onOpenInfoPopup(popup)
                    } label: {
                        HStack(spacing: 10) {
                            Image(systemName: isRead ? "checkmark.circle.fill" : "lightbulb.fill")
                                .foregroundStyle(isRead ? ArmyPalette.oliveLight : ArmyPalette.gold)
                            VStack(alignment: .leading, spacing: 2) {
                                Text(popup.triggerLabel)
                                    .font(.subheadline.weight(.semibold))
                                    .foregroundStyle(.primary)
                                Text("\(popup.categoryTag) · \(popup.keyStat)")
                                    .font(.caption2)
                                    .foregroundStyle(.secondary)
                            }
                            Spacer()
                            Text(isRead ? "READ" : "OPEN")
                                .font(.caption2.bold())
                                .padding(.horizontal, 9)
                                .padding(.vertical, 4)
                                .background(isRead ? ArmyPalette.olive.opacity(0.18) : ArmyPalette.gold.opacity(0.24))
                                .clipShape(Capsule())
                        }
                        .padding(12)
                        .background(Color(.systemBackground))
                        .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(12)
            .background(ArmyPalette.gold.opacity(0.12))
            .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))

            Divider()

            VStack(alignment: .leading, spacing: 4) {
                Text("YOUR MOVE AT \(chapter.militaryTime) HRS")
                    .font(.caption2.bold())
                    .foregroundStyle(ArmyPalette.oliveLight)
                Text("How do you approach this part of the day?")
                    .font(.headline)
            }

            ForEach(chapter.choices) { choice in
                let isPicked = selectedChoice?.id == choice.id
                Button {
                    onSelectChoice(choice)
                } label: {
                    HStack(alignment: .top, spacing: 12) {
                        Image(systemName: isPicked ? "checkmark.circle.fill" : "circle")
                            .font(.title3)
                            .foregroundStyle(isPicked ? ArmyPalette.oliveLight : .secondary)
                        VStack(alignment: .leading, spacing: 3) {
                            Text(choice.title)
                                .font(.subheadline.bold())
                                .foregroundStyle(.primary)
                                .multilineTextAlignment(.leading)
                            Text(choice.subtitle)
                                .font(.caption)
                                .foregroundStyle(.secondary)
                                .multilineTextAlignment(.leading)
                        }
                        Spacer()
                    }
                    .padding(13)
                    .background(isPicked ? ArmyPalette.olive.opacity(0.14) : Color(.systemBackground))
                    .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                    .overlay(
                        RoundedRectangle(cornerRadius: 12, style: .continuous)
                            .stroke(isPicked ? ArmyPalette.oliveLight : Color.secondary.opacity(0.25), lineWidth: isPicked ? 2 : 1)
                    )
                }
                .buttonStyle(.plain)
            }

            if let selectedChoice {
                VStack(alignment: .leading, spacing: 8) {
                    Label("OUTCOME", systemImage: "sparkles")
                        .font(.caption2.bold())
                    Text(selectedChoice.outcomeNarrative)
                        .font(.subheadline)
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 6) {
                            if selectedChoice.fitnessDelta > 0 {
                                DeltaBadgeView(text: "+\(selectedChoice.fitnessDelta) Fitness", color: SimColors.fitness)
                            }
                            if selectedChoice.camaraderieDelta > 0 {
                                DeltaBadgeView(text: "+\(selectedChoice.camaraderieDelta) Camaraderie", color: SimColors.camaraderie)
                            }
                            if selectedChoice.careerDelta > 0 {
                                DeltaBadgeView(text: "+\(selectedChoice.careerDelta) Career", color: SimColors.career)
                            }
                            if selectedChoice.balanceDelta > 0 {
                                DeltaBadgeView(text: "+\(selectedChoice.balanceDelta) Balance", color: SimColors.balance)
                            }
                        }
                    }
                }
                .padding(14)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(Color(.tertiarySystemBackground))
                .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))

                Button(action: onAdvanceNext) {
                    HStack {
                        Text(isLastChapter ? "Complete Day & View Debrief" : "Continue to Next Hour")
                            .fontWeight(.semibold)
                        Image(systemName: "arrow.right")
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 6)
                }
                .buttonStyle(.borderedProminent)
                .tint(ArmyPalette.olive)
            }
        }
        .padding(16)
        .background(Color(.secondarySystemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
    }
}

private struct DeltaBadgeView: View {
    let text: String
    let color: Color

    var body: some View {
        Text(text)
            .font(.caption2.bold())
            .foregroundStyle(color)
            .padding(.horizontal, 9)
            .padding(.vertical, 4)
            .background(color.opacity(0.16))
            .clipShape(Capsule())
    }
}

private struct ActivityInfoPopupSheet: View {
    let popup: ActivityInfoPopup
    let onDismiss: () -> Void

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 14) {
                    Text("\(popup.categoryTag) · \(popup.keyStat)")
                        .font(.caption.bold())
                        .padding(.horizontal, 10)
                        .padding(.vertical, 4)
                        .background(ArmyPalette.gold.opacity(0.22))
                        .clipShape(Capsule())

                    Text(popup.title)
                        .font(.title2.bold())

                    VStack(alignment: .leading, spacing: 4) {
                        Text("WHY THE ARMY DOES THIS (PURPOSE)")
                            .font(.caption2.bold())
                            .foregroundStyle(ArmyPalette.oliveLight)
                        Text(popup.militaryPurpose)
                            .font(.subheadline)
                    }
                    .padding(14)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(ArmyPalette.olive.opacity(0.12))
                    .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))

                    VStack(alignment: .leading, spacing: 4) {
                        Label("HOW IT BENEFITS YOU", systemImage: "checkmark.seal.fill")
                            .font(.caption2.bold())
                        Text(popup.personalBenefit)
                            .font(.subheadline)
                    }
                    .padding(14)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(ArmyPalette.gold.opacity(0.16))
                    .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))

                    HStack(alignment: .top, spacing: 10) {
                        Image(systemName: "lightbulb.fill")
                            .foregroundStyle(ArmyPalette.gold)
                        VStack(alignment: .leading, spacing: 3) {
                            Text("INSIDER FIELD TIP").font(.caption2.bold())
                            Text(popup.insiderTip).font(.subheadline)
                        }
                    }
                    .padding(14)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(Color(.secondarySystemBackground))
                    .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))

                    Button("Got It", action: onDismiss)
                        .buttonStyle(.borderedProminent)
                        .tint(ArmyPalette.olive)
                        .frame(maxWidth: .infinity)
                }
                .padding(18)
            }
            .navigationTitle("Activity Info")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Close", action: onDismiss)
                }
            }
        }
    }
}

private struct EndOfDayDebriefView: View {
    let simState: DaySimState
    let onRestart: () -> Void
    let onReviewChapter: (Int) -> Void

    var body: some View {
        let traits: [(String, Int)] = [
            ("Physical Readiness", simState.fitnessScore),
            ("Unit Camaraderie", simState.camaraderieScore),
            ("Career & Technical Growth", simState.careerScore),
            ("Work-Life Balance", simState.balanceScore)
        ]
        let strongest = traits.max(by: { $0.1 < $1.1 })?.0 ?? "Well-Rounded Readiness"

        VStack(alignment: .leading, spacing: 14) {
            HStack(spacing: 12) {
                Image(systemName: "trophy.fill")
                    .font(.title)
                    .foregroundStyle(ArmyPalette.gold)
                    .frame(width: 48, height: 48)
                    .background(ArmyPalette.gold.opacity(0.2))
                    .clipShape(Circle())
                VStack(alignment: .leading, spacing: 2) {
                    Text("21:30 HRS · END-OF-DAY DEBRIEF")
                        .font(.caption2.bold())
                        .foregroundStyle(.secondary)
                    Text("Garrison Day Complete!")
                        .font(.title2.bold())
                }
            }

            Text("You experienced a complete garrison rhythm as a \(simState.selectedTrack.code) \(simState.selectedTrack.title)—from 06:00 accountability and paid morning PT to DFAC chow hall nutrition, motor pool/MOS operations, NCO career mentorship, and off-duty base life.")
                .font(.body)

            VStack(alignment: .leading, spacing: 8) {
                Label("Top Strength Today: \(strongest)", systemImage: "star.fill")
                    .font(.subheadline.bold())
                Text("• Activities Completed: \(simState.completedCount) of \(simState.chapters.count)\n• Purpose & Benefit Pop-Ups Explored: \(simState.inspectedPopupIds.count) of \(simState.totalPopupCount)\n• Key Takeaway: Structure builds momentum—free fitness, meals, housing, and mentorship free up your income and energy for long-term goals.")
                    .font(.subheadline)
            }
            .padding(14)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(ArmyPalette.olive.opacity(0.14))
            .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))

            HStack(spacing: 10) {
                Button("Review Stops") { onReviewChapter(0) }
                    .buttonStyle(.bordered)
                    .frame(maxWidth: .infinity)
                Button {
                    onRestart()
                } label: {
                    Label("Replay Day", systemImage: "arrow.clockwise")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.borderedProminent)
                .tint(ArmyPalette.olive)
            }
        }
        .padding(18)
        .background(Color(.secondarySystemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 16, style: .continuous)
                .stroke(ArmyPalette.gold, lineWidth: 1.5)
        )
    }
}
