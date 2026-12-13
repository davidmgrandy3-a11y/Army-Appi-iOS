import Foundation

enum BenefitsAndLifeData {

    static let payGrades: [PayGradeOption] = [
        PayGradeOption(
            code: "E-1",
            title: "Private (Entry)",
            typicalYears: "< 1 yr",
            monthlyBasePay: 2407,
            monthlyBas: 477,
            monthlyBahSingle: 1380,
            monthlyBahDependents: 1790
        ),
        PayGradeOption(
            code: "E-2",
            title: "Private Second Class",
            typicalYears: "1–2 yrs",
            monthlyBasePay: 2698,
            monthlyBas: 477,
            monthlyBahSingle: 1480,
            monthlyBahDependents: 1920
        ),
        PayGradeOption(
            code: "E-3",
            title: "Private First Class",
            typicalYears: "1–2 yrs",
            monthlyBasePay: 2837,
            monthlyBas: 477,
            monthlyBahSingle: 1480,
            monthlyBahDependents: 1920
        ),
        PayGradeOption(
            code: "E-4",
            title: "Specialist / Corporal",
            typicalYears: "2–4 yrs",
            monthlyBasePay: 3303,
            monthlyBas: 477,
            monthlyBahSingle: 1560,
            monthlyBahDependents: 2010
        ),
        PayGradeOption(
            code: "E-5",
            title: "Sergeant",
            typicalYears: "4–6 yrs",
            monthlyBasePay: 3947,
            monthlyBas: 477,
            monthlyBahSingle: 1760,
            monthlyBahDependents: 2190
        ),
        PayGradeOption(
            code: "E-6",
            title: "Staff Sergeant",
            typicalYears: "6–10 yrs",
            monthlyBasePay: 4613,
            monthlyBas: 477,
            monthlyBahSingle: 1920,
            monthlyBahDependents: 2360
        ),
        PayGradeOption(
            code: "E-7",
            title: "Sergeant First Class",
            typicalYears: "10–14 yrs",
            monthlyBasePay: 5300,
            monthlyBas: 477,
            monthlyBahSingle: 2060,
            monthlyBahDependents: 2520
        ),
        PayGradeOption(
            code: "E-8",
            title: "Master Sgt / First Sgt",
            typicalYears: "14–18 yrs",
            monthlyBasePay: 6247,
            monthlyBas: 477,
            monthlyBahSingle: 2210,
            monthlyBahDependents: 2680
        ),
        PayGradeOption(
            code: "O-1",
            title: "Second Lieutenant",
            typicalYears: "< 2 yrs",
            monthlyBasePay: 4150,
            monthlyBas: 328,
            monthlyBahSingle: 1860,
            monthlyBahDependents: 2280,
            isOfficer: true
        ),
        PayGradeOption(
            code: "O-3",
            title: "Captain",
            typicalYears: "4–6 yrs",
            monthlyBasePay: 7079,
            monthlyBas: 328,
            monthlyBahSingle: 2280,
            monthlyBahDependents: 2690,
            isOfficer: true
        )
    ]

