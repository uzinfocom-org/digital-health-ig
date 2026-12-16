Instance: dmed-vaccine2-to-cvx-cm
InstanceOf: ConceptMap
Usage: #definition
Title: "DMED vaccine 2 codes to CVX and AIR"
Description: "ConceptMap for mapping DMED vaccine codes based on UzpharmID to CVX and Australian Immunisation Register vaccine codes"
* name = "DMEDVaccine2ToCVXCM"
* url = "https://terminology.dhp.uz/fhir/core/ConceptMap/dmed-vaccine2-to-cvx-cm"
* status = #draft
* experimental = false
* publisher = "Uzinfocom"
* sourceScopeCanonical = Canonical(DMEDVaccine2VS)
// targetScopeCanonical intentionally omitted, see DMEDVaccineCodesCM.fsh
* group[+].source = Canonical(DMEDVaccine2CS)
* group[=].target = $cvx

* group[=].element[+].code = #28018
* group[=].element[=].display = "RIGVIR® Раствор для внутримышечного введения 2 мл (Флаконы)"
* group[=].element[=].noMap = true

* group[=].element[+].code = #45017
* group[=].element[=].display = "ВАКТРИВИР Лиофилизат для приготовления раствора для подкожного введения 1 доза (Ампулы)"
* group[=].element[=].target[+].code = #03
* group[=].element[=].target[=].display = "MMR"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #121
* group[=].element[=].display = "Ясминочка 10 доз (Бутылки)"
* group[=].element[=].noMap = true

* group[=].element[+].code = #47958
* group[=].element[=].display = "Гам-КОВИД-Вак Комбинированная векторная вакцина для профилактики коронавирусной инфекции SARS-CoV-2, компоненты I и II (Флаконы)"
* group[=].element[=].target[+].code = #505
* group[=].element[=].target[=].display = "COVID-19 VVnr Non-US Vaccine (Sputnik V)"
* group[=].element[=].target[=].relationship = #equivalent

* group[=].element[+].code = #3091
* group[=].element[=].display = "Вакцина адсорбированная дифтерийно-столбнячная для детей, 1 доза 0,5 мл (Ампулы)"
* group[=].element[=].target[+].code = #28
* group[=].element[=].target[=].display = "DT (pediatric)"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #11253
* group[=].element[=].display = "Вакцина адсорбированная дифтерийно-столбнячная для детей, 10 доз 5 мл (Флаконы)"
* group[=].element[=].target[+].code = #28
* group[=].element[=].target[=].display = "DT (pediatric)"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #11254
* group[=].element[=].display = "Вакцина адсорбированная дифтерийно-столбнячная для детей, 20 доз 10 мл (Флаконы)"
* group[=].element[=].target[+].code = #28
* group[=].element[=].target[=].display = "DT (pediatric)"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #5953
* group[=].element[=].display = "Вакцина адсорбированная дифтерийно-столбнячная для взрослых и подростков, 20 доз 10 мл (Флаконы)"
* group[=].element[=].target[+].code = #139
* group[=].element[=].target[=].display = "Td(adult) unspecified formulation"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #27747
* group[=].element[=].display = "АДС-М-анатоксин, 2 дозы 1 мл (Ампулы)"
* group[=].element[=].target[+].code = #139
* group[=].element[=].target[=].display = "Td(adult) unspecified formulation"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #2412
* group[=].element[=].display = "Вакцина адсорбированная дифтерийно-столбнячная для взрослых и подростков, 1 доза 0,5 мл (Ампулы)"
* group[=].element[=].target[+].code = #139
* group[=].element[=].target[=].display = "Td(adult) unspecified formulation"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #5952
* group[=].element[=].display = "Вакцина адсорбированная дифтерийно-столбнячная для взрослых и подростков, 10 доз 5 мл (Флаконы)"
* group[=].element[=].target[+].code = #139
* group[=].element[=].target[=].display = "Td(adult) unspecified formulation"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #4061
* group[=].element[=].display = "АКДС-вакцина, 2 дозы 1 мл (Ампулы)"
* group[=].element[=].target[+].code = #01
* group[=].element[=].target[=].display = "DTP"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #16141
* group[=].element[=].display = "Вакцина коклюшно-дифтерийно-столбнячная адсорбированная, 5 мл/доза (Флаконы)"
* group[=].element[=].target[+].code = #01
* group[=].element[=].target[=].display = "DTP"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #6042
* group[=].element[=].display = "ТЕТРАКСИМ, 1 доза 0,5 мл, в комплекте с иглами (Шприцы)"
* group[=].element[=].target[+].code = #130
* group[=].element[=].target[=].display = "DTaP-IPV"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #14806
* group[=].element[=].display = "Вакцина антирабическая культуральная концентрированная очищенная инактивированная сухая (Ампулы)"
* group[=].element[=].target[+].code = #90
* group[=].element[=].target[=].display = "rabies, unspecified formulation"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #13476
* group[=].element[=].display = "КОКАВ — вакцина антирабическая культуральная концентрированная очищенная инактивированная (Ампулы)"
* group[=].element[=].target[+].code = #90
* group[=].element[=].target[=].display = "rabies, unspecified formulation"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #10610
* group[=].element[=].display = "Вакцина полиомиелитная оральная двухвалентная типов 1 и 3, 20 доз 2 мл (Флаконы)"
* group[=].element[=].target[+].code = #178
* group[=].element[=].target[=].display = "OPV bivalent"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #10166
* group[=].element[=].display = "Вакцина полиомиелитная пероральная типов 1, 2, 3, 10 доз (Флаконы)"
* group[=].element[=].target[+].code = #02
* group[=].element[=].target[=].display = "OPV, trivalent"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #37344
* group[=].element[=].display = "Полио Сабин™ Один и Три (Орал), 20 доз (Флаконы)"
* group[=].element[=].target[+].code = #178
* group[=].element[=].target[=].display = "OPV bivalent"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #29004
* group[=].element[=].display = "Вакцина полиомиелитная пероральная бивалентная типов 1 и 3 (Флаконы)"
* group[=].element[=].target[+].code = #178
* group[=].element[=].target[=].display = "OPV bivalent"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #14815
* group[=].element[=].display = "Вакцина бруцеллёзная живая, 10 доз (Ампулы)"
* group[=].element[=].noMap = true

