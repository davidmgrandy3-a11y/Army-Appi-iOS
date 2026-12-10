import Foundation

enum BenefitsAndLifeData {

    static let payGrades: [PayGradeOption] = [
        PayGradeOption(
            code: "E-1",
            title: "Private (Entry)",
            typicalYears: "< 1 yr",
            monthlyBasePay: 2319,
            monthlyBas: 466,
            monthlyBahSingle: 1380,
            monthlyBahDependents: 1790
        ),
        PayGradeOption(
            code: "E-2",
            title: "Private Second Class",
            typicalYears: "1–2 yrs",
            monthlyBasePay: 2697,
            monthlyBas: 466,
            monthlyBahSingle: 1480,
            monthlyBahDependents: 1920
        ),
        PayGradeOption(
            code: "E-3",
            title: "Private First Class",
            typicalYears: "1–2 yrs",
            monthlyBasePay: 2733,
            monthlyBas: 466,
            monthlyBahSingle: 1480,
            monthlyBahDependents: 1920
        ),
        PayGradeOption(
            code: "E-4",
            title: "Specialist / Corporal",
            typicalYears: "2–4 yrs",
            monthlyBasePay: 3098,
            monthlyBas: 466,
            monthlyBahSingle: 1560,
            monthlyBahDependents: 2010
        ),
        PayGradeOption(
            code: "E-5",
            title: "Sergeant (NCO)",
            typicalYears: "4–6 yrs",
            monthlyBasePay: 3592,
            monthlyBas: 466,
            monthlyBahSingle: 1760,
            monthlyBahDependents: 2190
        ),
        PayGradeOption(
            code: "E-6",
            title: "Staff Sergeant",
            typicalYears: "6–10 yrs",
            monthlyBasePay: 4215,
            monthlyBas: 466,
            monthlyBahSingle: 1920,
            monthlyBahDependents: 2360
        ),
        PayGradeOption(
            code: "O-1",
            title: "Second Lieutenant",
            typicalYears: "< 2 yrs",
            monthlyBasePay: 4000,
            monthlyBas: 321,
            monthlyBahSingle: 1860,
            monthlyBahDependents: 2280,
            isOfficer: true
        ),
        PayGradeOption(
            code: "O-3",
            title: "Captain",
            typicalYears: "4–6 yrs",
            monthlyBasePay: 6820,
            monthlyBas: 321,
            monthlyBahSingle: 2280,
            monthlyBahDependents: 2690,
            isOfficer: true
        )
    ]