    static let benefits: [ArmyBenefit] = [
        ArmyBenefit(
            id: "base_pay",
            title: "Base Pay & Special Pays",
            shortBadge: "PAYROLL",
            category: .pay,
            headlineMetric: "1st & 15th Direct Deposit",
            summary: "Steady twice-monthly pay that goes up with rank, years in service, and annual pay raises. Extra pay is available for certain skills and duties.",
            eligibility: "All Active Duty Soldiers starting Day 1 of Basic Combat Training. Reserve and National Guard earn drill pay for weekend and annual training.",
            realWorldValue: "Because housing, meals, and medical care are covered separately, your base pay goes much further than the same dollar amount in a civilian paycheck.",
            keyHighlights: [
                "Paid on the 1st and 15th of every month by direct deposit.",
                "Automatic time-in-service pay bumps at 2, 4, 6, 8, and 10+ years.",
                "Special pay available for Airborne, Foreign Language, Aviation, Cyber, and combat zones.",
                "Enlistment bonuses can reach up to $50,000 for high-demand MOSs, alongside Student Loan Repayment options."
            ],
            proTip: "Look at Regular Military Compensation (RMC) instead of base pay alone. Tax-free housing and food allowances usually add 25% to 40% in equivalent civilian pay.",
            iconType: .pay
        ),
        ArmyBenefit(
            id: "bah_housing",
            title: "Basic Allowance for Housing (BAH)",
            shortBadge: "HOUSING",
            category: .family,
            headlineMetric: "$1,500–$3,200+/mo",
            summary: "A tax-free monthly housing allowance based on your duty station ZIP code, rank, and whether you have dependents. Junior single Soldiers live in barracks at no cost.",
            eligibility: "Soldiers with dependents, Senior Enlisted (usually E-6+), Officers, or E-4/E-5 approved to live off post. Junior single Soldiers are housed in barracks.",
            realWorldValue: "BAH is exempt from federal and state income taxes, so $2,000/month in BAH is roughly equal to $2,500–$2,700/month in pre-tax civilian wages.",
            keyHighlights: [
                "Updated every year to reflect local rent and utility rates near your post.",
                "Rate protection ensures your BAH will not go down while you remain at the same duty station.",
                "If your rent and utilities cost less than your BAH rate, you keep the extra cash.",
                "Overseas assignments use OHA (Overseas Housing Allowance) plus a utility stipend."
            ],
            proTip: "Renting below your BAH rate or using a VA Loan to buy near post is one of the easiest ways Soldiers build savings early.",
            iconType: .housing
        ),
        ArmyBenefit(
            id: "bas_food",
            title: "Basic Allowance for Subsistence (BAS)",
            shortBadge: "SUBSISTENCE",
            category: .pay,
            headlineMetric: "~$477/mo Enlisted",
            summary: "Monthly tax-free allowance meant to cover the Soldier's meals, or full access to on-post Dining Facilities (DFACs).",
            eligibility: "All Active Duty Soldiers after completing Initial Entry Training (BCT/AIT).",
            realWorldValue: "Single Soldiers in the barracks use their CAC meal card for three meals a day at the DFAC. Soldiers living off post receive BAS cash in their paycheck.",
            keyHighlights: [
                "Adjusted each January based on USDA food cost indexes.",
                "100% exempt from federal and state income tax.",
                "DFACs include hot lines, salad bars, protein options, and grab-and-go meals."
            ],
            proTip: "If your work shift regularly blocks you from reaching the DFAC during serving hours, ask your chain of command about filing for Separate Rations.",
            iconType: .food
        ),
        ArmyBenefit(
            id: "gi_bill",
            title: "Post-9/11 GI Bill (Chapter 33)",
            shortBadge: "CHAPTER 33",
            category: .education,
            headlineMetric: "36 Months Full Tuition",
            summary: "Pays up to 100% of in-state public college tuition and fees, plus a monthly housing stipend and $1,000/year for books after 36 months of active service.",
            eligibility: "100% benefit after 36 months of qualifying active duty (partial tiers start at 90 days). Honorable discharge required.",
            realWorldValue: "Depending on the school and location, four academic years of tuition, Yellow Ribbon matching, and housing stipends often total $100,000 to $250,000+.",
            keyHighlights: [
                "36 months of benefits equals four standard 9-month academic years.",
                "Includes a Monthly Housing Allowance (MHA) tied to the E-5 with dependents BAH rate for your school's ZIP code.",
                "Covers college degrees, trade schools, flight training, coding programs, and apprenticeships.",
                "Soldiers with 6+ years in service (and a 4-year extension) can transfer unused months to a spouse or children."
            ],
            proTip: "Use Army Tuition Assistance while you are still in to finish an Associate's or Bachelor's degree, and save your GI Bill for grad school or your family.",
            iconType: .education
        ),
        ArmyBenefit(
            id: "tuition_assistance",
            title: "Army Tuition Assistance & COOL",
            shortBadge: "ACTIVE DUTY",
            category: .education,
            headlineMetric: "$4,500/yr + Certs",
            summary: "Take college classes and earn civilian certifications (PMP, CompTIA Security+, EMT, FAA A&P, CDL) while on active duty without using your GI Bill.",
            eligibility: "Active Duty, National Guard, and Reserve Soldiers in good standing through ArmyIgnitED.",
            realWorldValue: "Lets you finish college credits or industry licenses debt-free during your first contract while saving 100% of your GI Bill.",
            keyHighlights: [
                "Pays up to $250 per semester hour, capped at 18 credit hours ($4,500) per fiscal year.",
                "Credentialing Assistance (CA) pays for civilian exam fees, prep courses, and licenses.",
                "CLEP and DSST tests are free at on-post Education Centers to earn credit by exam.",
                "Your Joint Services Transcript (JST) converts Basic Training and AIT into college credits."
            ],
            proTip: "Stop by your post Education Center during your first 6 months at your unit to have a counselor map your MOS training onto a degree plan.",
            iconType: .certification
        ),
        ArmyBenefit(
            id: "tricare_health",
            title: "TRICARE Medical, Dental & Vision",
            shortBadge: "HEALTHCARE",
            category: .healthcare,
            headlineMetric: "$0/mo Active Duty",
            summary: "Full medical, surgical, mental health, prescription, and dental coverage for Active Duty Soldiers at $0 out of pocket, plus low-cost coverage for families.",
            eligibility: "Included for all Active Duty Soldiers. Spouses and children enroll in TRICARE Prime ($0/mo premium) or TRICARE Select.",
            realWorldValue: "Comparable civilian family health insurance averages $15,000 to $24,000/year in premiums and deductibles.",
            keyHighlights: [
                "$0 monthly premiums, $0 copays, and $0 deductibles for Active Duty Soldiers.",
                "Maternity, labor and delivery, and pediatric care for dependents covered under TRICARE Prime.",
                "On-post pharmacies fill covered prescriptions at no charge.",
                "Covers physical therapy, behavioral health care, and annual vision exams."
            ],
            proTip: "Get every training injury or medical issue documented in your military medical record. It gets you treated now and protects future VA claims.",
            iconType: .healthcare
        ),
        ArmyBenefit(
            id: "brs_retirement",
            title: "Blended Retirement (BRS) & TSP",
            shortBadge: "BRS / TSP",
            category: .retirement,
            headlineMetric: "5% Match + Pension",
            summary: "Even if you serve a single 4-year contract, you keep a portable Thrift Savings Plan (TSP) with up to 5% government matching. Serving 20+ years also adds a lifetime pension.",
            eligibility: "All new Soldiers are enrolled in BRS. You get a 1% automatic contribution at 60 days, and up to 4% extra matching starting after 2 years.",
            realWorldValue: "You leave with real retirement savings even after one enlistment, while 20-year retirees begin collecting a monthly pension right after retirement.",
            keyHighlights: [
                "TSP has some of the lowest management fees anywhere (around 0.04%).",
                "Putting in 5% of your base pay unlocks the full 5% government match.",
                "At 20 years, retirees receive 40% of their high-3 base pay for life immediately upon retiring.",
                "Eligible Soldiers can receive a mid-career Continuation Pay bonus between 8 and 12 years."
            ],
            proTip: "Consider putting contributions into Roth TSP early in your career while your tax bracket is low so qualified retirement withdrawals are tax-free.",
            iconType: .retirement
        ),
        ArmyBenefit(
            id: "paid_leave",
            title: "30 Days Paid Leave & Parental Leave",
            shortBadge: "LEAVE",
            category: .family,
            headlineMetric: "30 Days/Yr + 12 Wks",
            summary: "Every Soldier earns 2.5 days of paid leave per month (30 days a year) starting Day 1, along with 12 weeks of paid parental leave and federal holidays.",
            eligibility: "Accrues from Day 1 of Active Duty. Up to 60 days can roll over from year to year.",
            realWorldValue: "More than double typical entry-level civilian PTO, and most garrison units also grant 4-day passes on federal holiday weekends.",
            keyHighlights: [
                "30 paid leave days earned every year regardless of rank.",
                "12 weeks of paid parental leave for birth, adoption, or foster placement.",
                "Most federal holidays include a training holiday (DONSA), creating 4-day weekends.",
                "Saved leave can be taken as paid Terminal Leave at the end of your contract."
            ],
            proTip: "Keep in mind that chargeable leave counts weekends if they sit between your start and end dates, so plan leave dates carefully around 4-day passes.",
            iconType: .leave
        ),
        ArmyBenefit(
            id: "sgli_scra",
            title: "SGLI Insurance & SCRA Protections",
            shortBadge: "PROTECTIONS",
            category: .pay,
            headlineMetric: "$500K Life + 6% APR Cap",
            summary: "Low-cost $500,000 life insurance plus federal protections under the Servicemembers Civil Relief Act (SCRA) capping pre-service loan interest at 6%.",
            eligibility: "Active Duty Soldiers. SCRA covers loans, leases, and credit cards opened before entering active duty.",
            realWorldValue: "Lowers interest on prior car or student loans and lets you end apartment or auto leases without penalty when you get PCS or deployment orders.",
            keyHighlights: [
                "SGLI provides up to $500,000 in life insurance for about $31/month regardless of your MOS.",
                "SCRA caps interest at 6% on pre-service mortgages, auto loans, and credit cards.",
                "Military Lending Act (MLA) caps active-duty consumer loan rates at 36% MAPR.",
                "Free on-post Legal Assistance (JAG) for wills, powers of attorney, and lease questions."
            ],
            proTip: "Send a copy of your Active Duty orders to any pre-service lenders right away to request your 6% SCRA rate reduction.",
            iconType: .shield
        ),
        ArmyBenefit(
            id: "mwr_space_a",
            title: "MWR Recreation & Space-A Travel",
            shortBadge: "BASE PERKS",
            category: .family,
            headlineMetric: "Free Gyms & Flights",
            summary: "Free base fitness centers, low-cost outdoor equipment rentals, military resorts, and Space-Available military flights.",
            eligibility: "Active Duty Soldiers, dependents, Reserve/Guard, and military retirees.",
            realWorldValue: "Easily saves $1,500 to $4,000+ a year on gym memberships, gear rentals, theme park tickets, and travel.",
            keyHighlights: [
                "Free access to multiple gyms, pools, and intramural sports on every installation.",
                "Space-A flights allow Soldiers and families to fly on open seats aboard military aircraft for minimal fees.",
                "Armed Forces Recreation Centers (Shades of Green in Florida, Hale Koa in Hawaii, Edelweiss in Germany).",
                "Free National Parks 'America the Beautiful' Military Pass."
            ],
            proTip: "Check your post's Leisure Travel Services (LTS) office before paying full price for theme parks, concerts, or ski passes.",
            iconType: .travel
        )
    ]

