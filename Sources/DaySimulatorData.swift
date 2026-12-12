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
            sceneNarrative: "Soldiers step out of the barracks in their black-and-gold Army Physical Fitness Uniforms (APFU). Ten minutes prior is the standard, so your squad lines up early. Your Squad Leader takes accountability, checks for any appointments or issues, and puts out the plan for the day before Reveille plays.",
            mosFlavorByTrack: [
                .infantry: "Your Infantry platoon checks hydration packs and confirms afternoon gear layout before stepping off.",
                .medic: "Your Medical platoon confirms who is working the Troop Medical Clinic this morning and who is covering range support.",
                .cyber: "Your Cyber team checks morning shift handoffs and upcoming certification study blocks before heading to the track."
            ],
            iconType: .formation,
            infoPopups: [
                ActivityInfoPopup(
                    id: "pop_accountability",
                    triggerLabel: "Why First Formation?",
                    title: "Accountability & Daily Plan",
                    categoryTag: "UNIT ROUTINE",
                    keyStat: "100% Daily Check-In",
                    militaryPurpose: "First Formation lets leaders verify every Soldier is present, safe, and briefed on weather advisories and schedule changes in under 10 minutes.",
                    personalBenefit: "Builds reliable habits and ensures nobody slips through the cracks if they are sick, injured, or dealing with an emergency.",
                    insiderTip: "Being 10 minutes early keeps mornings low-stress and avoids getting on your NCO's bad side."
                ),
                ActivityInfoPopup(
                    id: "pop_barracks_commute",
                    triggerLabel: "Living on Base Commute",
                    title: "5-Minute Walk to Work",
                    categoryTag: "BASE LIFE",
                    keyStat: "$0 Commute Cost",
                    militaryPurpose: "Keeping single junior Soldiers close to their unit footprint makes morning accountability and rapid call-ups simple.",
                    personalBenefit: "No rent, no utility bills, and a 3-minute walk from your barracks room to formation, saving hundreds a month on gas and car wear.",
                    insiderTip: "Set out your PT clothes and OCP uniform the night before so 05:30 wake-ups take half the effort."
                )
            ],
            choices: [
                DayChoice(
                    id: "c1_check_buddy",
                    title: "Check in on a brand-new Private in your squad",
                    subtitle: "Help a new arrival square away their PT belt and learn where to stand.",
                    outcomeNarrative: "You spot a new E-2 looking lost and show them the squad lineup. Your Team Leader notices you stepping up to help the new guy settle in.",
                    fitnessDelta: 2,
                    camaraderieDelta: 14,
                    careerDelta: 8,
                    balanceDelta: 2
                ),
                DayChoice(
                    id: "c1_prep_ahead",
                    title: "Review the daily schedule and plan your evening",
                    subtitle: "Use the spare 10 minutes to check motor pool tasks and evening class time.",
                    outcomeNarrative: "You run through your motor pool checklist and confirm your Education Center window for later. Knowing the schedule keeps the whole day moving smoothly.",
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
            sceneNarrative: "At 06:30, units across post start warm-up drills together. Today is a strength and conditioning session led by your unit's Master Fitness Trainer and H2F coaches. After prep drills, squads split into pace groups for a 4-mile run or rotate through an ACFT circuit.",
            mosFlavorByTrack: [
                .infantry: "Your squad focuses on weighted sled drags, trap-bar deadlifts, and hill sprints ahead of next week's ruck march.",
                .medic: "Your platoon mixes casualty-carry sprints with core work to practice moving patients under load.",
                .cyber: "Your team runs ACFT mobility circuits and interval sprints to stay sharp away from mission desks."
            ],
            iconType: .fitness,
            infoPopups: [
                ActivityInfoPopup(
                    id: "pop_why_pt",
                    triggerLabel: "Purpose of Morning PT",
                    title: "Paid Weekday Fitness & H2F",
                    categoryTag: "PHYSICAL TRAINING",
                    keyStat: "5 Hrs/Wk Paid Fitness",
                    militaryPurpose: "Morning PT maintains physical readiness across the battalion while building unit discipline together.",
                    personalBenefit: "You get paid to work out every weekday morning with free access to Army strength coaches, physical therapists, and dietitians (H2F).",
                    insiderTip: "Ability-group runs pair you with people at a similar pace so newer runners build up safely without getting burned out."
                ),
                ActivityInfoPopup(
                    id: "pop_acft",
                    triggerLabel: "What is the ACFT?",
                    title: "Army Combat Fitness Test (ACFT)",
                    categoryTag: "READINESS & PROMOTIONS",
                    keyStat: "6 Functional Events",
                    militaryPurpose: "Tests full-body fitness across 6 events: 3-Rep Max Deadlift, Standing Power Throw, Hand-Release Push-Ups, Sprint-Drag-Carry, Plank, and 2-Mile Run.",
                    personalBenefit: "Higher ACFT scores directly add promotion points, helping you advance in rank and pay faster.",
                    insiderTip: "Do not rush the cool-down stretches afterward. Good mobility work prevents knee and back nagging injuries."
                )
            ],
            choices: [
                DayChoice(
                    id: "c2_lead_cadence",
                    title: "Call cadence for the 4-mile pace group",
                    subtitle: "Keep the pace steady and help everyone finish the last hill together.",
                    outcomeNarrative: "You call cadence through the final mile and keep the group together all the way back to the footprint. Tough workout, good energy across the squad.",
                    fitnessDelta: 15,
                    camaraderieDelta: 12,
                    careerDelta: 8,
                    balanceDelta: 0
                ),
                DayChoice(
                    id: "c2_h2f_technique",
                    title: "Work with the H2F coach on ACFT form",
                    subtitle: "Dial in your deadlift setup, plank breathing, and recovery mobility.",
                    outcomeNarrative: "The H2F coach tweaks your deadlift stance and adds 25 pounds to your working set safely. Good form sets up a stronger test score without joint strain.",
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
            sceneNarrative: "After showering and changing into OCPs back at the barracks, you walk over to the Dining Facility (DFAC). You scan your CAC card at the register and grab breakfast from the line: omelets made to order, oatmeal, potatoes, fruit, and coffee, marked with 'Go for Green' nutrition tags.",
            mosFlavorByTrack: [
                .infantry: "Guys load up on eggs, oats, and fruit before walking down to the battalion motor pool.",
                .medic: "You grab breakfast with coworkers from the clinic and go over today's EMT recert hours.",
                .cyber: "You grab a hot plate and coffee before badging into the operations building."
            ],
            iconType: .food,
            infoPopups: [
                ActivityInfoPopup(
                    id: "pop_dfac_cost",
                    triggerLabel: "How Chow Hall & BAS Work",
                    title: "DFAC Meal Card vs. Tax-Free BAS",
                    categoryTag: "CHOW HALL",
                    keyStat: "~$466/mo Food Benefit",
                    militaryPurpose: "Gives Soldiers fast, steady meals close to the barracks so nobody wastes duty time cooking or shopping between formations.",
                    personalBenefit: "Single barracks Soldiers eat three hot meals a day at $0 out of pocket, while off-post Soldiers receive ~$466/month tax-free BAS in their paycheck.",
                    insiderTip: "DFAC stations use 'Go for Green' color labels: Green for everyday performance fuel, Yellow for occasional, Red for limited."
                ),
                ActivityInfoPopup(
                    id: "pop_dfac_community",
                    triggerLabel: "DFAC Etiquette & Culture",
                    title: "Shared Table, Shared Bond",
                    categoryTag: "DAILY LIFE",
                    keyStat: "3 Meals · Zero Prep",
                    militaryPurpose: "Gives squads a set window between morning PT and 09:00 work call to eat, shower, and catch up.",
                    personalBenefit: "Saves hours of grocery runs and dishes every week and gives new Soldiers an easy place to sit and talk with teammates.",
                    insiderTip: "Take off your patrol cap as soon as you step inside the DFAC, and treat the cooks (92G) well since they have been up since 04:30."
                )
            ],
            choices: [
                DayChoice(
                    id: "c3_green_fuel",
                    title: "Build a balanced 'Go for Green' breakfast",
                    subtitle: "Spinach omelet, oatmeal, fruit, and water so you don't crash mid-morning.",
                    outcomeNarrative: "You eat well without overloading on heavy fried food. By 08:45 you feel recovered from PT and ready for the morning.",
                    fitnessDelta: 10,
                    camaraderieDelta: 5,
                    careerDelta: 4,
                    balanceDelta: 10
                ),
                DayChoice(
                    id: "c3_squad_table",
                    title: "Sit with the squad and talk over breakfast",
                    subtitle: "Catch up with teammates from around the country before work call.",
                    outcomeNarrative: "Everyone trades stories and talks weekend plans over coffee. Those 30 minutes at the chow hall do a lot to turn coworkers into real friends.",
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
            sceneNarrative: "Work call starts at 09:00. Garrison weeks are spent keeping gear, vehicles, and job skills ready. Mondays usually start with Motor Pool Monday (PMCS checks on trucks and radios) before breaking off into MOS-specific training and daily duties.",
            mosFlavorByTrack: [
                .infantry: "You run PMCS checks on a Stryker carrier with the technical manual, test encrypted radios, and walk through squad drills.",
                .medic: "You check trauma supplies in your aid bag, inspect the field ambulance (FLA), and run IV and airway practice at the aid station.",
                .cyber: "You work in the Operations Center reviewing network alerts, practicing incident response steps, and updating team logs."
            ],
            iconType: .wrench,
            infoPopups: [
                ActivityInfoPopup(
                    id: "pop_pmcs",
                    triggerLabel: "Why Motor Pool & PMCS?",
                    title: "Preventive Maintenance & Accountability",
                    categoryTag: "UNIT TASKS",
                    keyStat: "$1M+ Gear Stewardship",
                    militaryPurpose: "PMCS catches worn parts, leaks, and bad comms early so vehicles and equipment work when they are actually needed.",
                    personalBenefit: "Builds habits in troubleshooting, reading technical manuals, and tracking expensive equipment—skills civilian employers look for.",
                    insiderTip: "Always keep the -10 Technical Manual open during checks. Catching and logging a small leak early saves major headaches later."
                ),
                ActivityInfoPopup(
                    id: "pop_mos_creds",
                    triggerLabel: "Civilian Skills & Army COOL",
                    title: "Turning Daily Work into Credentials",
                    categoryTag: "CAREER VALUE",
                    keyStat: "1,600+ Funded Certs",
                    militaryPurpose: "Daily MOS duties build hands-on experience across more than 150 Army jobs, from mechanics and healthcare to IT and logistics.",
                    personalBenefit: "Your Army experience lines up directly with civilian licenses funded by Army COOL (NREMT, Security+, FAA A&P, PMP, CDL).",
                    insiderTip: "Keep a simple note on your phone listing big equipment you managed, dollar values, and team sizes. It makes resume writing much easier later."
                )
            ],
            choices: [
                DayChoice(
                    id: "c4_master_tech",
                    title: "Help troubleshoot a stubborn fault",
                    subtitle: "Work through the manual with a senior NCO to track down the problem.",
                    outcomeNarrative: "You and your Sergeant trace a bad sensor wire and log the exact part number for repair. You pick up solid hands-on knowledge and good feedback.",
                    fitnessDelta: 2,
                    camaraderieDelta: 6,
                    careerDelta: 16,
                    balanceDelta: 2
                ),
                DayChoice(
                    id: "c4_team_efficiency",
                    title: "Split up checklists so the squad finishes early",
                    subtitle: "Organize tools and task handoffs so nobody is standing around waiting.",
                    outcomeNarrative: "By dividing the inspection sheet instead of crowding one truck, the squad finishes every check accurately and gets a 20-minute breather before lunch.",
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
            sceneNarrative: "At 11:30, the unit breaks for a 90-minute lunch. Married Soldiers in base housing often head 5 minutes home to eat with family, while single Soldiers hit the DFAC or knock out quick errands at the Education Center, barbershop, or clinic.",
            mosFlavorByTrack: [
                .infantry: "Your squad washes up after the motor pool and heads to the DFAC hot line for lunch.",
                .medic: "You step away from the clinic for lunch and spend 20 minutes checking your continuing education credits.",
                .cyber: "You step outside away from the monitors for fresh air and grab lunch with teammates."
            ],
            iconType: .store,
            infoPopups: [
                ActivityInfoPopup(
                    id: "pop_midday_window",
                    triggerLabel: "Why a 90-Min Lunch?",
                    title: "Midday Break & On-Post Errands",
                    categoryTag: "DAILY RHYTHM",
                    keyStat: "90-Min Standard Break",
                    militaryPurpose: "Since the workday starts at 06:00, a longer lunch lets Soldiers rest, eat properly, and handle appointments without skipping duty.",
                    personalBenefit: "The bank, post office, tax-free PX, pharmacy, and Education Center are all 5 minutes apart on post.",
                    insiderTip: "Take 15 minutes during lunch once a month to check your LES on myPay so you catch any pay or leave errors right away."
                ),
                ActivityInfoPopup(
                    id: "pop_ed_center",
                    triggerLabel: "Base Education Center",
                    title: "Free College Counseling & CLEP Tests",
                    categoryTag: "EDUCATION BENEFIT",
                    keyStat: "$4,500/yr Free TA",
                    militaryPurpose: "Helps Soldiers work toward degrees and technical certifications while serving on active duty.",
                    personalBenefit: "CLEP and DSST tests are free at on-post Education Centers, letting you test out of general-ed college classes in a single afternoon.",
                    insiderTip: "Ask an Education Center counselor to pull your Joint Services Transcript (JST) early. Basic Training and AIT already count for college credit."
                )
            ],
            choices: [
                DayChoice(
                    id: "c5_ed_center",
                    title: "Grab lunch, then stop by the Education Center",
                    subtitle: "Check your Joint Services Transcript and sign up for a Tuition Assistance class.",
                    outcomeNarrative: "The counselor shows you that your Army training already covers 18 college credits. You enroll in one evening online class at $0 out of pocket without touching your GI Bill.",
                    fitnessDelta: 2,
                    camaraderieDelta: 2,
                    careerDelta: 16,
                    balanceDelta: 6
                ),
                DayChoice(
                    id: "c5_recharge_rest",
                    title: "Eat a quiet lunch and take 25 minutes to reset",
                    subtitle: "Call family back home and rest before the afternoon training block.",
                    outcomeNarrative: "A slower lunch and a quick call home clear your head for the afternoon. Taking care of your own downtime prevents burnout.",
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
            sceneNarrative: "Afternoons are for MOS skills, simulator lanes, and career prep. Units rotate through marksmanship trainers (EST), trauma lanes, or classroom instruction. Mid-afternoon, your Sergeant pulls you aside for monthly counseling to go over performance, fitness goals, and promotion steps.",
            mosFlavorByTrack: [
                .infantry: "Your squad runs EST marksmanship simulations and reviews land navigation map plotting.",
                .medic: "You run Tactical Combat Casualty Care (TCCC) drills on medical manikins with real-time feedback.",
                .cyber: "You work through a defensive network scenario and brief your team lead on findings."
            ],
            iconType: .leadership,
            infoPopups: [
                ActivityInfoPopup(
                    id: "pop_nco_mentorship",
                    triggerLabel: "What is NCO Counseling?",
                    title: "Monthly One-on-One Feedback",
                    categoryTag: "LEADERSHIP",
                    keyStat: "Monthly Check-In",
                    militaryPurpose: "Monthly developmental counseling gives junior Soldiers clear feedback and an actual plan toward promotion and schools.",
                    personalBenefit: "You know exactly what points, schools (like BLC), and tasks you need for your next rank instead of guessing.",
                    insiderTip: "Bring 2 or 3 written goals to counseling (like an ACFT target, a college class, or a badge school). Good NCOs go to bat for Soldiers who show initiative."
                ),
                ActivityInfoPopup(
                    id: "pop_tsp_wealth",
                    triggerLabel: "Pay & TSP Wealth Building",
                    title: "5% Government Match While Serving",
                    categoryTag: "RETIREMENT",
                    keyStat: "Up to 5% TSP Match",
                    militaryPurpose: "Financial stability reduces personal stress and keeps Soldiers focused on their job.",
                    personalBenefit: "With rent, meals, and healthcare covered, Soldiers who put 10–15% into Roth TSP early often finish one contract with solid savings and no debt.",
                    insiderTip: "Free financial counselors at Army Community Service (ACS) can walk you through TSP fund choices and budgets anytime."
                )
            ],
            choices: [
                DayChoice(
                    id: "c6_lead_brief",
                    title: "Volunteer to teach a 15-minute skill block to peers",
                    subtitle: "Walk the squad through a core MOS task and practice speaking in front of a group.",
                    outcomeNarrative: "Teaching forces you to know every step cold. Your Sergeant notes on your counseling form that you are ready for more leadership responsibility.",
                    fitnessDelta: 2,
                    camaraderieDelta: 10,
                    careerDelta: 16,
                    balanceDelta: 2
                ),
                DayChoice(
                    id: "c6_goal_map",
                    title: "Put together a 12-month promotion and cert plan",
                    subtitle: "Map out Army COOL exams, board prep, and TSP savings with your Sergeant.",
                    outcomeNarrative: "You walk out with a practical plan: aim for the E-5 board in 10 months, knock out a certification via Army COOL, and bump TSP up by 2%.",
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
            sceneNarrative: "At 17:00, Retreat plays over the post speakers as cars pull over briefly along the roads. After a short close-out formation for tomorrow's hit times, the workday wraps up. Soldiers change into civilian clothes to hit the gym, grab dinner off post, study, or relax.",
            mosFlavorByTrack: [
                .infantry: "Half the squad heads to the MWR gym for pickup basketball while others grab food off post.",
                .medic: "You change into civilian clothes and head out with friends for dinner.",
                .cyber: "You log off for the day and spend the evening lifting, relaxing, and catching up on personal plans."
            ],
            iconType: .nightLife,
            infoPopups: [
                ActivityInfoPopup(
                    id: "pop_off_duty",
                    triggerLabel: "Off-Duty Freedom & MWR",
                    title: "Your Evenings & Weekends",
                    categoryTag: "BASE LIFESTYLE",
                    keyStat: "30 Days Paid Leave/Yr",
                    militaryPurpose: "Down time between training cycles keeps morale steady and prevents burnout.",
                    personalBenefit: "When not in the field or deployed, evenings and weekends are yours, with free base gyms, MWR trips, and 30 days of paid leave every year.",
                    insiderTip: "Check post Outdoor Recreation on Fridays if you want cheap weekend rentals for kayaks, tents, or ski gear."
                ),
                ActivityInfoPopup(
                    id: "pop_life_after",
                    triggerLabel: "Preparing for Life After",
                    title: "Using Benefits While You Serve",
                    categoryTag: "AFTER SERVICE",
                    keyStat: "Long-Term Options",
                    militaryPurpose: "Supports education, certifications, and transition planning whether you stay for one contract or 20 years.",
                    personalBenefit: "Using TA, building TSP savings, and protecting your GI Bill while you are in leaves you with strong options when you eventually separate.",
                    insiderTip: "Starting good savings and college habits in your first year makes either staying in or getting out much easier."
                )
            ],
            choices: [
                DayChoice(
                    id: "c7_mwr_social",
                    title: "Hit the MWR gym and grab dinner with friends",
                    subtitle: "Play pickup basketball, check weekend BOSS trips, and fully clock out.",
                    outcomeNarrative: "You get a good pickup game in, grab dinner off post in civilian clothes, and sign up for a Saturday kayak trip through MWR.",
                    fitnessDelta: 8,
                    camaraderieDelta: 15,
                    careerDelta: 2,
                    balanceDelta: 16
                ),
                DayChoice(
                    id: "c7_college_study",
                    title: "Finish a college module using Army TA",
                    subtitle: "Knock out 90 minutes of coursework at the post library and turn in early.",
                    outcomeNarrative: "You wrap up your week's assignment at the quiet post library at $0 tuition cost and still get to bed by 21:30 for a full night's sleep.",
                    fitnessDelta: 4,
                    camaraderieDelta: 4,
                    careerDelta: 16,
                    balanceDelta: 14
                )
            ]
        )
    ]
}