    static let benefits: [ArmyBenefit] = [
        ArmyBenefit(
            id: "base_pay",
            title: "Base Pay & Special Pays",
            shortBadge: "BI-MONTHLY SALARY",
            category: .pay,
            headlineMetric: "Guaranteed Raises",
            summary: "Predictable twice-monthly salary that increases automatically with promotions, time-in-service, and annual congressional raises—plus bonuses for specialized skills.",
            eligibility: "All Active Duty Soldiers from Day 1 of Basic Combat Training. Reserve/Guard earn drill pay for weekend and annual training.",
            realWorldValue: "Because housing, meals, and healthcare are covered separately, your taxable base pay has dramatically higher take-home purchasing power than an identical civilian salary.",
            keyHighlights: [
                "Paid reliably on the 1st and 15th of every month via direct deposit.",
                "Automatic longevity pay bumps at 2, 4, 6, 8, and 10+ years of service.",
                "Special pays available for Airborne, Foreign Language, Aviation, Cyber, and Combat zones.",
                "Enlistment bonuses can reach up to $50,000 for high-demand MOS specialties. As well as Student Loan Repayment Programs"
            ],
            proTip: "Compare 'Regular Military Compensation (RMC)' rather than base pay alone—tax-free allowances often add 25–40% in equivalent civilian earnings.",
            iconType: .pay
        ),
        ArmyBenefit(
            id: "bah_housing",
            title: "Basic Allowance for Housing (BAH)",
            shortBadge: "100% TAX-FREE",
            category: .family,
            headlineMetric: "$1,500–$3,200+/mo",
            summary: "Tax-free monthly housing stipend adjusted to local ZIP code rent prices, rank, and dependency status—or zero-cost on-base barracks/housing.",
            eligibility: "Soldiers with dependents, Senior Enlisted (typically E-6+), Officers, or E-4/E-5 approved to live off-post. Junior single Soldiers live rent-free in barracks.",
            realWorldValue: "Because BAH is exempt from federal and state income tax, $2,000/month in BAH equals roughly $2,500–$2,700/month in pre-tax civilian wages.",
            keyHighlights: [
                "Recalculated annually to track local rental and utility costs near your duty station.",
                "Rate protection guarantees your BAH won't drop while assigned to the same station.",
                "If your rent + utilities are less than your BAH, you keep the difference.",
                "Overseas stations provide OHA (Overseas Housing Allowance) plus utility stipends."
            ],
            proTip: "Many Soldiers build wealth early by finding modest housing below their BAH rate or using a VA Loan to buy a home and apply BAH toward equity.",
            iconType: .housing
        ),
        ArmyBenefit(
            id: "bas_food",
            title: "Basic Allowance for Subsistence (BAS)",
            shortBadge: "TAX-FREE FOOD",
            category: .pay,
            headlineMetric: "~$466/mo Enlisted",
            summary: "Monthly tax-free allowance designed to offset the Soldier's personal meal expenses—or full meal-card access to base Dining Facilities (DFACs).",
            eligibility: "All Active Duty Soldiers after completing Initial Entry Training (BCT/AIT).",
            realWorldValue: "Single Soldiers living in barracks use their Common Access Card (meal entitlement) for 3 balanced hot meals daily at DFACs; off-post Soldiers receive BAS directly in their paycheck.",
            keyHighlights: [
                "Adjusted every January based on USDA food cost indexes.",
                "100% exempt from federal and state income taxes.",
                "DFACs offer protein bars, hot lines, salad bars, and grab-and-go options."
            ],
            proTip: "Single Soldiers in barracks who have shift schedules that prevent DFAC access can sometimes request Separate Rations to receive BAS cash instead.",
            iconType: .food
        ),
        ArmyBenefit(
            id: "gi_bill",
            title: "Post-9/11 GI Bill (Chapter 33)",
            shortBadge: "EDUCATION POWERHOUSE",
            category: .education,
            headlineMetric: "36 Months Full Tuition",
            summary: "Covers 100% of in-state public university tuition & fees, plus a monthly housing stipend and $1,000/year book allowance after 36 months of active service.",
            eligibility: "Full 100% tier after 36 months of qualifying active duty (partial tiers start after 90 days). Honorable discharge required.",
            realWorldValue: "Often worth $100,000 to $250,000+ when combining four academic years of tuition, Yellow Ribbon private-school matching, and monthly housing checks.",
            keyHighlights: [
                "36 months of benefits covers 4 full academic years (9 months/year).",
                "Pays a Monthly Housing Allowance (MHA) equal to an E-5 with dependents in your school's ZIP code.",
                "Can be used for degrees, trade schools, flight training, coding bootcamps, or apprenticeships.",
                "Career Soldiers (6+ yrs with 4-yr commitment) can transfer unused months to a spouse or children."
            ],
            proTip: "Use Army Tuition Assistance while serving to knock out your Associate's or Bachelor's, then save your Post-9/11 GI Bill for a Master's, Law, or Medical degree—or pass it to your kids!",
            iconType: .education
        ),
        ArmyBenefit(
            id: "tuition_assistance",
            title: "Army Tuition Assistance & COOL",
            shortBadge: "WHILE SERVING",
            category: .education,
            headlineMetric: "$4,500/yr + Certs",
            summary: "Earn college credits and industry certifications (PMP, CompTIA Security+, EMT, FAA A&P, CDL) while on Active Duty without touching your GI Bill.",
            eligibility: "Active Duty, National Guard, and Reserve Soldiers in good standing via ArmyIgnitED.",
            realWorldValue: "Graduating debt-free during a single 4-year enlistment while saving 100% of your GI Bill for later.",
            keyHighlights: [
                "Up to $250 per semester hour (up to 18 credit hours / $4,500 per fiscal year).",
                "Army Credentialing Assistance (CA) funds civilian exams, study materials, and licenses.",
                "CLEP & DSST exams are free at base Education Centers to test out of intro courses.",
                "Joint Services Transcript (JST) converts Army training into accredited college credit."
            ],
            proTip: "Visit your base Education Center during your first 6 months at your unit—counselors map your MOS training directly to degree credits.",
            iconType: .certification
        ),
        ArmyBenefit(
            id: "tricare_health",
            title: "TRICARE Medical, Dental & Vision",
            shortBadge: "$0 DEDUCTIBLE",
            category: .healthcare,
            headlineMetric: "$0/mo Active Duty",
            summary: "Comprehensive medical, surgical, mental health, prescription, and dental care for Active Duty Soldiers at zero out-of-pocket cost—and deeply subsidized coverage for families.",
            eligibility: "100% covered for Active Duty Soldiers; spouses and children enroll in TRICARE Prime ($0/mo premium) or TRICARE Select.",
            realWorldValue: "Equivalent civilian employer family health plans average $15,000–$24,000/year in premiums and deductibles—all virtually eliminated.",
            keyHighlights: [
                "$0 monthly premiums, $0 copays, and $0 deductibles for Active Duty Soldiers.",
                "Maternity care, hospital delivery, and pediatric care for dependents covered under TRICARE Prime.",
                "On-post pharmacies fill generic and covered prescriptions for free.",
                "Includes physical therapy, behavioral health counseling, and annual vision exams."
            ],
            proTip: "Always document every training injury or medical visit in your service medical record—it ensures top care now and protects future VA benefits.",
            iconType: .healthcare
        ),
        ArmyBenefit(
            id: "brs_retirement",
            title: "Blended Retirement (BRS) & TSP",
            shortBadge: "5% AUTO MATCH",
            category: .retirement,
            headlineMetric: "5% Match + Pension",
            summary: "Modern hybrid retirement: even if you serve just one 4-year contract, you keep a portable Thrift Savings Plan (401k-style) with up to 5% Army matching—plus a lifetime pension at 20 years.",
            eligibility: "All new Soldiers automatically enrolled in BRS; 1% automatic contribution starts at 60 days, up to 4% additional match starts after 2 years.",
            realWorldValue: "85% of Soldiers leave with portable retirement savings (unlike the old all-or-nothing 20-year system), while 20-year retirees earn a lifetime inflation-adjusted pension starting immediately upon retirement.",
            keyHighlights: [
                "Thrift Savings Plan (TSP) features some of the lowest expense ratios in the world (~0.04%).",
                "Contribute 5% of base pay to unlock the full 5% government match—free money.",
                "20-year retirees receive 40% of high-3 base pay for life immediately (no waiting until age 65!).",
                "Mid-career Continuation Pay bonus offered between 8 and 12 years of service."
            ],
            proTip: "Select Roth TSP early in your career while your tax bracket is low—qualified withdrawals in retirement are 100% tax-free.",
            iconType: .retirement
        ),
        ArmyBenefit(
            id: "paid_leave",
            title: "30 Days Paid Leave & Parental Leave",
            shortBadge: "TIME OFF",
            category: .family,
            headlineMetric: "30 Days/Yr + 12 Wks",
            summary: "Every Soldier—from brand-new E-1 Private to General—earns 2.5 days of paid vacation per month (30 days/year), plus 12 weeks of paid parental leave and federal holidays.",
            eligibility: "Accrued from Day 1 of Active Duty. Up to 60 days can carry over year-to-year.",
            realWorldValue: "Far exceeds entry-level civilian PTO (typically 10–15 days), plus most units grant 4-day weekend passes around federal holidays.",
            keyHighlights: [
                "30 paid vacation days accrued every single year regardless of rank.",
                "12 full weeks of paid parental leave for both birth and non-birth parents (including adoption/foster).",
                "Most federal holidays include a 'DONSA' (Day of No Scheduled Activity) creating 4-day weekends.",
                "Unused leave can be used as paid Terminal Leave at the end of your contract."
            ],
            proTip: "Remember that military leave counts weekends if they fall between your start and end leave dates—plan leave blocks thoughtfully around 4-day passes!",
            iconType: .leave
        ),
        ArmyBenefit(
            id: "sgli_scra",
            title: "SGLI Insurance & SCRA Protections",
            shortBadge: "FINANCIAL SHIELD",
            category: .pay,
            headlineMetric: "$500K Life + 6% APR Cap",
            summary: "Low-cost $500,000 life insurance plus powerful federal legal protections under the Servicemembers Civil Relief Act (SCRA) capping pre-service debt interest at 6%.",
            eligibility: "Active Duty Soldiers; SCRA covers loans, leases, and credit cards taken out prior to entering active service.",
            realWorldValue: "Saves thousands on pre-existing student loans/car loans and lets you break apartment or auto leases penalty-free upon PCS or deployment orders.",
            keyHighlights: [
                "SGLI offers up to $500,000 coverage for roughly $31/month regardless of job risk.",
                "SCRA caps interest rates at 6% on pre-service mortgages, auto loans, and credit cards.",
                "Military Lending Act (MLA) caps active-duty consumer loan rates at 36% MAPR.",
                "Free on-post legal assistance (JAG) for wills, powers of attorney, and lease reviews."
            ],
            proTip: "As soon as you receive Active Duty orders, send copies to any pre-service lenders to invoke your 6% SCRA interest rate reduction.",
            iconType: .shield
        ),
        ArmyBenefit(
            id: "mwr_space_a",
            title: "MWR Recreation & Space-A Travel",
            shortBadge: "LIFESTYLE PERKS",
            category: .family,
            headlineMetric: "Free Gyms & Flights",
            summary: "Free state-of-the-art fitness centers, deeply discounted outdoor gear rentals, military resorts, and Space-Available military hops worldwide.",
            eligibility: "Active Duty Soldiers, dependents, Reserve/Guard, and military retirees.",
            realWorldValue: "Saves $1,500–$4,000+ per year on gym memberships, ski/kayak rentals, theme park passes, and family vacations.",
            keyHighlights: [
                "Free access to multiple fitness facilities, pools, and sports leagues on every base.",
                "Space-A flights let Soldiers and families fly on military aircraft with open seats for minimal fees.",
                "Armed Forces Recreation Centers (Shades of Green at Disney World, Hale Koa in Hawaii, Edelweiss in Germany).",
                "Free National Parks 'America the Beautiful' Military Annual Pass."
            ],
            proTip: "Check your base's Leisure Travel Services (LTS) office before booking concerts, ski passes, or theme parks—discounts are often 20–50% off.",
            iconType: .travel
        )
    ]