    static let housingOptions: [HousingOption] = [
        HousingOption(
            id: "barracks",
            title: "Single Barracks",
            whoLivesHere: "Single junior enlisted Soldiers (E-1 to E-5 depending on installation).",
            outOfPocketCost: "$0 Rent · $0 Utilities",
            livingSpace: "Typical 1+1 suite: private furnished bedroom with a shared kitchenette and bathroom with one suitemate.",
            highlights: [
                "No rent, electric, water, or maintenance bills, making it easy to save money fast.",
                "Short walk to PT fields, the DFAC, gyms, and company headquarters.",
                "Easy to meet other Soldiers in your unit and join BOSS (Single Soldiers) events."
            ],
            tradeoffs: [
                "Regular room inspections by NCO leadership.",
                "Shared common area/bathroom and installation visitor hours.",
                "No BAH cash payout since housing is provided directly."
            ]
        ),
        HousingOption(
            id: "on_post_family",
            title: "On-Base Family Home",
            whoLivesHere: "Married Soldiers or single parents with dependents.",
            outOfPocketCost: "Equals BAH · Utilities Included",
            livingSpace: "2-to-4 bedroom townhomes or single-family houses inside gated base neighborhoods.",
            highlights: [
                "5–10 minute commute to work, with many Soldiers coming home for lunch.",
                "Utilities and 24/7 maintenance are usually included at no extra cost.",
                "Playgrounds, on-post schools, and neighbors who understand military schedules."
            ],
            tradeoffs: [
                "Your full BAH goes directly to the housing company (no leftover cash pocketed).",
                "Waitlists can happen at larger posts depending on rank and bedroom count.",
                "Neighborhood rules apply to yards, parking, and pets."
            ]
        ),
        HousingOption(
            id: "off_post",
            title: "Off-Base (BAH)",
            whoLivesHere: "Married Soldiers, Officers, Senior Enlisted (E-6+), or single E-4/E-5 with approval.",
            outOfPocketCost: "Use Tax-Free BAH to Rent or Buy",
            livingSpace: "Any apartment, townhome, or house in the civilian towns around post.",
            highlights: [
                "Full privacy away from work after duty hours.",
                "Keep any leftover BAH if you rent below your rate, or put it toward a mortgage with a VA Loan.",
                "Full choice of school district, neighborhood, and pet setup."
            ],
            tradeoffs: [
                "Morning gate traffic before 06:00 PT and 09:00 work call.",
                "You handle your own utility bills, yard work, and civilian landlord/home repairs.",
                "Requires security deposits or closing steps when moving between duty stations."
            ]
        )
    ]

