import Foundation

enum DaySimulatorData {

    static let chapters: [DayChapter] = [
        DayChapter(
            id: "ch_0600_formation",
            stepNumber: 1,
            militaryTime: "06:00",
            timeRangeLabel: "06:00 – 06:30 HRS",
            title: "Reveille & First Formation",
            location: "Company Footprint · Barracks Courtyard",
            sceneNarrative: "Dawn mist hangs over the company quad as Soldiers step out of the barracks in crisp black-and-gold Army Physical Fitness Uniforms (APFU). Ten minutes early—the unspoken Army standard—your squad lines up by height. Your Squad Leader takes accountability, checks everyone's readiness, and shares the day's training schedule before the bugle sounds.",
            mosFlavorByTrack: [
                .infantry: "Your Infantry platoon checks hydration packs and confirms afternoon battle-drill gear prep before stepping off.",
                .medic: "Your Medical platoon coordinates who has morning Troop Medical Clinic duty and who is covering unit range support.",
                .cyber: "Your Cyber team confirms morning shift handoffs and upcoming certification study blocks before moving to the track."
            ],
            iconType: .formation,
            infoPopups: [
                ActivityInfoPopup(
                    id: "pop_accountability",
                    triggerLabel: "Why First Formation?",
                    title: "Accountability & Unit Cohesion",
                    categoryTag: "UNIT CULTURE",
                    keyStat: "100% Daily Check-In",
                    militaryPurpose: "First Formation ensures every single Soldier is physically safe, accounted for, and informed of the day's mission, weather advisories, and schedule updates in under 10 minutes.",
                    personalBenefit: "Builds rock-solid punctuality, team reliability, and a daily safety net—if a Soldier is sick, injured, or going through a personal crisis, leaders notice immediately and connect them with help.",
                    insiderTip: "Showing up 15 minutes prior to the 15 minutes prior is a running Army joke—being 10 minutes early keeps stress low and earns instant NCO respect."
                ),
                ActivityInfoPopup(
                    id: "pop_barracks_commute",
                    triggerLabel: "Living on Base Commute",
                    title: "5-Minute Walk to Work",
                    categoryTag: "BASE LIFE",
                    keyStat: "$0 Commute Cost",
                    militaryPurpose: "Housing single junior Soldiers near their unit footprint enables rapid readiness and minimizes morning fatigue.",
                    personalBenefit: "Zero rent, zero utility bills, and a 3-minute walk from your barracks room to morning formation—saving hundreds per month compared to civilian commuting.",
                    insiderTip: "Lay out both your PT uniform and your OCP duty uniform the night before so mornings feel effortless."
                )
            ],
            choices: [
                DayChoice(
                    id: "c1_check_buddy",
                    title: "Check in on a brand-new Private in your squad",
                    subtitle: "Help a freshly arrived Soldier square away their reflective belt and learn the morning routine.",
                    outcomeNarrative: "You spot a new E-2 looking unsure about squad alignment and walk them through the formation order. Your Team Leader notices your quiet initiative—setting a strong tone for the day.",
                    fitnessDelta: 2,
                    camaraderieDelta: 14,
                    careerDelta: 8,
                    balanceDelta: 2
                ),
                DayChoice(
                    id: "c1_prep_ahead",
                    title: "Review the daily training schedule & hydration plan",
                    subtitle: "Spend the spare 10 minutes mapping out your unit tasks and evening college coursework.",
                    outcomeNarrative: "You jot down your motor pool checklist and confirm your evening Education Center window. Starting with a clear plan keeps your entire workday crisp and stress-free.",
                    fitnessDelta: 4,
                    camaraderieDelta: 4,
                    careerDelta: 12,
                    balanceDelta: 10
                )
            ]
        ),
        DayChapter(
            id: "ch_0630_pt",
            stepNumber: 2,
            militaryTime: "06:30",
            timeRangeLabel: "06:30 – 07:30 HRS",
            title: "Physical Readiness Training (PRT)",
            location: "Battalion Athletic Field & Base Track",
            sceneNarrative: "At 06:30 sharp, the entire installation comes alive with rhythmic cadences and stretching drills. Today is an integrated strength-and-endurance session led by your unit's Master Fitness Trainer and Holistic Health & Fitness (H2F) coaches. After dynamic warm-ups, squads split into ability groups for either a 4-mile formation run or an Army Combat Fitness Test (ACFT) circuit.",
            mosFlavorByTrack: [
                .infantry: "Your squad emphasizes weighted sled drags, trap-bar deadlifts, and hill sprints to prepare for upcoming road marches.",
                .medic: "Your platoon mixes casualty-carry sprints with core endurance—simulating moving an injured teammate under load.",
                .cyber: "Your team rotates through ACFT mobility circuits and pace-group interval runs to offset hours spent at mission consoles."
            ],
            iconType: .fitness,
            infoPopups: [
                ActivityInfoPopup(
                    id: "pop_why_pt",
                    triggerLabel: "Purpose of Morning PT",
                    title: "Paid Daily Fitness & H2F Coaching",
                    categoryTag: "PHYSICAL TRAINING",
                    keyStat: "5 Hrs/Wk Paid Fitness",
                    militaryPurpose: "Organized morning PRT maintains combat-ready strength, cardiovascular stamina, and injury resilience across the entire unit while building mental grit together.",
                    personalBenefit: "You literally get paid to work out every weekday morning with free access to Army strength coaches, physical therapists, and sports dietitians (H2F)—benefits that would cost $300+/month as a civilian.",
                    insiderTip: "Ability-group runs match you with peers of similar speed so beginners build safely without burnout while fast runners stay challenged."
                ),
                ActivityInfoPopup(
                    id: "pop_acft",
                    triggerLabel: "What is the ACFT?",
                    title: "Army Combat Fitness Test (ACFT)",
                    categoryTag: "READINESS & PROMOTIONS",
                    keyStat: "6 Functional Events",
                    militaryPurpose: "Measures total-body functional fitness across 6 events: 3-Rep Max Deadlift, Standing Power Throw, Hand-Release Push-Ups, Sprint-Drag-Carry, Plank, and 2-Mile Run.",
                    personalBenefit: "High ACFT scores directly earn promotion points (advancing your rank and paycheck faster!) and cultivate lifelong athletic habits.",
                    insiderTip: "Don't skip the cool-down recovery drill—Army physical therapists emphasize mobility work as the #1 factor in staying injury-free."
                )
            ],
            choices: [
                DayChoice(
                    id: "c2_lead_cadence",
                    title: "Step up to call cadence for the 4-mile pace group",
                    subtitle: "Push your cardio and keep squad morale soaring up the final hill.",
                    outcomeNarrative: "Your voice carries cleanly across the misty track as your group locks into stride. Even the slowest runner crosses the finish line smiling—your lungs burn, and morale is electric.",
                    fitnessDelta: 15,
                    camaraderieDelta: 12,
                    careerDelta: 8,
                    balanceDelta: 0
                ),
                DayChoice(
                    id: "c2_h2f_technique",
                    title: "Work with the H2F strength coach on ACFT form",
                    subtitle: "Dial in your deadlift biomechanics, plank breathing, and injury-prevention mobility.",
                    outcomeNarrative: "The unit's H2F coach corrects your hip hinge and adds 25 pounds to your safe deadlift pull. Smart training today sets you up for a top promotion-point score without joint strain.",
                    fitnessDelta: 14,
                    camaraderieDelta: 4,
                    careerDelta: 10,
                    balanceDelta: 8
                )
            ]
        ),
        DayChapter(
            id: "ch_0745_dfac",
            stepNumber: 3,
            militaryTime: "07:45",
            timeRangeLabel: "07:45 – 08:45 HRS",
            title: "Personal Hygiene & DFAC Chow Hall",
            location: "Warrior Restaurant (Dining Facility)",
            sceneNarrative: "After a quick shower and changing into crisp Operational Camouflage Pattern (OCP) uniforms back at the barracks, you walk two blocks to the Warrior Restaurant—the modern Army Dining Facility (DFAC). Inside, you swipe your Common Access Card (CAC) and pass colorful 'Go for Green' nutrition labels: made-to-order omelets, oatmeal with berries, breakfast potatoes, fruit, and coffee.",
            mosFlavorByTrack: [
                .infantry: "Soldiers load up on complex carbs and high-protein egg whites before heading down to the battalion motor pool.",
                .medic: "You grab breakfast alongside clinic colleagues while trading notes on upcoming EMT recertification hours.",
                .cyber: "You pick up a balanced breakfast plate and espresso before badge-checking into the secure operations building."
            ],
            iconType: .food,
            infoPopups: [
                ActivityInfoPopup(
                    id: "pop_dfac_cost",
                    triggerLabel: "How Chow Hall & BAS Work",
                    title: "DFAC Meal Card vs. Tax-Free BAS",
                    categoryTag: "CHOW HALL ROUTINE",
                    keyStat: "~$466/mo Food Benefit",
                    militaryPurpose: "Provides fast, nutritious, high-calorie fuel three times a day right next to living quarters so Soldiers stay nourished without wasting time grocery shopping or cooking between training.",
                    personalBenefit: "Single barracks Soldiers eat 3 hot meals daily with $0 out-of-pocket grocery costs, while Soldiers living off-post receive ~$466/month tax-free BAS cash directly in their paycheck.",
                    insiderTip: "Look for 'Go for Green' color-coded labels at every DFAC station: Green = Eat Often (lean fuel), Yellow = Eat Occasionally, Red = Eat Rarely."
                ),
                ActivityInfoPopup(
                    id: "pop_dfac_community",
                    triggerLabel: "DFAC Etiquette & Culture",
                    title: "Shared Table, Shared Bond",
                    categoryTag: "DAILY LIFE",
                    keyStat: "3 Meals · Zero Prep",
                    militaryPurpose: "Gives squads a structured recovery window between morning PT and the 09:00 workday to refuel, decompress, and check in socially.",
                    personalBenefit: "Saves 10+ hours a week of meal prep and dishes while helping new Soldiers form genuine friendships outside formal duty.",
                    insiderTip: "Remember to remove your patrol cap (headgear) upon entering the DFAC, and always say a quick thanks to the culinary specialists (92G) who arrived at 04:30 to cook!"
                )
            ],
            choices: [
                DayChoice(
                    id: "c3_green_fuel",
                    title: "Build a 'Go for Green' performance breakfast",
                    subtitle: "Spinach omelet, whole-grain oats, fruit, and water to sustain energy until lunch.",
                    outcomeNarrative: "You fuel up cleanly without the mid-morning sugar crash. By 08:45 you feel sharp, recovered from PT, and ready to tackle technical unit tasks.",
                    fitnessDelta: 10,
                    camaraderieDelta: 5,
                    careerDelta: 4,
                    balanceDelta: 10
                ),
                DayChoice(
                    id: "c3_squad_table",
                    title: "Sit with your squad and swap stories over hot chow",
                    subtitle: "Use the breakfast window to bond with teammates from five different states.",
                    outcomeNarrative: "Laughter breaks out over comparing hometowns and weekend BOSS trip plans. Meals at the DFAC turn coworkers into the close-knit friends people remember for life.",
                    fitnessDelta: 4,
                    camaraderieDelta: 15,
                    careerDelta: 4,
                    balanceDelta: 8
                )
            ]
        ),
        DayChapter(
            id: "ch_0900_unit_tasks",
            stepNumber: 4,
            militaryTime: "09:00",
            timeRangeLabel: "09:00 – 11:30 HRS",
            title: "Morning Unit Tasks & MOS Operations",
            location: "Motor Pool & Unit Operations Center",
            sceneNarrative: "Work call begins at 09:00. Garrison days are all about keeping equipment, skills, and teams razor-sharp. Mondays often start with 'Motor Pool Monday'—conducting Preventive Maintenance Checks and Services (PMCS) on tactical vehicles and radio suites—before pivoting into specialized Military Occupational Specialty (MOS) training and hands-on technical workflows.",
            mosFlavorByTrack: [
                .infantry: "You inspect a Stryker infantry carrier using the technical manual, verify encrypted radio comms, and rehearse squad room-clearing footwork.",
                .medic: "You inventory your aid bag's trauma supplies, inspect the field ambulance (FLA), and run IV-start & airway drills at the Battalion Aid Station.",
                .cyber: "You rotate into the Operations Center to monitor live network telemetry, analyze simulated intrusion alerts, and document incident response playbooks."
            ],
            iconType: .wrench,
            infoPopups: [
                ActivityInfoPopup(
                    id: "pop_pmcs",
                    triggerLabel: "Why Motor Pool & PMCS?",
                    title: "Preventive Maintenance & Accountability",
                    categoryTag: "UNIT TASKS",
                    keyStat: "$1M+ Gear Stewardship",
                    militaryPurpose: "PMCS ensures every vehicle, radio, medical kit, and workstation works flawlessly before a mission ever starts—catching small faults before they become critical failures.",
                    personalBenefit: "Teaches meticulous systems thinking, technical manual fluency, and asset accountability—skills civilian logistics, engineering, and aviation employers actively pay top dollar for.",
                    insiderTip: "Treat your technical manual (-10 TM) like gold: spotting and logging a tiny hydraulic leak early earns huge credit for preventing costly breakdowns."
                ),
                ActivityInfoPopup(
                    id: "pop_mos_creds",
                    triggerLabel: "Civilian Skills & Army COOL",
                    title: "Translating Daily Tasks to Credentials",
                    categoryTag: "CAREER VALUE",
                    keyStat: "1,600+ Funded Certs",
                    militaryPurpose: "Daily MOS operations build deep hands-on proficiency across more than 150 Army career fields—from healthcare and aviation to cyber and logistics.",
                    personalBenefit: "Your daily work directly qualifies you for Army-funded civilian licenses and certifications (NREMT, CompTIA Security+, FAA A&P, PMP, CDL) through Army COOL.",
                    insiderTip: "Keep a personal digital notebook of major projects, equipment dollar values, and team sizes you support—it makes your future civilian resume effortless."
                )
            ],
            choices: [
                DayChoice(
                    id: "c4_master_tech",
                    title: "Volunteer to troubleshoot a tricky technical fault",
                    subtitle: "Dig into the diagnostic manual alongside a senior Sergeant to solve the issue firsthand.",
                    outcomeNarrative: "Working side-by-side with a seasoned NCO, you trace a faulty sensor harness and log the exact part number. You walk away with genuine technical confidence—and a note on your performance record.",
                    fitnessDelta: 2,
                    camaraderieDelta: 6,
                    careerDelta: 16,
                    balanceDelta: 2
                ),
                DayChoice(
                    id: "c4_team_efficiency",
                    title: "Coordinate squad workflow to finish checks ahead of schedule",
                    subtitle: "Organize tools, checklists, and station handoffs so the whole team wraps up cleanly.",
                    outcomeNarrative: "By splitting checklists smartly instead of crowding one task, your squad completes 100% of inspections accurately and gets an extra 20-minute breather before lunch.",
                    fitnessDelta: 2,
                    camaraderieDelta: 12,
                    careerDelta: 12,
                    balanceDelta: 10
                )
            ]
        ),
        DayChapter(
            id: "ch_1130_lunch",
            stepNumber: 5,
            militaryTime: "11:30",
            timeRangeLabel: "11:30 – 13:00 HRS",
            title: "Midday Chow & Personal Admin Window",
            location: "DFAC · PX Food Court · On-Post Services",
            sceneNarrative: "At 11:30, the unit breaks for a full 90-minute lunch—a generous midday pause that lets Soldiers eat without rushing and handle personal errands right on post. Married Soldiers living in on-base housing often drive 5 minutes home to eat with family, while single Soldiers grab lunch at the DFAC or swing by the Education Center, barbershop, or clinic.",
            mosFlavorByTrack: [
                .infantry: "Your team washes motor pool grease off and heads to the DFAC hot line for grilled chicken, rice, and greens.",
                .medic: "You step out of the clinic for lunch and use 20 minutes to check your continuing education portal.",
                .cyber: "You step outside into fresh sunshine away from the monitors to recharge your eyes and grab lunch with teammates."
            ],
            iconType: .store,
            infoPopups: [
                ActivityInfoPopup(
                    id: "pop_midday_window",
                    triggerLabel: "Why a 90-Min Lunch?",
                    title: "Midday Recovery & On-Post Convenience",
                    categoryTag: "WORK-LIFE RHYTHM",
                    keyStat: "90-Min Standard Break",
                    militaryPurpose: "Because the Army day starts at 06:00, a longer midday break restores mental focus and gives Soldiers time for appointments, uniforms, and family check-ins.",
                    personalBenefit: "Everything you need—bank, post office, tax-free PX, clinic, pharmacy, and Education Center—is within 5 minutes, eliminating stressful after-work errands.",
                    insiderTip: "Use 15 minutes during lunch once a month to check your Leave and Earnings Statement (LES) on myPay to verify pay, TSP contributions, and leave balance."
                ),
                ActivityInfoPopup(
                    id: "pop_ed_center",
                    triggerLabel: "Base Education Center",
                    title: "Free College Counseling & CLEP Tests",
                    categoryTag: "EDUCATION BENEFIT",
                    keyStat: "$4,500/yr Free TA",
                    militaryPurpose: "Supports intellectual readiness and leader development by helping Soldiers earn accredited degrees while serving.",
                    personalBenefit: "You can take CLEP/DSST exams completely free on post to earn 3–6 college credits in a single afternoon—accelerating a debt-free degree.",
                    insiderTip: "Ask an Education Center counselor to pull your Joint Services Transcript (JST) right away—your Basic Training and AIT already count for college credit!"
                )
            ],
            choices: [
                DayChoice(
                    id: "c5_ed_center",
                    title: "Eat at the DFAC, then visit the Education Center",
                    subtitle: "Review your Joint Services Transcript and sign up for a free Tuition Assistance course.",
                    outcomeNarrative: "The counselor shows you that your Army training already covers 18 college credits! You register for an evening online class at $0 out-of-pocket—without touching a single month of your GI Bill.",
                    fitnessDelta: 2,
                    camaraderieDelta: 2,
                    careerDelta: 16,
                    balanceDelta: 6
                ),
                DayChoice(
                    id: "c5_recharge_rest",
                    title: "Eat a relaxed meal & take a 25-minute power reset",
                    subtitle: "Unwind with teammates or call family back home before afternoon operations.",
                    outcomeNarrative: "A relaxed lunch and quick video call home recharge your mental battery. Taking care of your own well-being makes you a calmer, sharper teammate all afternoon.",
                    fitnessDelta: 4,
                    camaraderieDelta: 10,
                    careerDelta: 2,
                    balanceDelta: 16
                )
            ]
        ),
        DayChapter(
            id: "ch_1300_afternoon",
            stepNumber: 6,
            militaryTime: "13:00",
            timeRangeLabel: "13:00 – 16:30 HRS",
            title: "Afternoon Training & NCO Mentorship",
            location: "Training Simulators & Squad Classrooms",
            sceneNarrative: "Afternoons focus on sharpening your craft and preparing for promotion. Across base, units rotate through high-tech marksmanship simulators (EST), medical trauma lanes, or leadership classrooms. Midway through the afternoon, your Sergeant sits down with you for a monthly Developmental Counseling—reviewing your strengths, fitness goals, and timeline for promotion.",
            mosFlavorByTrack: [
                .infantry: "Your squad runs interactive Engagement Skills Trainer (EST) marksmanship simulations and practices land navigation map plotting.",
                .medic: "You practice hands-on Tactical Combat Casualty Care (TCCC) lanes on lifelike medical manikins with real-time vitals feedback.",
                .cyber: "You complete a simulated capture-the-flag network defense scenario and brief your platoon leader on vulnerability mitigations."
            ],
            iconType: .leadership,
            infoPopups: [
                ActivityInfoPopup(
                    id: "pop_nco_mentorship",
                    triggerLabel: "What is NCO Counseling?",
                    title: "Structured Monthly Career Coaching",
                    categoryTag: "LEADERSHIP GROWTH",
                    keyStat: "1-on-1 Monthly Roadmap",
                    militaryPurpose: "The Noncommissioned Officer (NCO) Corps is the backbone of the Army—monthly developmental counseling ensures every junior Soldier has clear feedback and an actionable path to leadership.",
                    personalBenefit: "Unlike many entry-level civilian jobs where promotions feel opaque, the Army lays out transparent promotion milestones, leadership schools (BLC), and pay raises.",
                    insiderTip: "Come to monthly counseling with 2–3 written goals (like a college class, specialty school, or ACFT target)—good NCOs love going to bat for motivated Soldiers."
                ),
                ActivityInfoPopup(
                    id: "pop_tsp_wealth",
                    triggerLabel: "Pay & TSP Wealth Building",
                    title: "5% Government Match While Learning",
                    categoryTag: "RETIREMENT BENEFIT",
                    keyStat: "Up to 5% TSP Match",
                    militaryPurpose: "Financial readiness is part of Soldier readiness—reducing money stress improves focus and retention.",
                    personalBenefit: "With housing, meals, and medical covered, Soldiers who put 10–15% into Roth TSP early often exit a single 4-year contract with $30,000–$60,000+ saved and zero student debt.",
                    insiderTip: "Free accredited financial counselors at Army Community Service (ACS) will help you build a budget, compare TSP funds, or plan for a future VA Home Loan."
                )
            ],
            choices: [
                DayChoice(
                    id: "c6_lead_brief",
                    title: "Step up to teach a 15-minute skill block to peers",
                    subtitle: "Demonstrate a core MOS procedure in front of the squad and sharpen public speaking.",
                    outcomeNarrative: "Teaching forces you to truly know your craft. Your delivery is clear and practical—your Sergeant notes 'demonstrates immediate NCO leadership potential' on your monthly counseling.",
                    fitnessDelta: 2,
                    camaraderieDelta: 10,
                    careerDelta: 16,
                    balanceDelta: 2
                ),
                DayChoice(
                    id: "c6_goal_map",
                    title: "Build a 12-month Promotion & Certification plan",
                    subtitle: "Map out Army COOL certs, promotion board prep, and TSP savings with your Sergeant.",
                    outcomeNarrative: "You leave counseling with a crystal-clear checklist: target E-5 board in 10 months, earn an industry certification via Army COOL, and bump your Roth TSP contribution by 2%.",
                    fitnessDelta: 4,
                    camaraderieDelta: 6,
                    careerDelta: 14,
                    balanceDelta: 10
                )
            ]
        ),
        DayChapter(
            id: "ch_1700_evening",
            stepNumber: 7,
            militaryTime: "17:00",
            timeRangeLabel: "17:00 – 21:30 HRS",
            title: "Retreat & Off-Duty Base Life",
            location: "Base Gym · MWR Rec · Barracks / Home",
            sceneNarrative: "At 17:00, the bugle call for Retreat echoes across the installation as cars pause respectfully along the boulevards. After a quick close-out formation confirming tomorrow's schedule, you are released for the evening. The garrison transforms into a vibrant community: intramural basketball tips off at the free MWR gym, groups head out for dinner, and Soldiers study or relax in civilian clothes.",
            mosFlavorByTrack: [
                .infantry: "Half your squad heads to the MWR sports complex for pickup basketball while others grab tacos downtown.",
                .medic: "You change into civilian clothes and link up with friends for a relaxed evening walk and dinner.",
                .cyber: "You log off completely from duty systems and enjoy a balanced evening of personal projects, fitness, and friends."
            ],
            iconType: .nightLife,
            infoPopups: [
                ActivityInfoPopup(
                    id: "pop_off_duty",
                    triggerLabel: "Off-Duty Freedom & MWR",
                    title: "Your Evenings & Weekends Are Yours",
                    categoryTag: "BASE LIFESTYLE",
                    keyStat: "30 Days Paid Leave/Yr",
                    militaryPurpose: "Rest, recreation, and personal fulfillment sustain long-term morale and prevent burnout between training cycles.",
                    personalBenefit: "When not in the field or deployed, typical garrison evenings and weekends belong to you—with free gyms, BOSS adventure trips, discounted local tickets, and 30 paid vacation days every year.",
                    insiderTip: "Check the base Outdoor Recreation center on Friday—you can rent kayaks, camping tents, or ski gear for the weekend for just a few dollars."
                ),
                ActivityInfoPopup(
                    id: "pop_life_after",
                    triggerLabel: "Preparing for Life After",
                    title: "Building Your Post-Military Future Today",
                    categoryTag: "AFTER SERVICE",
                    keyStat: "Debt-Free Launchpad",
                    militaryPurpose: "The Army invests in 'Soldiers for Life'—supporting education, financial health, and transition programs like DoD SkillBridge.",
                    personalBenefit: "Every day on base stacks real assets for your future: leadership credentials, debt-free college credits, a 100% Post-9/11 GI Bill, and lifetime VA Home Loan eligibility.",
                    insiderTip: "Whether you serve 1 contract (3–4 years) or a full 20-year career, starting your education and savings habits on Day 1 multiplies your options."
                )
            ],
            choices: [
                DayChoice(
                    id: "c7_mwr_social",
                    title: "Hit the MWR Recreation Center & dinner with battle buddies",
                    subtitle: "Play pickup basketball, sign up for a weekend BOSS hike, and unwind completely.",
                    outcomeNarrative: "You drain a couple jump shots, grab dinner off-post in civilian clothes, and lock in a Saturday kayaking trip with MWR gear rentals. Garrison life feels genuinely balanced and energizing.",
                    fitnessDelta: 8,
                    camaraderieDelta: 15,
                    careerDelta: 2,
                    balanceDelta: 16
                ),
                DayChoice(
                    id: "c7_college_study",
                    title: "Complete an online college module funded by Army TA",
                    subtitle: "Knock out 90 minutes of degree coursework at the quiet base library, then rest early.",
                    outcomeNarrative: "You finish your week's assignment debt-free in the quiet base library and still get to bed by 21:30 for a full 8 hours of sleep. Step by step, you're building an unstoppable future.",
                    fitnessDelta: 4,
                    camaraderieDelta: 4,
                    careerDelta: 16,
                    balanceDelta: 14
                )
            ]
        )
    ]
}