    static let housingOptions: [HousingOption] = [
        HousingOption(
            id: "barracks",
            title: "Single Barracks",
            whoLivesHere: "Single junior enlisted Soldiers (E-1 to E-5 depending on base).",
            outOfPocketCost: "$0 Rent · $0 Utilities",
            livingSpace: "Modern '1+1' suite: private furnished bedroom with shared kitchenette & bath with one suitemate.",
            highlights: [
                "Zero monthly rent, electricity, water, or maintenance bills—massive savings potential.",
                "Walking distance to PT fields, DFAC chow hall, gyms, and unit headquarters.",
                "Built-in community with fellow Soldiers and BOSS (Single Soldiers) recreation lounges."
            ],
            tradeoffs: [
                "Periodic room cleanliness inspections by NCO leadership.",
                "Shared common area/bathroom and base visitor rules.",
                "No BAH cash payout (your housing is provided directly)."
            ]
        ),
        HousingOption(
            id: "on_post_family",
            title: "On-Base Family Home",
            whoLivesHere: "Married Soldiers or single parents with dependents.",
            outOfPocketCost: "Equals BAH · Utilities Included",
            livingSpace: "2-to-4 bedroom townhomes or detached single-family homes inside gated base neighborhoods.",
            highlights: [
                "Short 5–10 minute commute to work—many Soldiers come home for lunch.",
                "Utilities (electric, water, trash) and 24/7 home maintenance are typically included.",
                "Walkable playgrounds, splash pads, on-post schools, and tight-knit military neighbors."
            ],
            tradeoffs: [
                "Full BAH amount goes directly to the privatized housing partner (no leftover pocketed).",
                "Waitlists can apply at popular installations depending on rank and family size.",
                "Must follow neighborhood HOA-style yard and pet guidelines."
            ]
        ),
        HousingOption(
            id: "off_post",
            title: "Off-Base (BAH)",
            whoLivesHere: "Married Soldiers, Officers, Senior Enlisted (E-6+), or single E-4/E-5 with approval.",
            outOfPocketCost: "Use Tax-Free BAH to Rent or Buy",
            livingSpace: "Any apartment, townhouse, or home in the surrounding civilian community.",
            highlights: [
                "Complete civilian privacy away from work after duty hours.",
                "Pocket any unspent BAH if you rent below your allowance—or build home equity with a VA Loan.",
                "Choose your preferred school district, neighborhood vibe, and pet setup."
            ],
            tradeoffs: [
                "Morning gate traffic during the 06:00 PT rush and 08:45 workday rush.",
                "You manage your own utility bills, yard work, and civilian landlord/home maintenance.",
                "Requires security deposit or closing coordination during PCS moves."
            ]
        )
    ]