    static let baseFacilities: [BaseFacility] = [
        BaseFacility(
            id: "commissary_px",
            title: "Commissary & Post Exchange (PX)",
            tag: "TAX-FREE SHOPPING",
            costSummary: "20–25% Avg Grocery Savings",
            shortSummary: "On-post grocery store selling food at cost (plus a 5% surcharge) and a tax-free department store for electronics, clothes, and gear.",
            detailedOverview: "Most U.S. Army posts operate like a small town with their own supermarket (Commissary), department store (PX/AAFES), gas stations (Shoppette), barbershops, and food courts without state or local sales tax.",
            whatToExpect: [
                "Commissary prices typically beat off-post grocery stores by 20–25%.",
                "The PX sells tax-free laptops, TVs, athletic gear, and uniforms with price matching.",
                "Shoppettes open early and stay open late for gas, coffee, and quick snacks.",
                "Military Star Card offers gas discounts and uniform financing."
            ],
            insiderTip: "Commissary baggers work for tips only (they are not paid hourly), so keep a few dollars cash handy if you use bagging service.",
            iconType: .store
        ),
        BaseFacility(
            id: "mwr_rec",
            title: "MWR Gyms, Pools & Outdoor Rec",
            tag: "FITNESS & GEAR",
            costSummary: "$0 Gym · Low-Cost Rentals",
            shortSummary: "Base fitness centers, intramural sports leagues, pools, bowling alleys, and low-cost outdoor equipment rentals.",
            detailedOverview: "Family and Morale, Welfare and Recreation (FMWR) puts installation funds back into facilities for Soldiers and families. Larger posts have multiple gyms, lap pools, golf courses, and Auto Skills centers with car lifts.",
            whatToExpect: [
                "Free access to turf fields, Olympic lifting racks, and group fitness classes.",
                "Outdoor Recreation rents kayaks, campers, skis, tents, and bikes cheaply.",
                "Auto Skills Centers rent lift bays and tools so you can do your own oil changes or brake jobs.",
                "BOSS (Better Opportunities for Single Soldiers) organizes discounted weekend trips."
            ],
            insiderTip: "If you work on your own car, the on-post Auto Skills Center has mechanics on staff who can walk you through repairs for a few dollars an hour.",
            iconType: .recreation
        ),
        BaseFacility(
            id: "medical_cdc",
            title: "Hospitals, Clinics & Childcare (CDC)",
            tag: "HEALTH & FAMILY",
            costSummary: "$0 Care · Sliding-Scale Childcare",
            shortSummary: "Military hospitals, unit Troop Medical Clinics, free pharmacies, and accredited Child Development Centers.",
            detailedOverview: "Healthcare and family services are built right into base life. Soldiers use Troop Medical Clinics (TMCs) or Battalion Aid Stations for sick call and rehab, while families use main post hospitals, OB/GYN, pediatrics, and childcare.",
            whatToExpect: [
                "Child Development Centers (CDCs) set fees based on total family income, usually well below civilian daycare rates.",
                "On-post pharmacies fill covered prescriptions at $0 copay.",
                "Holistic Health and Fitness (H2F) teams put physical therapists, dietitians, and strength coaches directly in units.",
                "Army Community Service (ACS) provides free financial counseling, spouse job help, and relocation loan closets."
            ],
            insiderTip: "Put your family on the MilitaryChildCare.com waitlist as soon as you receive PCS orders, since CDC spots fill up fast.",
            iconType: .healthcare
        ),
        BaseFacility(
            id: "pcs_community",
            title: "PCS Moves, Gates & Base Culture",
            tag: "POST LIFE",
            costSummary: "Army-Paid Relocations",
            shortSummary: "What security gates, moving every 2–4 years (PCS), Reveille/Retreat bugle calls, and base life feel like day to day.",
            detailedOverview: "Every 2 to 4 years, most Soldiers do a Permanent Change of Station (PCS) to a new base in the U.S. or overseas in Germany, Italy, South Korea, or Japan. The Army pays professional movers to pack and ship your household goods, or pays you to move yourself (PPM).",
            whatToExpect: [
                "Security gates check CAC IDs or visitor passes, keeping post neighborhoods quiet and safe.",
                "At 17:00 (Retreat), bugle music plays over post speakers. Cars stop and uniformed Soldiers pause to salute.",
                "Soldier & Family Readiness Groups (SFRGs) help families stay informed during field training and deployments.",
                "Unit Chaplains offer 100% confidential counseling to any Soldier regardless of religious beliefs."
            ],
            insiderTip: "Before movers pack for a PCS, take quick photos of high-value items and carry orders, birth certificates, and medical folders in your own vehicle.",
            iconType: .community
        )
    ]