* group[=].element[+].code = #52804
* group[=].element[=].display = "Вакцина БЦЖ (лиофилизированная), с растворителем (Ампулы)"
* group[=].element[=].target[+].code = #19
* group[=].element[=].target[=].display = "BCG"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #14773
* group[=].element[=].display = "Вакцина БЦЖ (живая, аттенуированная), 10 доз (Ампулы)"
* group[=].element[=].target[+].code = #19
* group[=].element[=].target[=].display = "BCG"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #14774
* group[=].element[=].display = "Вакцина БЦЖ (живая, аттенуированная), 20 доз (Ампулы)"
* group[=].element[=].target[+].code = #19
* group[=].element[=].target[=].display = "BCG"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #30216
* group[=].element[=].display = "ХАВРИКС™ 720, 1 доза 0,5 мл (Шприцы)"
* group[=].element[=].target[+].code = #83
* group[=].element[=].target[=].display = "Hep A, ped/adol, 2 dose"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #78999
* group[=].element[=].display = "Регевак В, 0,5 мл, упаковка №10 (Ампулы)"
* group[=].element[=].target[+].code = #08
* group[=].element[=].target[=].display = "Hep B, adolescent or pediatric"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #78998
* group[=].element[=].display = "Регевак В, 0,5 мл, упаковка №5 (Ампулы)"
* group[=].element[=].target[+].code = #08
* group[=].element[=].target[=].display = "Hep B, adolescent or pediatric"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #78996
* group[=].element[=].display = "Регевак В, 20 мкг/мл, 1 мл, упаковка №5 (Ампулы)"
* group[=].element[=].target[+].code = #43
* group[=].element[=].target[=].display = "Hep B, adult"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #78997
* group[=].element[=].display = "Регевак В, 20 мкг/мл, 1 мл, упаковка №10 (Ампулы)"
* group[=].element[=].target[+].code = #43
* group[=].element[=].target[=].display = "Hep B, adult"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #29005
* group[=].element[=].display = "Вакцина полиомиелитная пероральная бивалентная типов 1 и 3, упаковка №50 (Флаконы)"
* group[=].element[=].target[+].code = #178
* group[=].element[=].target[=].display = "OPV bivalent"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #29497
* group[=].element[=].display = "ЭНЖЕРИКС™ В, 1 доза, 10 мкг, 0,5 мл (Флаконы)"
* group[=].element[=].target[+].code = #08
* group[=].element[=].target[=].display = "Hep B, adolescent or pediatric"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #22600
* group[=].element[=].display = "ВАРИЛРИКС™, 1 доза, с растворителем (Шприцы)"
* group[=].element[=].target[+].code = #21
* group[=].element[=].target[=].display = "varicella"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #30265
* group[=].element[=].display = "ЦЕРВАРИКС™, 0,5 мл, 1 доза (Флаконы)"
* group[=].element[=].target[+].code = #118
* group[=].element[=].target[=].display = "HPV, bivalent"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #30266
* group[=].element[=].display = "ЦЕРВАРИКС™, 1 мл, 2 дозы (Флаконы)"
* group[=].element[=].target[+].code = #118
* group[=].element[=].target[=].display = "HPV, bivalent"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #6816
* group[=].element[=].display = "ГЕКСАКСИМ, 1 доза 0,5 мл (Шприцы)"
* group[=].element[=].target[+].code = #146
* group[=].element[=].target[=].display = "DTaP,IPV,Hib,HepB"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #35993
* group[=].element[=].display = "ГРИППОЛ® ПЛЮС, 1 доза 0,5 мл (Флаконы)"
* group[=].element[=].target[+].code = #168
* group[=].element[=].target[=].display = "Influenza, adjuvanted, trivalent, PF"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #73870
* group[=].element[=].display = "ГРИППОЛ® ПЛЮС, 1 доза 0,5 мл (Ампулы)"
* group[=].element[=].target[+].code = #168
* group[=].element[=].target[=].display = "Influenza, adjuvanted, trivalent, PF"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #7144
* group[=].element[=].display = "Vaksigrip, 0,5 мл, предварительно заполненные шприцы (Шприцы)"
* group[=].element[=].target[+].code = #140
* group[=].element[=].target[=].display = "Influenza, split virus, trivalent, PF"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #12031
* group[=].element[=].display = "ВАКСИГРИПТЕТРА™, 1 доза 0,5 мл (Шприцы)"
* group[=].element[=].target[+].code = #150
* group[=].element[=].target[=].display = "Influenza, split virus, quadrivalent, PF"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #70025
* group[=].element[=].display = "АНФЛУ-QIV, 0,5 мл, упаковка №5 (Шприцы)"
* group[=].element[=].target[+].code = #150
* group[=].element[=].target[=].display = "Influenza, split virus, quadrivalent, PF"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #35994
* group[=].element[=].display = "ГРИППОЛ® ПЛЮС, 1 доза 0,5 мл, упаковка №10 (Ампулы)"
* group[=].element[=].target[+].code = #168
* group[=].element[=].target[=].display = "Influenza, adjuvanted, trivalent, PF"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #8140
* group[=].element[=].display = "ГРИППОЛ® ПЛЮС, 1 доза 0,5 мл, упаковка №5 (Шприцы)"
* group[=].element[=].target[+].code = #168
* group[=].element[=].target[=].display = "Influenza, adjuvanted, trivalent, PF"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #6415
* group[=].element[=].display = "ИНФЛЮВАК®, 0,5 мл (Шприцы)"
* group[=].element[=].target[+].code = #140
* group[=].element[=].target[=].display = "Influenza, split virus, trivalent, PF"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #70024
* group[=].element[=].display = "АНФЛУ-QIV, 0,5 мл (Шприцы)"
* group[=].element[=].target[+].code = #150
* group[=].element[=].target[=].display = "Influenza, split virus, quadrivalent, PF"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #7145
* group[=].element[=].display = "Vaksigrip, 0,5 мл, упаковка №20 (Шприцы)"
* group[=].element[=].target[+].code = #140
* group[=].element[=].target[=].display = "Influenza, split virus, trivalent, PF"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #14705
* group[=].element[=].display = "СОВИГРИПП®, 1 доза 0,5 мл (Ампулы)"
* group[=].element[=].target[+].code = #141
* group[=].element[=].target[=].display = "Influenza, split virus, trivalent, preservative"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #35995
* group[=].element[=].display = "ГРИППОЛ® ПЛЮС, 1 доза 0,5 мл, упаковка №10 (Флаконы)"
* group[=].element[=].target[+].code = #168
* group[=].element[=].target[=].display = "Influenza, adjuvanted, trivalent, PF"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #2057
* group[=].element[=].display = "ВАКФЛЮ™, 1 доза 0,5 мл (Шприцы)"
* group[=].element[=].target[+].code = #140
* group[=].element[=].target[=].display = "Influenza, split virus, trivalent, PF"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #2058
* group[=].element[=].display = "ВАКФЛЮ™, 1 доза 0,5 мл (Флаконы)"
* group[=].element[=].target[+].code = #140
* group[=].element[=].target[=].display = "Influenza, split virus, trivalent, PF"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #8139
* group[=].element[=].display = "ГРИППОЛ® ПЛЮС, 1 доза 0,5 мл (Шприцы)"
* group[=].element[=].target[+].code = #168
* group[=].element[=].target[=].display = "Influenza, adjuvanted, trivalent, PF"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #35996
* group[=].element[=].display = "ГРИППОЛ® ПЛЮС, 1 доза 0,5 мл, упаковка №10 (Шприцы)"
* group[=].element[=].target[+].code = #168
* group[=].element[=].target[=].display = "Influenza, adjuvanted, trivalent, PF"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #79000
* group[=].element[=].display = "УЛЬТРИКС, 0,5 мл/доза (Шприцы)"
* group[=].element[=].target[+].code = #140
* group[=].element[=].target[=].display = "Influenza, split virus, trivalent, PF"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #79001
* group[=].element[=].display = "УЛЬТРИКС, 0,5 мл/доза, упаковка №10 (Шприцы)"
* group[=].element[=].target[+].code = #140
* group[=].element[=].target[=].display = "Influenza, split virus, trivalent, PF"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #404
* group[=].element[=].display = "НАЗОВАК-С, 1 доза, с растворителем и комплектующими (Ампулы)"
* group[=].element[=].target[+].code = #111
* group[=].element[=].target[=].display = "Influenza, live, trivalent, intranasal, PF"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #405
* group[=].element[=].display = "НАЗОВАК-С, 1 доза, упаковка №15 (Ампулы)"
* group[=].element[=].target[+].code = #111
* group[=].element[=].target[=].display = "Influenza, live, trivalent, intranasal, PF"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #78095
* group[=].element[=].display = "Вакцина ротавирусная живая аттенуированная, 1 доза 2 мл (Ампулы)"
* group[=].element[=].target[+].code = #116
* group[=].element[=].target[=].display = "rotavirus, pentavalent"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #6817
* group[=].element[=].display = "ГЕКСАКСИМ, 1 доза 0,5 мл, упаковка №10 (Флаконы)"
* group[=].element[=].target[+].code = #146
* group[=].element[=].target[=].display = "DTaP,IPV,Hib,HepB"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #12907
* group[=].element[=].display = "ПРИОРИКС™, 2 дозы 1 мл, с растворителем (Ампулы)"
* group[=].element[=].target[+].code = #03
* group[=].element[=].target[=].display = "MMR"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #12906
* group[=].element[=].display = "ПРИОРИКС™, 1 доза 0,5 мл, с растворителем (Ампулы)"
* group[=].element[=].target[+].code = #03
* group[=].element[=].target[=].display = "MMR"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #13131
* group[=].element[=].display = "Вакцина против полиомиелита, 0,5 мл/доза, флакон 0,5 мл (Флаконы)"
* group[=].element[=].target[+].code = #10
* group[=].element[=].target[=].display = "IPV"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #13132
* group[=].element[=].display = "Вакцина против полиомиелита, 0,5 мл/доза, флакон 2,5 мл (Флаконы)"
* group[=].element[=].target[+].code = #10
* group[=].element[=].target[=].display = "IPV"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #12332
* group[=].element[=].display = "ПРЕВЕНАР® 13, 1 доза, предварительно заполненный шприц (Шприцы)"
* group[=].element[=].target[+].code = #133
* group[=].element[=].target[=].display = "Pneumococcal conjugate PCV 13"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #13978
* group[=].element[=].display = "Вакцина против кори живая аттенуированная, 5 доз, с растворителем (Ампулы)"
* group[=].element[=].target[+].code = #05
* group[=].element[=].target[=].display = "measles"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #14045
* group[=].element[=].display = "Вакцина против кори живая аттенуированная, 10 доз (Ампулы)"
* group[=].element[=].target[+].code = #05
* group[=].element[=].target[=].display = "measles"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #39469
* group[=].element[=].display = "Вакцина против кори живая аттенуированная, 10 доз, с растворителем (Флаконы)"
* group[=].element[=].target[+].code = #05
* group[=].element[=].target[=].display = "measles"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #27604
* group[=].element[=].display = "Вакцина против кори и краснухи живая аттенуированная, 10 доз (Флакон)"
* group[=].element[=].target[+].code = #04
* group[=].element[=].target[=].display = "M/R"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #13900
* group[=].element[=].display = "Вакцина против краснухи живая аттенуированная, 1 доза (Ампулы)"
* group[=].element[=].target[+].code = #06
* group[=].element[=].target[=].display = "rubella"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #13901
* group[=].element[=].display = "Вакцина против краснухи живая аттенуированная, 10 доз (Ампулы)"
* group[=].element[=].target[+].code = #06
* group[=].element[=].target[=].display = "rubella"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #50141
* group[=].element[=].display = "Менингококковая полисахаридная вакцина группы ACYW135, с растворителем (Шприцы)"
* group[=].element[=].target[+].code = #32
* group[=].element[=].target[=].display = "meningococcal MPSV4"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #6505
* group[=].element[=].display = "Вакцина против дифтерии, столбняка, коклюша, гепатита B и гемофильной инфекции типа b, 5 мл (Флаконы)"
* group[=].element[=].target[+].code = #198
* group[=].element[=].target[=].display = "DTP-hepB-Hib Pentavalent Non-US"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #3348
* group[=].element[=].display = "Вакцина против дифтерии, столбняка, коклюша, гепатита B и гемофильной инфекции типа b, 0,5 мл (Флаконы)"
* group[=].element[=].target[+].code = #198
* group[=].element[=].target[=].display = "DTP-hepB-Hib Pentavalent Non-US"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #3081
* group[=].element[=].display = "ПНЕВМОВАКС 23, 0,5 мл (Флаконы)"
* group[=].element[=].target[+].code = #33
* group[=].element[=].target[=].display = "pneumococcal polysaccharide PPV23"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #39452
* group[=].element[=].display = "Пневмококковая полисахаридная конъюгированная 10-валентная вакцина, 1 доза 0,5 мл (Флаконы)"
* group[=].element[=].target[+].code = #177
* group[=].element[=].target[=].display = "PCV10"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #10856
* group[=].element[=].display = "ПРЕВЕНАР® 13, 1 доза, упаковка №10 (Шприцы)"
* group[=].element[=].target[+].code = #133
* group[=].element[=].target[=].display = "Pneumococcal conjugate PCV 13"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #5652
* group[=].element[=].display = "Пневмококковая полисахаридная конъюгированная 10-валентная вакцина, 5 доз 2,5 мл (Флаконы)"
* group[=].element[=].target[+].code = #177
* group[=].element[=].target[=].display = "PCV10"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #30420
* group[=].element[=].display = "СИНФЛОРИКС™, 1 доза 0,5 мл (Флаконы)"
* group[=].element[=].target[+].code = #177
* group[=].element[=].target[=].display = "PCV10"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #30418
* group[=].element[=].display = "СИНФЛОРИКС™, 1 доза 0,5 мл, предварительно заполненные шприцы (Шприцы)"
* group[=].element[=].target[+].code = #177
* group[=].element[=].target[=].display = "PCV10"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #30417
* group[=].element[=].display = "СИНФЛОРИКС™, 1 доза 0,5 мл, шприцы с иглами (Шприцы)"
* group[=].element[=].target[+].code = #177
* group[=].element[=].target[=].display = "PCV10"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #30419
* group[=].element[=].display = "СИНФЛОРИКС™, 1 доза 0,5 мл, упаковка №10 (Флаконы)"
* group[=].element[=].target[+].code = #177
* group[=].element[=].target[=].display = "PCV10"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #30421
* group[=].element[=].display = "СИНФЛОРИКС™, мультидоза 2 дозы 1 мл (Флаконы)"
* group[=].element[=].target[+].code = #177
* group[=].element[=].target[=].display = "PCV10"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #10374
* group[=].element[=].display = "РОТАРИКС, 1 доза 1,5 мл (Тубы)"
* group[=].element[=].target[+].code = #119
* group[=].element[=].target[=].display = "rotavirus, monovalent"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #10371
* group[=].element[=].display = "РОТАРИКС, 1 доза 1,5 мл, упаковка №10 (Аппликаторы)"
* group[=].element[=].target[+].code = #119
* group[=].element[=].target[=].display = "rotavirus, monovalent"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #18943
* group[=].element[=].display = "РОТАВАК®, 1 доза 0,5 мл (Флаконы)"
* group[=].element[=].target[+].code = #119
* group[=].element[=].target[=].display = "rotavirus, monovalent"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #18945
* group[=].element[=].display = "РОТАВАК®, 10 доз 5 мл (Флаконы)"
* group[=].element[=].target[+].code = #119
* group[=].element[=].target[=].display = "rotavirus, monovalent"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #18944
* group[=].element[=].display = "РОТАВАК®, 5 доз 2,5 мл (Флаконы)"
* group[=].element[=].target[+].code = #119
* group[=].element[=].target[=].display = "rotavirus, monovalent"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #10373
* group[=].element[=].display = "РОТАРИКС, 1 доза 1,5 мл, упаковка №10 (Тубы)"
* group[=].element[=].target[+].code = #119
* group[=].element[=].target[=].display = "rotavirus, monovalent"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #10370
* group[=].element[=].display = "РОТАРИКС, 1 доза 1,5 мл (Аппликаторы)"
* group[=].element[=].target[+].code = #119
* group[=].element[=].target[=].display = "rotavirus, monovalent"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #48220
* group[=].element[=].display = "Вакцина ротавирусная живая аттенуированная, 4 мл (Флаконы)"
* group[=].element[=].target[+].code = #116
* group[=].element[=].target[=].display = "rotavirus, pentavalent"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #17528
* group[=].element[=].display = "АС-анатоксин, 2 дозы 1 мл (Ампулы)"
* group[=].element[=].target[+].code = #35
* group[=].element[=].target[=].display = "tetanus toxoid, adsorbed"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #2572
* group[=].element[=].display = "Анатоксин столбнячный адсорбированный, 1 доза 0,5 мл (Ампулы)"
* group[=].element[=].target[+].code = #35
* group[=].element[=].target[=].display = "tetanus toxoid, adsorbed"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #2573
* group[=].element[=].display = "Анатоксин столбнячный адсорбированный, 10 доз 5 мл (Флаконы)"
* group[=].element[=].target[+].code = #35
* group[=].element[=].target[=].display = "tetanus toxoid, adsorbed"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #2574
* group[=].element[=].display = "Анатоксин столбнячный адсорбированный, 20 доз 10 мл (Флаконы)"
* group[=].element[=].target[+].code = #35
* group[=].element[=].target[=].display = "tetanus toxoid, adsorbed"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #13153
* group[=].element[=].display = "МЕВАК™-А, 1 доза, с растворителем (Ампулы)"
* group[=].element[=].target[+].code = #169
* group[=].element[=].target[=].display = "Hep A, live attenuated"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #14816
* group[=].element[=].display = "АКДС-вакцина, 2 дозы 1 мл (Ампулы)"
* group[=].element[=].target[+].code = #01
* group[=].element[=].target[=].display = "DTP"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #12025
* group[=].element[=].display = "ТЕТРАКСИМ, 1 доза 0,5 мл, в комплекте с иглами (Шприцы)"
* group[=].element[=].target[+].code = #130
* group[=].element[=].target[=].display = "DTaP-IPV"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #7143
* group[=].element[=].display = "Vaksigrip, 0,5 мл, предварительно заполненные шприцы (Шприцы)"
* group[=].element[=].target[+].code = #140
* group[=].element[=].target[=].display = "Influenza, split virus, trivalent, PF"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #50142
* group[=].element[=].display = "Менингококковая полисахаридная вакцина группы ACYW135, с растворителем (Шприцы)"
* group[=].element[=].target[+].code = #32
* group[=].element[=].target[=].display = "meningococcal MPSV4"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #10372
* group[=].element[=].display = "РОТАРИКС, 1 доза 1,5 мл (Тубы)"
* group[=].element[=].target[+].code = #119
* group[=].element[=].target[=].display = "rotavirus, monovalent"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #19356
* group[=].element[=].display = "АС-анатоксин, 2 дозы 1 мл (Ампулы)"
* group[=].element[=].target[+].code = #35
* group[=].element[=].target[=].display = "tetanus toxoid, adsorbed"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[+].source = Canonical(DMEDVaccine2CS)
* group[=].target = $air-vaccine