    static let baseFacilities: [BaseFacility] = [
        BaseFacility(
            id: "commissary_px",
            title: "Commissary & Post Exchange (PX)",
            tag: "TAX-FREE SHOPPING",
            costSummary: "20–25% Avg Grocery Savings",
            shortSummary: "On-base grocery store selling items at cost (plus a 5% surcharge) and a tax-free department store for clothing, electronics, and gear.",
            detailedOverview: "Almost every U.S. Army installation functions like a complete small town with its own grocery supermarket (Commissary), department mall (PX/AAFES), gas stations (Shoppette), barbershops, and food courts—all exempt from state and local sales tax.",
            whatToExpect: [
                "Commissary prices average 20–25% lower than off-base supermarkets.",
                "PX offers tax-free laptops, TVs, athletic gear, and price matching.",
                "Shoppettes open early/late for quick fuel, coffee, and essentials.",
                "Military Star Card offers fuel discounts and uniform financing."
            ],
            insiderTip: "Baggers at the Commissary work strictly for tips (they aren't paid hourly wages)—bringing a few dollars cash is customary if you use bagging service.",
            iconType: .store
        ),
        BaseFacility(
            id: "mwr_rec",
            title: "MWR Gyms, Pools & Outdoor Rec",
            tag: "FREE FITNESS & GEAR",
            costSummary: "$0 Gym · Deep Gear Discounts",
            shortSummary: "Multiple high-end athletic facilities, intramural sports leagues, libraries, bowling alleys, and cheap outdoor equipment rentals.",
            detailedOverview: "Family and Morale, Welfare and Recreation (FMWR) invests base revenues directly back into Soldier quality of life. Large posts like Fort Liberty, Fort Cavazos, or Joint Base Lewis-McChord feature 4–8 separate gyms, Olympic lap pools, golf courses, and auto-skills garages with hydraulic lifts.",
            whatToExpect: [
                "Free access to turf athletic fields, Olympic lifting platforms, and group classes.",
                "Outdoor Recreation rents kayaks, campers, skis, tents, and mountain bikes for a fraction of retail.",
                "Auto Skills Centers provide bays, lifts, and tools so you can do your own oil changes/repairs.",
                "BOSS (Better Opportunities for Single Soldiers) hosts subsidized weekend ski, beach, and concert trips."
            ],
            insiderTip: "Try the Auto Skills Center on post—certified mechanics on staff will walk you through changing brakes or fluids while saving hundreds.",
            iconType: .recreation
        ),
        BaseFacility(
            id: "medical_cdc",
            title: "Hospitals, Clinics & Childcare (CDC)",
            tag: "HEALTH & FAMILY",
            costSummary: "$0 Care · Sliding-Scale Childcare",
            shortSummary: "Dedicated Military Treatment Facilities, walk-in troop clinics, free pharmacies, and accredited Child Development Centers.",
            detailedOverview: "Bases integrate healthcare and family support directly into installation life. Soldiers visit Troop Medical Clinics (TMCs) or Battalion Aid Stations for sick call and physical therapy, while families access full hospitals, OB/GYN, pediatrics, and accredited daycare.",
            whatToExpect: [
                "Child Development Centers (CDCs) charge fees based on total family income—far cheaper than civilian daycare.",
                "On-post pharmacies dispense prescribed medications at $0 copay.",
                "Holistic Health and Fitness (H2F) teams put physical therapists, dietitians, and strength coaches inside units.",
                "Army Community Service (ACS) offers free financial counseling, spouse career help, and relocation lending closets."
            ],
            insiderTip: "Put your family on the MilitaryChildCare.com waitlist as soon as you receive PCS orders—spots at CDCs fill quickly because the quality and pricing are unbeatable.",
            iconType: .healthcare
        ),
        BaseFacility(
            id: "pcs_community",
            title: "PCS Moves, Gates & Base Culture",
            tag: "INSTALLATION RHYTHM",
            costSummary: "Army-Funded Relocations",
            shortSummary: "What security gates, moving every 2–4 years (PCS), Reveille/Retreat bugle calls, and base community life actually feel like.",
            detailedOverview: "Every 2 to 4 years, most Soldiers complete a Permanent Change of Station (PCS) to a new duty station—across the U.S. or overseas in Germany, Italy, South Korea, or Japan. The Army hires professional movers to pack, ship, and unpack your household goods, or pays you to move yourself (PPM/DITY).",
            whatToExpect: [
                "Entry gates require a CAC or visitor pass—creating a safe, low-crime neighborhood feel.",
                "At 17:00 (Retreat), bugle music plays over loudspeakers: cars pull over and personnel in uniform pause to salute.",
                "Soldier & Family Readiness Groups (SFRGs) connect families during field exercises and deployments.",
                "Chaplains provide 100% confidential counseling for any Soldier (religious or non-religious)."
            ],
            insiderTip: "During a PCS move, take photos of high-value items before movers pack, and keep essential documents (orders, birth certificates, medical folders) in your personal car.",
            iconType: .community
        )
    ]