    static let transitionMilestones: [TransitionMilestone] = [
        TransitionMilestone(
            id: "m_18",
            timelineLabel: "18 MONTHS OUT",
            title: "Start TAP & Plan Your Next Step",
            summary: "Begin the Transition Assistance Program (TAP) early. It is required by law and gives you paid duty time to prepare.",
            whyItMatters: "Waiting until the final 90 days causes unnecessary stress. Starting at 18 months gives you time to take classes, earn Army COOL certs, and build savings.",
            actionItems: [
                "Complete TAP initial counseling and pick a track (Employment, Higher Ed, Vocational, or Entrepreneurship).",
                "Download your Joint Services Transcript (JST) and save copies of all training certificates.",
                "Build a 3–6 month savings cushion for your move."
            ]
        ),
        TransitionMilestone(
            id: "m_12",
            timelineLabel: "12 MONTHS OUT",
            title: "Apply for DoD SkillBridge Internships",
            summary: "Spend up to your last 180 days on Active Duty doing a civilian internship while still getting full Army pay and BAH.",
            whyItMatters: "SkillBridge lets you test a civilian job and build employer contacts before your contract ends. Many companies hire SkillBridge interns full time.",
            actionItems: [
                "Search approved companies on the DoD SkillBridge site and request commander approval early.",
                "Rewrite your military bullets into plain civilian terms (team size, budget, equipment value, safety record).",
                "Claim your free 1-year LinkedIn Premium Military subscription."
            ]
        ),
        TransitionMilestone(
            id: "m_6",
            timelineLabel: "180–90 DAYS OUT",
            title: "File VA BDD Claim (Benefits Delivery at Discharge)",
            summary: "Submit your VA disability claim between 180 and 90 days before separation so your exams happen before you get out.",
            whyItMatters: "Filing in the BDD window speeds up VA processing compared to waiting until after your separation date.",
            actionItems: [
                "Request a full copy of your Service Treatment Record (STR) from the post hospital.",
                "Work with a free accredited Veterans Service Officer (VSO) such as DAV, VFW, or American Legion.",
                "Review TAMP (Transitional Assistance Management Program) or civilian health plan timelines."
            ]
        ),
        TransitionMilestone(
            id: "m_2",
            timelineLabel: "60–1 DAY OUT",
            title: "Out-Processing, Terminal Leave & DD-214",
            summary: "Clear post, schedule your final Army-paid move, and use saved leave days to start civilian life while still on payroll.",
            whyItMatters: "Your DD-214 is the main document required for the GI Bill, VA Home Loan, VA Healthcare, and federal hiring preference.",
            actionItems: [
                "Check every award, school, and date on your draft DD-214 carefully before signing.",
                "Schedule your final government-paid move (valid up to 1 year after separation).",
                "Pull your GI Bill Certificate of Eligibility (COE) if starting school right away."
            ]
        ),
        TransitionMilestone(
            id: "m_post",
            timelineLabel: "POST-SERVICE",
            title: "Start Civilian Life & Keep Your Network",
            summary: "Move into college, skilled trades, corporate work, or federal jobs while keeping your earned veteran benefits.",
            whyItMatters: "Many veterans miss the daily camaraderie of a unit more than anything else. Staying connected with veteran groups makes the adjustment easier.",
            actionItems: [
                "Enroll in VA Healthcare and look up Student Veterans of America (SVA) if attending college.",
                "Check out groups like Team RWB, Team Rubicon, or local veteran chapters.",
                "Keep your DD-214 backed up safely in county records and secure cloud storage."
            ]
        )
    ]