* group[=].element[+].code = #52804
* group[=].element[=].display = "Вакцина БЦЖ (лиофилизированная), с растворителем (Ампулы)"
* group[=].element[=].target[+].code = #BCG
* group[=].element[=].target[=].display = "BCG vaccine"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #14773
* group[=].element[=].display = "Вакцина БЦЖ (живая, аттенуированная), 10 доз (Ампулы)"
* group[=].element[=].target[+].code = #BCG
* group[=].element[=].target[=].display = "BCG vaccine"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #14774
* group[=].element[=].display = "Вакцина БЦЖ (живая, аттенуированная), 20 доз (Ампулы)"
* group[=].element[=].target[+].code = #BCG
* group[=].element[=].target[=].display = "BCG vaccine"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #30216
* group[=].element[=].display = "ХАВРИКС™ 720, 1 доза 0,5 мл (Шприцы)"
* group[=].element[=].target[+].code = #HAVJ
* group[=].element[=].target[=].display = "Havrix Junior"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #29497
* group[=].element[=].display = "ЭНЖЕРИКС™ В, 1 доза, 10 мкг, 0,5 мл (Флаконы)"
* group[=].element[=].target[+].code = #ENGP
* group[=].element[=].target[=].display = "Engerix-B (paediatric)"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #22600
* group[=].element[=].display = "ВАРИЛРИКС™, 1 доза, с растворителем (Шприцы)"
* group[=].element[=].target[+].code = #VLRIX
* group[=].element[=].target[=].display = "Varilrix"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #30265
* group[=].element[=].display = "ЦЕРВАРИКС™, 0,5 мл, 1 доза (Флаконы)"
* group[=].element[=].target[+].code = #HPVCX
* group[=].element[=].target[=].display = "Cervarix"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #30266
* group[=].element[=].display = "ЦЕРВАРИКС™, 1 мл, 2 дозы (Флаконы)"
* group[=].element[=].target[+].code = #HPVCX
* group[=].element[=].target[=].display = "Cervarix"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #6816
* group[=].element[=].display = "ГЕКСАКСИМ, 1 доза 0,5 мл (Шприцы)"
* group[=].element[=].target[+].code = #HEXAXM
* group[=].element[=].target[=].display = "Hexaxim"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #7144
* group[=].element[=].display = "Vaksigrip, 0,5 мл, предварительно заполненные шприцы (Шприцы)"
* group[=].element[=].target[+].code = #VAXGRP
* group[=].element[=].target[=].display = "Vaxigrip"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #12031
* group[=].element[=].display = "ВАКСИГРИПТЕТРА™, 1 доза 0,5 мл (Шприцы)"
* group[=].element[=].target[+].code = #VAXTET
* group[=].element[=].target[=].display = "Vaxigrip Tetra"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #6415
* group[=].element[=].display = "ИНФЛЮВАК®, 0,5 мл (Шприцы)"
* group[=].element[=].target[+].code = #INFLUV
* group[=].element[=].target[=].display = "Influvac"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #7143
* group[=].element[=].display = "Vaksigrip, 0,5 мл, предварительно заполненные шприцы (Шприцы)"
* group[=].element[=].target[+].code = #VAXGRP
* group[=].element[=].target[=].display = "Vaxigrip"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #7145
* group[=].element[=].display = "Vaksigrip, 0,5 мл, упаковка №20 (Шприцы)"
* group[=].element[=].target[+].code = #VAXGRP
* group[=].element[=].target[=].display = "Vaxigrip"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #6817
* group[=].element[=].display = "ГЕКСАКСИМ, 1 доза 0,5 мл, упаковка №10 (Флаконы)"
* group[=].element[=].target[+].code = #HEXAXM
* group[=].element[=].target[=].display = "Hexaxim"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #12907
* group[=].element[=].display = "ПРИОРИКС™, 2 дозы 1 мл, с растворителем (Ампулы)"
* group[=].element[=].target[+].code = #MMRSKB
* group[=].element[=].target[=].display = "Priorix"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #12906
* group[=].element[=].display = "ПРИОРИКС™, 1 доза 0,5 мл, с растворителем (Ампулы)"
* group[=].element[=].target[+].code = #MMRSKB
* group[=].element[=].target[=].display = "Priorix"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #12332
* group[=].element[=].display = "ПРЕВЕНАР® 13, 1 доза, предварительно заполненный шприц (Шприцы)"
* group[=].element[=].target[+].code = #PRVTH
* group[=].element[=].target[=].display = "Prevenar 13"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #3081
* group[=].element[=].display = "ПНЕВМОВАКС 23, 0,5 мл (Флаконы)"
* group[=].element[=].target[+].code = #PNEUMO
* group[=].element[=].target[=].display = "Pneumovax 23"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #10856
* group[=].element[=].display = "ПРЕВЕНАР® 13, 1 доза, упаковка №10 (Шприцы)"
* group[=].element[=].target[+].code = #PRVTH
* group[=].element[=].target[=].display = "Prevenar 13"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #30420
* group[=].element[=].display = "СИНФЛОРИКС™, 1 доза 0,5 мл (Флаконы)"
* group[=].element[=].target[+].code = #SYNFLX
* group[=].element[=].target[=].display = "Synflorix"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #30418
* group[=].element[=].display = "СИНФЛОРИКС™, 1 доза 0,5 мл, предварительно заполненные шприцы (Шприцы)"
* group[=].element[=].target[+].code = #SYNFLX
* group[=].element[=].target[=].display = "Synflorix"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #30417
* group[=].element[=].display = "СИНФЛОРИКС™, 1 доза 0,5 мл, шприцы с иглами (Шприцы)"
* group[=].element[=].target[+].code = #SYNFLX
* group[=].element[=].target[=].display = "Synflorix"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #30419
* group[=].element[=].display = "СИНФЛОРИКС™, 1 доза 0,5 мл, упаковка №10 (Флаконы)"
* group[=].element[=].target[+].code = #SYNFLX
* group[=].element[=].target[=].display = "Synflorix"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #30421
* group[=].element[=].display = "СИНФЛОРИКС™, мультидоза 2 дозы 1 мл (Флаконы)"
* group[=].element[=].target[+].code = #SYNFLX
* group[=].element[=].target[=].display = "Synflorix"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #10374
* group[=].element[=].display = "РОТАРИКС, 1 доза 1,5 мл (Тубы)"
* group[=].element[=].target[+].code = #ROTRIX
* group[=].element[=].target[=].display = "Rotarix"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #10371
* group[=].element[=].display = "РОТАРИКС, 1 доза 1,5 мл, упаковка №10 (Аппликаторы)"
* group[=].element[=].target[+].code = #ROTRIX
* group[=].element[=].target[=].display = "Rotarix"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #10372
* group[=].element[=].display = "РОТАРИКС, 1 доза 1,5 мл (Тубы)"
* group[=].element[=].target[+].code = #ROTRIX
* group[=].element[=].target[=].display = "Rotarix"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #10373
* group[=].element[=].display = "РОТАРИКС, 1 доза 1,5 мл, упаковка №10 (Тубы)"
* group[=].element[=].target[+].code = #ROTRIX
* group[=].element[=].target[=].display = "Rotarix"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #10370
* group[=].element[=].display = "РОТАРИКС, 1 доза 1,5 мл (Аппликаторы)"
* group[=].element[=].target[+].code = #ROTRIX
* group[=].element[=].target[=].display = "Rotarix"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