    static let transitionMilestones: [TransitionMilestone] = [
        TransitionMilestone(
            id: "m_18",
            timelineLabel: "18 MONTHS OUT",
            title: "Start TAP & Define Your Next Mission",
            summary: "Begin the Transition Assistance Program (TAP) early—it's congressionally mandated and gives you paid duty time to plan.",
            whyItMatters: "Waiting until the final 90 days creates stress. Starting at 18 months lets you attend college fairs, earn final Army COOL certifications, and build a civilian savings cushion.",
            actionItems: [
                "Attend TAP initial counseling and select a track (Employment, Higher Ed, Vocational, or Entrepreneurship).",
                "Download your Joint Services Transcript (JST) and request copies of all training certificates.",
                "Build a 3–6 month transition emergency fund."
            ]
        ),
        TransitionMilestone(
            id: "m_12",
            timelineLabel: "12 MONTHS OUT",
            title: "Apply for DoD SkillBridge Internships",
            summary: "Spend up to your final 180 days on Active Duty working a civilian corporate internship while still collecting full Army pay and BAH!",
            whyItMatters: "SkillBridge is one of the highest-impact transition benefits in existence—hundreds of tech, logistics, healthcare, finance, and trades companies hire SkillBridge fellows directly into full-time roles.",
            actionItems: [
                "Browse approved employers on the DoD SkillBridge portal and submit commander approval early.",
                "Translate your military resume into plain civilian metrics (budget managed, team size, safety record).",
                "Activate your free 1-year LinkedIn Premium Military subscription."
            ]
        ),
        TransitionMilestone(
            id: "m_6",
            timelineLabel: "180–90 DAYS OUT",
            title: "File VA BDD Claim (Benefits Delivery at Discharge)",
            summary: "Submit your VA medical disability claim between 180 and 90 days before separation so ratings are ready right as you exit.",
            whyItMatters: "Filing in the BDD window lets you complete VA medical exams while still on active duty, dramatically reducing waiting time after separation.",
            actionItems: [
                "Request your complete Service Treatment Record (STR) from the base hospital.",
                "Partner with a free accredited Veterans Service Officer (VSO) like DAV, VFW, or American Legion.",
                "Compare TRICARE Transitional Assistance Management Program (TAMP) or civilian health coverage."
            ]
        ),
        TransitionMilestone(
            id: "m_2",
            timelineLabel: "60–1 DAY OUT",
            title: "Out-Processing, Terminal Leave & DD-214",
            summary: "Clear installation facilities, schedule your Army-paid final move home, and use saved leave to start civilian life early while still on payroll.",
            whyItMatters: "Your DD-214 (Certificate of Release or Discharge) is the golden key to the GI Bill, VA Home Loan, VA Healthcare, and federal hiring preference.",
            actionItems: [
                "Verify every single award, school, and date on your DD-214 draft before signing.",
                "Schedule your final government-paid HHG move (valid for up to 1 year after separation).",
                "Double-check your GI Bill Certificate of Eligibility (COE) if starting college immediately."
            ]
        ),
        TransitionMilestone(
            id: "m_post",
            timelineLabel: "POST-SERVICE",
            title: "Launch Civilian Life & Stay Connected",
            summary: "Step into university, skilled trades, corporate leadership, or federal service—backed by lifelong veteran networks and benefits.",
            whyItMatters: "The biggest surprise for many veterans isn't finding a job—it's missing the instant brotherhood/sisterhood of a unit. Proactively joining veteran communities makes the transition deeply rewarding.",
            actionItems: [
                "Enroll in VA Healthcare and connect with Student Veterans of America (SVA) if on campus.",
                "Explore community groups like Team RWB (fitness), Team Rubicon (disaster relief), or Bunker Labs (founders).",
                "File your DD-214 safely in county records and secure cloud storage."
            ]
        )
    ]