    static let veteranBenefits: [VeteranBenefit] = [
        VeteranBenefit(
            id: "vet_gi_bill",
            title: "Post-9/11 GI Bill & Yellow Ribbon",
            headlineValue: "Tuition + Monthly Housing",
            shortSummary: "Paid college, trade school, or graduate school plus a monthly tax-free housing stipend while enrolled.",
            eligibility: "90+ days qualifying Active Duty (100% tier at 36 months) with Honorable discharge.",
            details: [
                "Pays 100% of public in-state tuition and fees directly to the school.",
                "Yellow Ribbon Program helps cover tuition above the cap at participating private colleges.",
                "Monthly Housing Allowance (MHA) is paid to you based on your campus ZIP code.",
                "Under the Forever GI Bill, benefits do not expire if you left service on or after Jan 1, 2013."
            ],
            proTip: "Taking at least one in-person class per term qualifies you for the full local campus MHA rate rather than the lower online-only rate.",
            iconType: .education
        ),
        VeteranBenefit(
            id: "vet_va_loan",
            title: "VA Home Loan Guaranty",
            headlineValue: "$0 Down · No PMI",
            shortSummary: "Buy a primary home with $0 down payment, no private mortgage insurance, and competitive rates. Reusable for life.",
            eligibility: "Active Duty (90+ days) and Veterans meeting service length and discharge requirements.",
            details: [
                "Removes the 10–20% down payment hurdle for home buyers.",
                "No monthly PMI saves roughly $150–$400/month compared to many conventional loans.",
                "The VA Funding Fee is waived for veterans with a 10% or higher VA disability rating.",
                "You can reuse the VA Loan benefit multiple times over your life."
            ],
            proTip: "Compare quotes from 2 or 3 VA lenders (such as military credit unions and brokers) since rates and fees vary.",
            iconType: .homeLoan
        ),
        VeteranBenefit(
            id: "vet_va_health",
            title: "VA Healthcare & Compensation",
            headlineValue: "Tax-Free Support & Care",
            shortSummary: "Access to VA medical centers, mental health care, and tax-free monthly disability compensation for service-connected conditions.",
            eligibility: "Eligible veterans with Honorable/General discharge; ratings range from 0% to 100%.",
            details: [
                "Monthly VA disability payments are exempt from federal and state income tax.",
                "Priority Group 1 veterans (50%+ rating) get full VA medical care with $0 copays.",
                "VR&E (Chapter 31) helps eligible disabled veterans with training, college, and job placement.",
                "Many states offer extra perks like property tax reductions, license plates, and state tuition waivers."
            ],
            proTip: "Do not pay private companies to file your first VA claim. Accredited VSOs (DAV, VFW, County VSOs) file claims for free.",
            iconType: .healthcare
        ),
        VeteranBenefit(
            id: "vet_hiring",
            title: "Federal Preference & Clearance Value",
            headlineValue: "5–10 Pt Hiring Edge",
            shortSummary: "Hiring points on federal jobs, veteran hiring programs at major employers, and demand for active security clearances.",
            eligibility: "Eligible veterans; clearance roles apply to Soldiers who held Secret or Top Secret/SCI clearances.",
            details: [
                "5-point and 10-point Veterans' Preference on USAJOBS federal civil service applications.",
                "Active Top Secret / SCI clearances are sought after in defense, aerospace, cyber, and intelligence.",
                "Large employers run dedicated veteran hiring and leadership programs.",
                "Active military time can often be bought back toward a federal FERS retirement pension."
            ],
            proTip: "Line up cleared interviews 3–6 months before ETS while your clearance is still active, since reactivating an expired one takes longer.",
            iconType: .career
        )
    ]

