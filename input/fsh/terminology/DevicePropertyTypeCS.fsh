CodeSystem: DevicePropertyTypeCS
Id: device-property-type-cs
Title: "Device property type"
Description: "Medical device property types from the Pharmaceutical Committee medical device registry: registry flags, shelf life, risk class, manufacturer country, country of origin and physical properties (physical_properties.property_id). This guide carries part of the registry list; the full, current list is on the DHP platform."

* insert OriginalCodeSystemDraft(device-property-type-cs)
* ^content = #fragment

* #sterile "Sterillik"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Стерильность"
  * ^designation[+].language = #en
  * ^designation[=].value = "Sterile"

* #invasive "Invazivlik"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Инвазивность"
  * ^designation[+].language = #en
  * ^designation[=].value = "Invasive"

* #measuring "O'lchash funksiyasi"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Измерительная функция"
  * ^designation[+].language = #en
  * ^designation[=].value = "Measuring function"

* #contains-medicinal-substance "Tarkibida dori moddasi bor"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Содержит лекарственное вещество"
  * ^designation[+].language = #en
  * ^designation[=].value = "Contains a medicinal substance"

* #shelf-life "Yaroqlilik muddati"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Срок годности"
  * ^designation[+].language = #en
  * ^designation[=].value = "Shelf life"

* #manufacturer-country "Ishlab chiqaruvchi mamlakati"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Страна производителя"
  * ^designation[+].language = #en
  * ^designation[=].value = "Manufacturer country"

* #country-of-origin "Ishlab chiqarilgan mamlakat"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Страна производства"
  * ^designation[+].language = #en
  * ^designation[=].value = "Country of origin"

* #risk-class "Xavf sinfi"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Класс риска"
  * ^designation[+].language = #en
  * ^designation[=].value = "Risk class"

* #21 "O'lcham"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Размер"
  * ^designation[+].language = #en
  * ^designation[=].value = "Size"

* #41 "Uzunlik"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Длина"
  * ^designation[+].language = #en
  * ^designation[=].value = "Length"

* #42 "Massa"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Масса"
  * ^designation[+].language = #en
  * ^designation[=].value = "Mass"

* #44 "Elektr toki (elektr toki kuchi)"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Электрический ток (сила электрического тока)"
  * ^designation[+].language = #en
  * ^designation[=].value = "Electric current"

* #45 "Termodinamik harorat"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Термодинамическая температура"
  * ^designation[+].language = #en
  * ^designation[=].value = "Thermodynamic temperature"

* #46 "Modda miqdori"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Количество вещества"
  * ^designation[+].language = #en
  * ^designation[=].value = "Amount of substance"

* #48 "Yuza"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Площадь"
  * ^designation[+].language = #en
  * ^designation[=].value = "Area"

* #49 "Hajm (sig'im)"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Объём (вместимость)"
  * ^designation[+].language = #en
  * ^designation[=].value = "Volume (capacity)"

* #50 "Tezlik"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Скорость"
  * ^designation[+].language = #en
  * ^designation[=].value = "Speed"

* #53 "Solishtirma hajm"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Удельный объём"
  * ^designation[+].language = #en
  * ^designation[=].value = "Specific volume"

* #54 "Zichlik"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Плотность"
  * ^designation[+].language = #en
  * ^designation[=].value = "Density"

* #57 "Komponentning molyar konsentratsiyasi"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Молярная концентрация компонента"
  * ^designation[+].language = #en
  * ^designation[=].value = "Molar concentration of component"

* #59 "Yassi burchak"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Плоский угол"
  * ^designation[+].language = #en
  * ^designation[=].value = "Plane angle"

* #60 "Fazoviy burchak"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Телесный угол"
  * ^designation[+].language = #en
  * ^designation[=].value = "Solid angle"

* #61 "Kuch"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Сила"
  * ^designation[+].language = #en
  * ^designation[=].value = "Force"

* #62 "Bosim"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Давление"
  * ^designation[+].language = #en
  * ^designation[=].value = "Pressure"

* #65 "Dinamik qovushqoqlik"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Динамическая вязкость"
  * ^designation[+].language = #en
  * ^designation[=].value = "Dynamic viscosity"

* #66 "Chastota"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Частота"
  * ^designation[+].language = #en
  * ^designation[=].value = "Frequency"

* #68 "Quvvat"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Мощность"
  * ^designation[+].language = #en
  * ^designation[=].value = "Power"

* #70 "Elektr kuchlanishi"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Электрическое напряжение"
  * ^designation[+].language = #en
  * ^designation[=].value = "Electric voltage"

* #72 "Elektr qarshiligi"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Электрическое сопротивление"
  * ^designation[+].language = #en
  * ^designation[=].value = "Electrical resistance"

* #73 "Elektr o'tkazuvchanlik"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Электрическая проводимость"
  * ^designation[+].language = #en
  * ^designation[=].value = "Electrical conductance"