    static let veteranBenefits: [VeteranBenefit] = [
        VeteranBenefit(
            id: "vet_gi_bill",
            title: "Post-9/11 GI Bill & Yellow Ribbon",
            headlineValue: "Tuition + Monthly Housing",
            shortSummary: "Debt-free college, trade school, or graduate school plus a monthly tax-free housing stipend while enrolled full-time.",
            eligibility: "90+ days qualifying Active Duty (100% tier at 36 months) with Honorable discharge.",
            details: [
                "Covers 100% of public in-state tuition and fees directly to the school.",
                "Yellow Ribbon Program partners with top private universities to cover tuition above the annual cap.",
                "Monthly Housing Allowance (MHA) paid directly to you based on campus ZIP code.",
                "No expiration date ('Forever GI Bill') for anyone who left service on or after Jan 1, 2013."
            ],
            proTip: "Take at least one in-person class per semester to receive the full local campus MHA rate instead of the reduced online-only rate.",
            iconType: .education
        ),
        VeteranBenefit(
            id: "vet_va_loan",
            title: "VA Home Loan Guaranty",
            headlineValue: "$0 Down · No PMI",
            shortSummary: "Buy a primary residence with zero down payment, no private mortgage insurance, and competitive lower interest rates—reusable for life.",
            eligibility: "Active Duty (90+ days) and Veterans meeting service length & character requirements.",
            details: [
                "Eliminates the typical 10–20% down payment barrier for first-time buyers.",
                "No monthly PMI saves $150–$400/month compared to conventional low-down loans.",
                "VA Funding Fee is completely waived for veterans with a 10%+ VA disability rating.",
                "Reusable benefit—you can use it multiple times throughout your life as you move or upgrade."
            ],
            proTip: "Compare quotes from 2–3 VA-experienced lenders (like credit unions and specialty brokers) since VA loan rates vary significantly between lenders.",
            iconType: .homeLoan
        ),
        VeteranBenefit(
            id: "vet_va_health",
            title: "VA Healthcare & Compensation",
            headlineValue: "Tax-Free Support & Care",
            shortSummary: "Lifetime access to VA medical centers, mental health care, prosthetics, and tax-free monthly compensation for service-connected conditions.",
            eligibility: "Honorable/General discharge veterans; ratings from 0% to 100% based on service-connected conditions.",
            details: [
                "Monthly disability compensation is 100% federal and state tax-free.",
                "Priority Group 1 veterans (50%+ rating) receive comprehensive VA medical care with $0 copays.",
                "VR&E (Chapter 31) offers additional education, job retraining, and equipment for eligible disabled veterans.",
                "Many states add property tax exemptions, free vehicle plates, and state college tuition waivers."
            ],
            proTip: "Never pay a private 'claim shark' company to file an initial VA claim—accredited VSOs (DAV, VFW, County VSOs) help you completely free.",
            iconType: .healthcare
        ),
        VeteranBenefit(
            id: "vet_hiring",
            title: "Federal Preference & Clearance Value",
            headlineValue: "5–10 Pt Hiring Edge",
            shortSummary: "Hiring advantages across federal agencies, Fortune 500 veteran fellowships, and high-paying defense/tech roles for clearance holders.",
            eligibility: "Eligible veterans; Security Clearance roles apply to Soldiers who held Secret or Top Secret/SCI clearances.",
            details: [
                "5-point and 10-point Veterans' Preference on USAJOBS federal civil service applications.",
                "Active Top Secret / SCI clearances are highly sought after in aerospace, cyber, and intelligence.",
                "Major employers run dedicated veteran hiring pipelines with mentorship and leadership tracks.",
                "Military time can even be 'bought back' toward a federal civil service pension (FERS)."
            ],
            proTip: "Keep your clearance active by lining up cleared interviews 3–6 months before ETS—re-activating an expired clearance takes much longer than transferring an active one.",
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
            salaryContext: "Leadership under pressure, multi-million dollar equipment accountability, and team training translate directly into operations and management tracks.",
            translationTip: "Replace 'led fire team on patrols' with 'Supervised 4–9 personnel in high-stress operations; maintained 100% accountability of $1.2M in specialized equipment.'"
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
            credentialsEarned: ["NREMT Certification (earned in AIT!)", "BLS / ACLS", "TCCC Trauma"],
            salaryContext: "68W Soldiers graduate AIT already holding National Registry EMT certification—giving an immediate head start into healthcare careers and nursing/PA school.",
            translationTip: "Highlight patient triage volume, electronic health record documentation, clinic inventory control, and calm emergency decision-making."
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
            salaryContext: "One of the highest-demand transitions in the economy—combining live enterprise network defense experience with an active Top Secret/SCI clearance.",
            translationTip: "Pair your mission experience with 2–3 industry certs funded by Army COOL (Security+, CySA+, AWS Security) before your ETS date."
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
            salaryContext: "Army supply specialists manage millions of dollars in unit assets using enterprise SAP-based software (GCSS-Army)—directly mirroring Fortune 500 logistics.",
            translationTip: "Emphasize exact dollar value of inventory managed, audit accuracy percentages, and enterprise ERP software proficiency."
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
            salaryContext: "Military aviation maintainers are heavily recruited by commercial airlines, defense primes (Sikorsky, Boeing, Lockheed), and air-ambulance fleets.",
            translationTip: "Log all maintenance hours meticulously in your training jacket to qualify directly for FAA A&P testing before leaving active duty."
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
            salaryContext: "Synthesizing complex data streams into crisp executive briefings under tight deadlines is prized in tech, finance, consulting, and federal intelligence.",
            translationTip: "Showcase analytical frameworks, geospatial/data tools, and how your written/oral briefings directly drove senior leadership decisions."
        )
    ]
}
