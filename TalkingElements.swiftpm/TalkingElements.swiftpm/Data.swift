import SwiftUI

let tileSizeFactor: CGFloat = 8.0

struct Element: Identifiable {
    let id = UUID()
    let number: Int
    let name: String
    let symbol: String
    let protons: Int
    let neutrons: Int
    let electronConfig: [Int]
    let group: eElementalGroup
    let desc: String

    var isFavorite: Bool = false
}

enum eElementalGroup: CaseIterable, Identifiable {
    case None
    case AlkaliMetals
    case AlkalineEarthMetals
    case TransitionMetals
    case PostTransitionMetals
    case Metalloids
    case ReactiveNonmetals
    case NobleGases
    case Lanthanides
    case Actinides
    case UnknownProperties
    
    var id: Self { self }
}

struct ElementalGroup {
    let name: String
    let color: Color
}

let elementalGroups: [eElementalGroup: ElementalGroup] = [
    eElementalGroup.None: ElementalGroup(name: "Elemental Group", color: Color.white),
    eElementalGroup.AlkaliMetals: ElementalGroup(name: "Alkali Metals", color: Color.cyan),
    eElementalGroup.AlkalineEarthMetals: ElementalGroup(name: "Alkaline Earth Metals", color: Color.pink),
    eElementalGroup.TransitionMetals: ElementalGroup(name: "Transition Metals", color: Color.purple),
    eElementalGroup.PostTransitionMetals: ElementalGroup(name: "Post-Transition Metals", color: Color.green),
    eElementalGroup.Metalloids: ElementalGroup(name: "Metalloids", color: Color.yellow),
    eElementalGroup.ReactiveNonmetals: ElementalGroup(name: "Reactive Nonmetals", color: Color.indigo),
    eElementalGroup.NobleGases: ElementalGroup(name: "Noble Gases", color: Color.red),
    eElementalGroup.Lanthanides: ElementalGroup(name: "Lanthanides", color: Color.blue),
    eElementalGroup.Actinides: ElementalGroup(name: "Actinides", color: Color.orange),
    eElementalGroup.UnknownProperties: ElementalGroup(name: "Unknown Properties", color: Color.gray),
]