* #75 "Magnit oqimi zichligi (magnit induksiyasi)"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Плотность магнитного потока (магнитная индукция)"
  * ^designation[+].language = #en
  * ^designation[=].value = "Magnetic flux density (magnetic induction)"

* #79 "Elektr maydon kuchlanganligi"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Напряжённость электрического поля"
  * ^designation[+].language = #en
  * ^designation[=].value = "Electric field strength"

* #85 "Energiya oqimining sirt zichligi"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Поверхностная плотность потока энергии"
  * ^designation[+].language = #en
  * ^designation[=].value = "Energy flux density"

* #96 "Yoritilganlik"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Освещённость"
  * ^designation[+].language = #en
  * ^designation[=].value = "Illuminance"

* #121 "Virus zarralari"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Вирусные частицы"
  * ^designation[+].language = #en
  * ^designation[=].value = "Viral particles"

* #141 "Kenglik"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Ширина"
  * ^designation[+].language = #en
  * ^designation[=].value = "Width"

* #142 "Qalinlik"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Толщина"
  * ^designation[+].language = #en
  * ^designation[=].value = "Thickness"

* #161 "Diametr"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Диаметр"
  * ^designation[+].language = #en
  * ^designation[=].value = "Diameter"

* #201 "Balandlik"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Высота"
  * ^designation[+].language = #en
  * ^designation[=].value = "Height"

* #202 "Masofa"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Расстояние"
  * ^designation[+].language = #en
  * ^designation[=].value = "Distance"

* #221 "Optik burchak"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Оптический угол"
  * ^designation[+].language = #en
  * ^designation[=].value = "Optical angle"

* #241 "Distal diametr"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Диаметр дистальный"
  * ^designation[+].language = #en
  * ^designation[=].value = "Distal diameter"

* #242 "Proksimal diametr"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Диаметр проксимальный"
  * ^designation[+].language = #en
  * ^designation[=].value = "Proximal diameter"

* #261 "Ichki diametr"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Внутренний диаметр"
  * ^designation[+].language = #en
  * ^designation[=].value = "Inner diameter"

* #262 "Tashqi diametr"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Внешний диаметр"
  * ^designation[+].language = #en
  * ^designation[=].value = "Outer diameter"

* #281 "Radius"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Радиус"
  * ^designation[+].language = #en
  * ^designation[=].value = "Radius"

* #301 "Naysimon in'eksiya va biopsiya ignalarining tashqi diametri"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Наружный диаметр трубчатых инъекционных, биопсийных игл"
  * ^designation[+].language = #en
  * ^designation[=].value = "Outer diameter of tubular injection and biopsy needles"

* #302 "Yuqori kenglik"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Верхняя ширина"
  * ^designation[+].language = #en
  * ^designation[=].value = "Upper width"

* #303 "Pastki kenglik"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Нижняя ширина"
  * ^designation[+].language = #en
  * ^designation[=].value = "Lower width"

* #321 "Santimetr"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Сантиметр"
  * ^designation[+].language = #en
  * ^designation[=].value = "Centimetre"

* #342 "Dizayn"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Дизайн"
  * ^designation[+].language = #en
  * ^designation[=].value = "Design"

* #361 "Optik egrilik"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Оптическая кривизна"
  * ^designation[+].language = #en
  * ^designation[=].value = "Optical curvature"

* #362 "Optik kuch"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Оптическая сила"
  * ^designation[+].language = #en
  * ^designation[=].value = "Optical power"

* #381 "Optik diametr"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Оптический диаметр"
  * ^designation[+].language = #en
  * ^designation[=].value = "Optical diameter"

* #382 "Umumiy uzunlik"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Общая длина"
  * ^designation[+].language = #en
  * ^designation[=].value = "Overall length"

* #401 "Konsentratsiya"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Концентрация"
  * ^designation[+].language = #en
  * ^designation[=].value = "Concentration"

* #421 "Bazaviy egrilik"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Базовая кривизна"
  * ^designation[+].language = #en
  * ^designation[=].value = "Base curve"

* #461 "French shkalasi bo'yicha o'lcham"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Размер по шкале French"
  * ^designation[+].language = #en
  * ^designation[=].value = "French scale size"

* #462 "Uchlikning tashqi diametri"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Наружный диаметр наконечника"
  * ^designation[+].language = #en
  * ^designation[=].value = "Tip outer diameter"

* #463 "Naycha uzunligi"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Длина трубки"
  * ^designation[+].language = #en
  * ^designation[=].value = "Tube length"

* #481 "Ballon diametri"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Диаметр баллона"
  * ^designation[+].language = #en
  * ^designation[=].value = "Balloon diameter"

* #482 "Ballon uzunligi"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Длина баллона"
  * ^designation[+].language = #en
  * ^designation[=].value = "Balloon length"