    static let careerTranslations: [CareerTranslation] = [
        CareerTranslation(
            mosCode: "11B",
            armyTitle: "Infantryman / Team Leader",
            civilianRoles: [
                "Operations Manager",
                "Corporate Security & Crisis Manager",
                "Emergency Management Coordinator",
                "Law Enforcement / Federal Agent",
                "Project Manager (PMP)"
            ],
            credentialsEarned: ["Project Management (PMP)", "OSHA Safety", "Emergency Management"],
            salaryContext: "Leading teams under pressure, tracking high-value gear, and running training schedules carry straight over into operations and management.",
            translationTip: "Instead of 'led fire team on patrols,' write 'Supervised 4–9 personnel in high-stress operations; maintained 100% accountability of $1.2M in equipment.'"
        ),
        CareerTranslation(
            mosCode: "68W",
            armyTitle: "Combat Medic Specialist",
            civilianRoles: [
                "Emergency Medical Technician (EMT) / Paramedic",
                "Emergency Room Technician",
                "Registered Nurse (via GI Bill bridge)",
                "Physician Assistant (PA-C)",
                "Clinical Operations Coordinator"
            ],
            credentialsEarned: ["NREMT Certification (earned in AIT)", "BLS / ACLS", "TCCC Trauma"],
            salaryContext: "68W Soldiers finish AIT already holding National Registry EMT certification, giving a direct path into EMS, ER tech jobs, or nursing school.",
            translationTip: "Highlight patient triage numbers, electronic medical records experience, supply tracking, and calm emergency care."
        ),
        CareerTranslation(
            mosCode: "17C",
            armyTitle: "Cyber Operations Specialist",
            civilianRoles: [
                "Cybersecurity Analyst / SOC Engineer",
                "Penetration Tester",
                "Cloud Security Architect",
                "Threat Intelligence Analyst",
                "Federal Cyber Defense Specialist"
            ],
            credentialsEarned: ["CompTIA Security+", "CEH / GIAC", "Top Secret / SCI Clearance"],
            salaryContext: "Hands-on enterprise network defense paired with an active Top Secret/SCI clearance is in high demand across civilian tech and defense.",
            translationTip: "Use Army COOL to add 2 or 3 industry certs (Security+, CySA+, AWS Security) before your ETS date."
        ),
        CareerTranslation(
            mosCode: "92Y",
            armyTitle: "Unit Supply Specialist",
            civilianRoles: [
                "Supply Chain & Logistics Analyst",
                "Warehouse Operations Manager",
                "Procurement & Inventory Specialist",
                "ERP Systems Coordinator (SAP/GCSS)"
            ],
            credentialsEarned: ["Lean Six Sigma Green Belt", "APICS CPIM", "SAP Logistics Experience"],
            salaryContext: "Supply specialists track millions in unit property using SAP-based GCSS-Army, matching the software used in corporate logistics.",
            translationTip: "List the total dollar value of inventory managed, audit accuracy rates, and ERP software experience."
        ),
        CareerTranslation(
            mosCode: "15T",
            armyTitle: "UH-60 Helicopter Repairer",
            civilianRoles: [
                "FAA Airframe & Powerplant (A&P) Mechanic",
                "Aerospace Quality Assurance Inspector",
                "Flight Line Maintenance Supervisor",
                "Defense Aviation Field Technician"
            ],
            credentialsEarned: ["FAA A&P License (via Army COOL)", "Avionics Diagnostics"],
            salaryContext: "Military aircraft mechanics are recruited heavily by airlines, aerospace manufacturers (Sikorsky, Boeing, Lockheed), and medevac fleets.",
            translationTip: "Keep detailed logs of every maintenance hour so you can test for your FAA A&P license before separating."
        ),
        CareerTranslation(
            mosCode: "35F",
            armyTitle: "Intelligence Analyst",
            civilianRoles: [
                "Business Intelligence & Data Analyst",
                "Geopolitical Risk Consultant",
                "Fraud & Financial Crimes Investigator",
                "Defense Intelligence Contractor"
            ],
            credentialsEarned: ["Top Secret / SCI Clearance", "GIS / Data Analytics", "Executive Briefing"],
            salaryContext: "Turning messy reports into short, clear briefings on tight deadlines translates directly into data analytics, finance, and intelligence roles.",
            translationTip: "Focus on the analytical tools you used and how your briefings helped commanders make decisions."
        )
    ]
}