let elements: [Element] = [
    Element(number: 1, name: "Hydrogen", symbol: "H", protons: 1, neutrons: 0, electronConfig: [1], group: eElementalGroup.ReactiveNonmetals, desc: "Hydrogen is the lightest element and, at standard conditions, is a gas of diatomic molecules. It is colorless, odorless, non-toxic, and highly combustible."),
    Element(number: 2, name: "Helium", symbol: "He", protons: 2, neutrons: 2, electronConfig: [2], group: eElementalGroup.NobleGases, desc: "Helium is a noble gas that is colorless, odorless, and inert under standard conditions. It is the second lightest element."),
    Element(number: 3, name: "Lithium", symbol: "Li", protons: 3, neutrons: 4, electronConfig: [2,1], group: eElementalGroup.AlkaliMetals, desc: "Lithium is a soft, silvery-white alkali metal. It is highly reactive and flammable."),
    Element(number: 4, name: "Beryllium", symbol: "Be", protons: 4, neutrons: 5, electronConfig: [2,2], group: eElementalGroup.AlkalineEarthMetals, desc: "Beryllium is a hard, gray metal that is relatively rare in Earth's crust. It is lightweight and has a high melting point."),
    Element(number: 5, name: "Boron", symbol: "B", protons: 5, neutrons: 6, electronConfig: [2,3], group: eElementalGroup.Metalloids, desc: "Boron is a metalloid with properties intermediate between metals and nonmetals. It is essential for plant growth."),
    Element(number: 6, name: "Carbon", symbol: "C", protons: 6, neutrons: 6, electronConfig: [2,4], group: eElementalGroup.ReactiveNonmetals, desc: "Carbon is a fundamental element for life. It exists in various forms, including graphite, diamond, and fullerenes."),
    Element(number: 7, name: "Nitrogen", symbol: "N", protons: 7, neutrons: 7, electronConfig: [2,5], group: eElementalGroup.ReactiveNonmetals, desc: "Nitrogen makes up about 78% of Earth's atmosphere. It is an essential component of proteins and DNA."),
    Element(number: 8, name: "Oxygen", symbol: "O", protons: 8, neutrons: 8, electronConfig: [2,6], group: eElementalGroup.ReactiveNonmetals, desc: "Oxygen is vital for respiration in most living organisms. It is a highly reactive element that readily forms compounds."),
    Element(number: 9, name: "Fluorine", symbol: "F", protons: 9, neutrons: 10, electronConfig: [2,7], group: eElementalGroup.ReactiveNonmetals, desc: "Fluorine is the most electronegative element and is highly reactive. It is used in toothpaste to prevent cavities."),
    Element(number: 10, name: "Neon", symbol: "Ne", protons: 10, neutrons: 10, electronConfig: [2,8], group: eElementalGroup.NobleGases, desc: "Neon is a noble gas known for its use in neon signs. It is colorless, odorless, and inert."),
    Element(number: 11, name: "Sodium", symbol: "Na", protons: 11, neutrons: 12, electronConfig: [2,8,1], group: eElementalGroup.AlkaliMetals, desc: "Sodium is a soft, highly reactive metal. It is essential for nerve function in living organisms."),
    Element(number: 12, name: "Magnesium", symbol: "Mg", protons: 12, neutrons: 12, electronConfig: [2,8,2], group: eElementalGroup.AlkalineEarthMetals, desc: "Magnesium is a lightweight metal used in alloys and an essential nutrient for plants and animals."),
    Element(number: 13, name: "Aluminum", symbol: "Al", protons: 13, neutrons: 14, electronConfig: [2,8,3], group: eElementalGroup.PostTransitionMetals, desc: "Aluminum is a lightweight, corrosion-resistant metal widely used in construction and packaging."),
    Element(number: 14, name: "Silicon", symbol: "Si", protons: 14, neutrons: 14, electronConfig: [2,8,4], group: eElementalGroup.Metalloids, desc: "Silicon is a metalloid that is a key component of semiconductors and is abundant in Earth's crust."),
    Element(number: 15, name: "Phosphorus", symbol: "P", protons: 15, neutrons: 16, electronConfig: [2,8,5], group: eElementalGroup.ReactiveNonmetals, desc: "Phosphorus is essential for DNA and ATP. It exists in several forms, including white and red phosphorus."),
    Element(number: 16, name: "Sulfur", symbol: "S", protons: 16, neutrons: 16, electronConfig: [2,8,6], group: eElementalGroup.ReactiveNonmetals, desc: "Sulfur is a yellow, brittle nonmetal. It is used in fertilizers and has a strong odor in its compounds."),
    Element(number: 17, name: "Chlorine", symbol: "Cl", protons: 17, neutrons: 18, electronConfig: [2,8,7], group: eElementalGroup.ReactiveNonmetals, desc: "Chlorine is a highly reactive halogen used in water purification and disinfectants."),
    Element(number: 18, name: "Argon", symbol: "Ar", protons: 18, neutrons: 22, electronConfig: [2,8,8], group: eElementalGroup.NobleGases, desc: "Argon is an inert noble gas used in lighting and welding. It makes up about 1% of Earth's atmosphere."),
    Element(number: 19, name: "Potassium", symbol: "K", protons: 19, neutrons: 20, electronConfig: [2,8,8,1], group: eElementalGroup.AlkaliMetals, desc: "Potassium is a reactive metal essential for nerve function and found in many foods."),
    Element(number: 20, name: "Calcium", symbol: "Ca", protons: 20, neutrons: 20, electronConfig: [2,8,8,2], group: eElementalGroup.AlkalineEarthMetals, desc: "Calcium is an important element for bones and teeth. It is also used in cement and construction materials."),
    Element(number: 21, name: "Scandium", symbol: "Sc", protons: 21, neutrons: 24, electronConfig: [2,8,9,2], group: eElementalGroup.TransitionMetals, desc: "Scandium is a silvery-white metal that is often used in aerospace applications and high-performance alloys."),
    Element(number: 22, name: "Titanium", symbol: "Ti", protons: 22, neutrons: 26, electronConfig: [2,8,10,2], group: eElementalGroup.TransitionMetals, desc: "Titanium is a strong, corrosion-resistant metal used in aircraft, medical implants, and sporting equipment."),
    Element(number: 23, name: "Vanadium", symbol: "V", protons: 23, neutrons: 28, electronConfig: [2,8,11,2], group: eElementalGroup.TransitionMetals, desc: "Vanadium is a hard, silvery-grey metal used in the production of strong and lightweight steel alloys."),
    Element(number: 24, name: "Chromium", symbol: "Cr", protons: 24, neutrons: 28, electronConfig: [2,8,13,1], group: eElementalGroup.TransitionMetals, desc: "Chromium is a hard, shiny metal that is highly resistant to corrosion and is used in stainless steel and chrome plating."),
    Element(number: 25, name: "Manganese", symbol: "Mn", protons: 25, neutrons: 30, electronConfig: [2,8,13,2], group: eElementalGroup.TransitionMetals, desc: "Manganese is a brittle metal essential for steel production and is also important for biological processes."),
    Element(number: 26, name: "Iron", symbol: "Fe", protons: 26, neutrons: 30, electronConfig: [2,8,14,2], group: eElementalGroup.TransitionMetals, desc: "Iron is a vital metal for construction, tools, and biological functions such as oxygen transport in blood."),
    Element(number: 27, name: "Cobalt", symbol: "Co", protons: 27, neutrons: 32, electronConfig: [2,8,15,2], group: eElementalGroup.TransitionMetals, desc: "Cobalt is a metal used in batteries, magnets, and jet engines, as well as in vitamin B12."),
    Element(number: 28, name: "Nickel", symbol: "Ni", protons: 28, neutrons: 31, electronConfig: [2,8,16,2], group: eElementalGroup.TransitionMetals, desc: "Nickel is a corrosion-resistant metal used in coins, stainless steel, and rechargeable batteries."),
    Element(number: 29, name: "Copper", symbol: "Cu", protons: 29, neutrons: 35, electronConfig: [2,8,18,1], group: eElementalGroup.TransitionMetals, desc: "Copper is a highly conductive metal widely used in electrical wiring, plumbing, and coins."),
    Element(number: 30, name: "Zinc", symbol: "Zn", protons: 30, neutrons: 35, electronConfig: [2,8,18,2], group: eElementalGroup.TransitionMetals, desc: "Zinc is used in galvanization to prevent rusting and is also an essential trace element in the human body."),
    Element(number: 31, name: "Gallium", symbol: "Ga", protons: 31, neutrons: 39, electronConfig: [2,8,18,3], group: eElementalGroup.PostTransitionMetals, desc: "Gallium is a soft metal that melts in the hand and is used in semiconductors and medical thermometers."),
    Element(number: 32, name: "Germanium", symbol: "Ge", protons: 32, neutrons: 41, electronConfig: [2,8,18,4], group: eElementalGroup.Metalloids, desc: "Germanium is a metalloid used in semiconductors and fiber-optic systems."),
    Element(number: 33, name: "Arsenic", symbol: "As", protons: 33, neutrons: 42, electronConfig: [2,8,18,5], group: eElementalGroup.Metalloids, desc: "Arsenic is a toxic metalloid used in pesticides, semiconductors, and medicine."),
    Element(number: 34, name: "Selenium", symbol: "Se", protons: 34, neutrons: 45, electronConfig: [2,8,18,6], group: eElementalGroup.ReactiveNonmetals, desc: "Selenium is an essential nutrient used in glassmaking, electronics, and health supplements."),
    Element(number: 35, name: "Bromine", symbol: "Br", protons: 35, neutrons: 45, electronConfig: [2,8,18,7], group: eElementalGroup.ReactiveNonmetals, desc: "Bromine is a reddish-brown liquid used in flame retardants, water purification, and pharmaceuticals."),
    Element(number: 36, name: "Krypton", symbol: "Kr", protons: 36, neutrons: 48, electronConfig: [2,8,18,8], group: eElementalGroup.NobleGases, desc: "Krypton is a noble gas used in lighting and laser technology."),
    Element(number: 37, name: "Rubidium", symbol: "Rb", protons: 37, neutrons: 48, electronConfig: [2,8,18,8,1], group: eElementalGroup.AlkaliMetals, desc: "Rubidium is a highly reactive metal used in research, electronics, and atomic clocks."),
    Element(number: 38, name: "Strontium", symbol: "Sr", protons: 38, neutrons: 50, electronConfig: [2,8,18,8,2], group: eElementalGroup.AlkalineEarthMetals, desc: "Strontium is used in fireworks, medical imaging, and ceramics."),
    Element(number: 39, name: "Yttrium", symbol: "Y", protons: 39, neutrons: 50, electronConfig: [2,8,18,9,2], group: eElementalGroup.TransitionMetals, desc: "Yttrium is used in LEDs, lasers, and superconductors."),
    Element(number: 40, name: "Zirconium", symbol: "Zr", protons: 40, neutrons: 51, electronConfig: [2,8,18,10,2], group: eElementalGroup.TransitionMetals, desc: "Zirconium is corrosion-resistant and used in nuclear reactors, ceramics, and surgical instruments."),
    Element(number: 41, name: "Niobium", symbol: "Nb", protons: 41, neutrons: 52, electronConfig: [2,8,18,12,1], group: eElementalGroup.TransitionMetals, desc: "Niobium is a ductile metal with superconducting properties, used in steel alloys and superconductors."),
    Element(number: 42, name: "Molybdenum", symbol: "Mo", protons: 42, neutrons: 54, electronConfig: [2,8,18,13,1], group: eElementalGroup.TransitionMetals, desc: "Molybdenum is an essential trace element used in steel alloys and catalysts."),
    Element(number: 43, name: "Technetium", symbol: "Tc", protons: 43, neutrons: 55, electronConfig: [2,8,18,13,2], group: eElementalGroup.TransitionMetals, desc: "Technetium is the lightest artificially produced element, used in medical imaging and research."),
    Element(number: 44, name: "Ruthenium", symbol: "Ru", protons: 44, neutrons: 57, electronConfig: [2,8,18,15,1], group: eElementalGroup.TransitionMetals, desc: "Ruthenium is a rare transition metal used in electronics and catalysts."),
    Element(number: 45, name: "Rhodium", symbol: "Rh", protons: 45, neutrons: 58, electronConfig: [2,8,18,16,1], group: eElementalGroup.TransitionMetals, desc: "Rhodium is a valuable metal used in catalytic converters and jewelry."),
    Element(number: 46, name: "Palladium", symbol: "Pd", protons: 46, neutrons: 60, electronConfig: [2,8,18,18], group: eElementalGroup.TransitionMetals, desc: "Palladium is a metal used in fuel cells, electronics, and catalytic converters."),
    Element(number: 47, name: "Silver", symbol: "Ag", protons: 47, neutrons: 61, electronConfig: [2,8,18,18,1], group: eElementalGroup.TransitionMetals, desc: "Silver is a highly conductive and reflective metal used in jewelry, electronics, and currency."),
    Element(number: 48, name: "Cadmium", symbol: "Cd", protons: 48, neutrons: 64, electronConfig: [2,8,18,18,2], group: eElementalGroup.TransitionMetals, desc: "Cadmium is a toxic metal used in batteries, coatings, and pigments."),
    Element(number: 49, name: "Indium", symbol: "In", protons: 49, neutrons: 66, electronConfig: [2,8,18,18,3], group: eElementalGroup.PostTransitionMetals, desc: "Indium is a soft metal used in LCD screens and semiconductors."),
    Element(number: 50, name: "Tin", symbol: "Sn", protons: 50, neutrons: 69, electronConfig: [2,8,18,18,4], group: eElementalGroup.PostTransitionMetals, desc: "Tin is a malleable metal used in coatings, soldering, and alloys."),
    Element(number: 51, name: "Antimony", symbol: "Sb", protons: 51, neutrons: 71, electronConfig: [2,8,18,18,5], group: eElementalGroup.Metalloids, desc: "Antimony is a metalloid used in flame retardants, batteries, and alloys."),
    Element(number: 52, name: "Tellurium", symbol: "Te", protons: 52, neutrons: 76, electronConfig: [2,8,18,18,6], group: eElementalGroup.Metalloids, desc: "Tellurium is a brittle metalloid used in thermoelectrics and semiconductors."),
    Element(number: 53, name: "Iodine", symbol: "I", protons: 53, neutrons: 74, electronConfig: [2,8,18,18,7], group: eElementalGroup.ReactiveNonmetals, desc: "Iodine is an essential nutrient used in medicine and disinfectants."),
    Element(number: 54, name: "Xenon", symbol: "Xe", protons: 54, neutrons: 77, electronConfig: [2,8,18,18,8], group: eElementalGroup.NobleGases, desc: "Xenon is a noble gas used in lighting, medical imaging, and ion propulsion."),
    Element(number: 55, name: "Cesium", symbol: "Cs", protons: 55, neutrons: 78, electronConfig: [2,8,18,18,8,1], group: eElementalGroup.AlkaliMetals, desc: "Cesium is a highly reactive metal used in atomic clocks and electronics."),
    Element(number: 56, name: "Barium", symbol: "Ba", protons: 56, neutrons: 81, electronConfig: [2,8,18,18,8,2], group: eElementalGroup.AlkalineEarthMetals, desc: "Barium is used in medical imaging, fireworks, and glassmaking."),
    Element(number: 57, name: "Lanthanum", symbol: "La", protons: 57, neutrons: 82, electronConfig: [2,8,18,18,9,2], group: eElementalGroup.Lanthanides, desc: "Lanthanum is used in optics, catalysts, and rechargeable batteries."),
    Element(number: 58, name: "Cerium", symbol: "Ce", protons: 58, neutrons: 82, electronConfig: [2,8,18,19,9,2], group: eElementalGroup.Lanthanides, desc: "Cerium is a rare earth metal used in catalysts, glass polishing, and alloys."),
    Element(number: 59, name: "Praseodymium", symbol: "Pr", protons: 59, neutrons: 82, electronConfig: [2,8,18,21,8,2], group: eElementalGroup.Lanthanides, desc: "Praseodymium is used in magnets, lasers, and alloys."),
    Element(number: 60, name: "Neodymium", symbol: "Nd", protons: 60, neutrons: 84, electronConfig: [2,8,18,22,8,2], group: eElementalGroup.Lanthanides, desc: "Neodymium is used in powerful magnets, lasers, and glass coloring."),
    Element(number: 61, name: "Promethium", symbol: "Pm", protons: 61, neutrons: 84, electronConfig: [2,8,18,23,8,2], group: eElementalGroup.Lanthanides, desc: "Promethium is a radioactive rare earth metal used in luminous paint and nuclear batteries."),
    Element(number: 62, name: "Samarium", symbol: "Sm", protons: 62, neutrons: 88, electronConfig: [2,8,18,24,8,2], group: eElementalGroup.Lanthanides, desc: "Samarium is a rare earth metal used in magnets, lasers, and neutron capture."),
    Element(number: 63, name: "Europium", symbol: "Eu", protons: 63, neutrons: 89, electronConfig: [2,8,18,25,8,2], group: eElementalGroup.Lanthanides, desc: "Europium is used in phosphors for television and LED displays."),
    Element(number: 64, name: "Gadolinium", symbol: "Gd", protons: 64, neutrons: 93, electronConfig: [2,8,18,25,9,2], group: eElementalGroup.Lanthanides, desc: "Gadolinium is used in MRI contrast agents and neutron absorption."),
    Element(number: 65, name: "Terbium", symbol: "Tb", protons: 65, neutrons: 94, electronConfig: [2,8,18,27,8,2], group: eElementalGroup.Lanthanides, desc: "Terbium is used in green phosphors, lasers, and solid-state devices."),
    Element(number: 66, name: "Dysprosium", symbol: "Dy", protons: 66, neutrons: 97, electronConfig: [2,8,18,28,8,2], group: eElementalGroup.Lanthanides, desc: "Dysprosium is used in high-performance magnets and nuclear reactors."),
    Element(number: 67, name: "Holmium", symbol: "Ho", protons: 67, neutrons: 98, electronConfig: [2,8,18,29,8,2], group: eElementalGroup.Lanthanides, desc: "Holmium has the highest magnetic strength and is used in nuclear reactors and lasers."),
    Element(number: 68, name: "Erbium", symbol: "Er", protons: 68, neutrons: 99, electronConfig: [2,8,18,30,8,2], group: eElementalGroup.Lanthanides, desc: "Erbium is used in fiber optic communications and laser technology."),
    Element(number: 69, name: "Thulium", symbol: "Tm", protons: 69, neutrons: 100, electronConfig: [2,8,18,31,8,2], group: eElementalGroup.Lanthanides, desc: "Thulium is used in portable X-ray machines and solid-state lasers."),
    Element(number: 70, name: "Ytterbium", symbol: "Yb", protons: 70, neutrons: 103, electronConfig: [2,8,18,32,8,2], group: eElementalGroup.Lanthanides, desc: "Ytterbium is used in atomic clocks and some laser applications."),
    Element(number: 71, name: "Lutetium", symbol: "Lu", protons: 71, neutrons: 104, electronConfig: [2,8,18,32,9,2], group: eElementalGroup.Lanthanides, desc: "Lutetium is used in PET scan detectors and as a catalyst in petroleum refining."),
    Element(number: 72, name: "Hafnium", symbol: "Hf", protons: 72, neutrons: 106, electronConfig: [2,8,18,32,10,2], group: eElementalGroup.TransitionMetals, desc: "Hafnium is used in nuclear control rods and high-temperature ceramics."),
    Element(number: 73, name: "Tantalum", symbol: "Ta", protons: 73, neutrons: 108, electronConfig: [2,8,18,32,11,2], group: eElementalGroup.TransitionMetals, desc: "Tantalum is highly corrosion-resistant and used in capacitors and surgical implants."),
    Element(number: 74, name: "Tungsten", symbol: "W", protons: 74, neutrons: 110, electronConfig: [2,8,18,32,12,2], group: eElementalGroup.TransitionMetals, desc: "Tungsten has the highest melting point of any element and is used in filaments and cutting tools."),
    Element(number: 75, name: "Rhenium", symbol: "Re", protons: 75, neutrons: 111, electronConfig: [2,8,18,32,13,2], group: eElementalGroup.TransitionMetals, desc: "Rhenium is used in high-temperature superalloys and jet engines."),
    Element(number: 76, name: "Osmium", symbol: "Os", protons: 76, neutrons: 114, electronConfig: [2,8,18,32,14,2], group: eElementalGroup.TransitionMetals, desc: "Osmium is the densest element and is used in fountain pen tips and electrical contacts."),
    Element(number: 77, name: "Iridium", symbol: "Ir", protons: 77, neutrons: 115, electronConfig: [2,8,18,32,15,2], group: eElementalGroup.TransitionMetals, desc: "Iridium is a corrosion-resistant metal used in spark plugs and spacecraft."),
    Element(number: 78, name: "Platinum", symbol: "Pt", protons: 78, neutrons: 117, electronConfig: [2,8,18,32,17,1], group: eElementalGroup.TransitionMetals, desc: "Platinum is a precious metal used in jewelry, catalytic converters, and electronics."),
    Element(number: 79, name: "Gold", symbol: "Au", protons: 79, neutrons: 118, electronConfig: [2,8,18,32,18,1], group: eElementalGroup.TransitionMetals, desc: "Gold is a highly valuable metal used in jewelry, currency, and electronics."),
    Element(number: 80, name: "Mercury", symbol: "Hg", protons: 80, neutrons: 121, electronConfig: [2,8,18,32,18,2], group: eElementalGroup.TransitionMetals, desc: "Mercury is a liquid metal used in thermometers, barometers, and industrial processes."),
    Element(number: 81, name: "Thallium", symbol: "Tl", protons: 81, neutrons: 123, electronConfig: [2,8,18,32,18,3], group: eElementalGroup.PostTransitionMetals, desc: "Thallium is a soft metal used in electronics and medical imaging but is highly toxic."),
    Element(number: 82, name: "Lead", symbol: "Pb", protons: 82, neutrons: 125, electronConfig: [2,8,18,32,18,4], group: eElementalGroup.PostTransitionMetals, desc: "Lead is a dense metal used in batteries, shielding, and historically in plumbing."),
    Element(number: 83, name: "Bismuth", symbol: "Bi", protons: 83, neutrons: 126, electronConfig: [2,8,18,32,18,5], group: eElementalGroup.PostTransitionMetals, desc: "Bismuth is a brittle metal with low toxicity, used in cosmetics and pharmaceuticals."),
    Element(number: 84, name: "Polonium", symbol: "Po", protons: 84, neutrons: 125, electronConfig: [2,8,18,32,18,6], group: eElementalGroup.PostTransitionMetals, desc: "Polonium is a highly radioactive metalloid used in nuclear applications and research."),
    Element(number: 85, name: "Astatine", symbol: "At", protons: 85, neutrons: 125, electronConfig: [2,8,18,32,18,7], group: eElementalGroup.PostTransitionMetals, desc: "Astatine is a rare and radioactive halogen with little practical use."),
    Element(number: 86, name: "Radon", symbol: "Rn", protons: 86, neutrons: 136, electronConfig: [2,8,18,32,18,8], group: eElementalGroup.NobleGases, desc: "Radon is a radioactive noble gas that occurs naturally and can be hazardous in high concentrations."),
    Element(number: 87, name: "Francium", symbol: "Fr", protons: 87, neutrons: 136, electronConfig: [2,8,18,32,18,8,1], group: eElementalGroup.AlkaliMetals, desc: "Francium is a highly radioactive and rare alkali metal with no practical uses."),
    Element(number: 88, name: "Radium", symbol: "Ra", protons: 88, neutrons: 138, electronConfig: [2,8,18,32,18,8,2], group: eElementalGroup.AlkalineEarthMetals, desc: "Radium is a radioactive metal historically used in luminescent paints."),
    Element(number: 89, name: "Actinium", symbol: "Ac", protons: 89, neutrons: 138, electronConfig: [2,8,18,32,18,9,2], group: eElementalGroup.Actinides, desc: "Actinium is a radioactive element used in radiation therapy for cancer treatment."),
    Element(number: 90, name: "Thorium", symbol: "Th", protons: 90, neutrons: 142, electronConfig: [2,8,18,32,18,10,2], group: eElementalGroup.Actinides, desc: "Thorium is a weakly radioactive metal with potential for nuclear energy applications."),
    Element(number: 91, name: "Protactinium", symbol: "Pa", protons: 91, neutrons: 140, electronConfig: [2,8,18,32,20,9,2], group: eElementalGroup.Actinides, desc: "Protactinium is a rare and highly radioactive actinide used in scientific research."),
    Element(number: 92, name: "Uranium", symbol: "U", protons: 92, neutrons: 146, electronConfig: [2,8,18,32,21,9,2], group: eElementalGroup.Actinides, desc: "Uranium is a key fuel for nuclear reactors and weapons."),
    Element(number: 93, name: "Neptunium", symbol: "Np", protons: 93, neutrons: 144, electronConfig: [2,8,18,32,22,9,2], group: eElementalGroup.Actinides, desc: "Neptunium is a radioactive metal used in research and nuclear reactors."),
    Element(number: 94, name: "Plutonium", symbol: "Pu", protons: 94, neutrons: 150, electronConfig: [2,8,18,32,24,8,2], group: eElementalGroup.Actinides, desc: "Plutonium is used in nuclear weapons and reactors."),
    Element(number: 95, name: "Americium", symbol: "Am", protons: 95, neutrons: 148, electronConfig: [2,8,18,32,25,8,2], group: eElementalGroup.Actinides, desc: "Americium is used in smoke detectors and industrial gauges."),
    Element(number: 96, name: "Curium", symbol: "Cm", protons: 96, neutrons: 151, electronConfig: [2,8,18,32,25,9,2], group: eElementalGroup.Actinides, desc: "Curium is a synthetic radioactive element used in research."),
    Element(number: 97, name: "Berkelium", symbol: "Bk", protons: 97, neutrons: 150, electronConfig: [2,8,18,32,27,8,2], group: eElementalGroup.Actinides, desc: "Berkelium is a rare synthetic element used in scientific studies."),
    Element(number: 98, name: "Californium", symbol: "Cf", protons: 98, neutrons: 153, electronConfig: [2,8,18,32,28,8,2], group: eElementalGroup.Actinides, desc: "Californium is used in neutron sources and scientific research."),
    Element(number: 99, name: "Einsteinium", symbol: "Es", protons: 99, neutrons: 157, electronConfig: [2,8,18,32,29,8,2], group: eElementalGroup.Actinides, desc: "Einsteinium is a synthetic element produced in nuclear reactions."),
    Element(number: 100, name: "Fermium", symbol: "Fm", protons: 100, neutrons: 157, electronConfig: [2,8,18,32,30,8,2], group: eElementalGroup.Actinides, desc: "Fermium is a synthetic element used in nuclear research."),
    Element(number: 101, name: "Mendelevium", symbol: "Md", protons: 101, neutrons: 157, electronConfig: [2,8,18,32,31,8,2], group: eElementalGroup.Actinides, desc: "Mendelevium is a synthetic radioactive element named after Dmitri Mendeleev."),
    Element(number: 102, name: "Nobelium", symbol: "No", protons: 102, neutrons: 157, electronConfig: [2,8,18,32,32,8,2], group: eElementalGroup.Actinides, desc: "Nobelium is a synthetic element named after Alfred Nobel, known for the Nobel Prizes."),
    Element(number: 103, name: "Lawrencium", symbol: "Lr", protons: 103, neutrons: 159, electronConfig: [2,8,18,32,32,8,3], group: eElementalGroup.Actinides, desc: "Lawrencium is a synthetic element named after Ernest Lawrence, a pioneer in particle physics."),
    Element(number: 104, name: "Rutherfordium", symbol: "Rf", protons: 104, neutrons: 157, electronConfig: [2,8,18,32,32,10,2], group: eElementalGroup.TransitionMetals, desc: "Rutherfordium is a synthetic element named after physicist Ernest Rutherford."),
    Element(number: 105, name: "Dubnium", symbol: "Db", protons: 105, neutrons: 157, electronConfig: [2,8,18,32,32,11,2], group: eElementalGroup.TransitionMetals, desc: "Dubnium is a synthetic element named after Dubna, Russia, where it was discovered."),
    Element(number: 106, name: "Seaborgium", symbol: "Sg", protons: 106, neutrons: 160, electronConfig: [2,8,18,32,32,12,2], group: eElementalGroup.TransitionMetals, desc: "Seaborgium is a synthetic element named after Glenn T. Seaborg, a nuclear chemist."),
    Element(number: 107, name: "Bohrium", symbol: "Bh", protons: 107, neutrons: 160, electronConfig: [2,8,18,32,32,13,2], group: eElementalGroup.TransitionMetals, desc: "Bohrium is a synthetic element named after physicist Niels Bohr."),
    Element(number: 108, name: "Hassium", symbol: "Hs", protons: 108, neutrons: 169, electronConfig: [2,8,18,32,32,14,2], group: eElementalGroup.TransitionMetals, desc: "Hassium is a synthetic element named after the German state of Hesse."),
    Element(number: 109, name: "Meitnerium", symbol: "Mt", protons: 109, neutrons: 159, electronConfig: [2,8,18,32,32,15,2], group: eElementalGroup.UnknownProperties, desc: "Meitnerium is a synthetic element named after physicist Lise Meitner."),
    Element(number: 110, name: "Darmstadtium", symbol: "Ds", protons: 110, neutrons: 161, electronConfig: [2,8,18,32,32,16,2], group: eElementalGroup.UnknownProperties, desc: "Darmstadtium is a synthetic element named after Darmstadt, Germany."),
    Element(number: 111, name: "Roentgenium", symbol: "Rg", protons: 111, neutrons: 161, electronConfig: [2,8,18,32,32,17,2], group: eElementalGroup.UnknownProperties, desc: "Roentgenium is a synthetic element named after Wilhelm Röntgen, the discoverer of X-rays."),
    Element(number: 112, name: "Copernicium", symbol: "Cn", protons: 112, neutrons: 173, electronConfig: [2,8,18,32,32,18,2], group: eElementalGroup.UnknownProperties, desc: "Copernicium is a synthetic element named after astronomer Nicolaus Copernicus."),
    Element(number: 113, name: "Nihonium", symbol: "Nh", protons: 113, neutrons: 165, electronConfig: [2,8,18,32,32,18,3], group: eElementalGroup.UnknownProperties, desc: "Nihonium is a synthetic element discovered in Japan, named after the Japanese word for Japan, Nihon."),
    Element(number: 114, name: "Flerovium", symbol: "Fl", protons: 114, neutrons: 175, electronConfig: [2,8,18,32,32,18,4], group: eElementalGroup.UnknownProperties, desc: "Flerovium is a synthetic element named after the Flerov Laboratory of Nuclear Reactions."),
    Element(number: 115, name: "Moscovium", symbol: "Mc", protons: 115, neutrons: 177, electronConfig: [2,8,18,32,32,18,5], group: eElementalGroup.UnknownProperties, desc: "Moscovium is a synthetic element named after Moscow, Russia."),
    Element(number: 116, name: "Livermorium", symbol: "Lv", protons: 116, neutrons: 177, electronConfig: [2,8,18,32,32,18,6], group: eElementalGroup.UnknownProperties, desc: "Livermorium is a synthetic element named after Lawrence Livermore National Laboratory."),
    Element(number: 117, name: "Tennessine", symbol: "Ts", protons: 117, neutrons: 177, electronConfig: [2,8,18,32,32,18,7], group: eElementalGroup.UnknownProperties, desc: "Tennessine is a synthetic element named after Tennessee, USA."),
    Element(number: 118, name: "Oganesson", symbol: "Og", protons: 118, neutrons: 176, electronConfig: [2,8,18,32,32,18,8], group: eElementalGroup.UnknownProperties, desc: "Oganesson is a synthetic element named after physicist Yuri Oganessian.")
]

let periodicTableLayout: [[Int]] = [
    [1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2],
    [3, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5, 6, 7, 8, 9, 10],
    [11, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 13, 14, 15, 16, 17, 18],
    [19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36],
    [37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54],
    [55, 56, 57, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86],
    [87, 88, 89, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118],
    [0, 0, 0, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 0],
    [0, 0, 0, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 0],
]
