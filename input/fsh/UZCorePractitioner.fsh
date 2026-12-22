Profile: UZCorePractitioner
Parent: Practitioner
Id: uz-core-practitioner
Title: "UZ Core Practitioner"
Description: "Uzbekistan Core Practitioner profile, used to define healthcare practitioners"
* ^experimental = true
* ^status = #active
* ^date = "2025-03-05"
* ^publisher = "Uzinfocom"

* identifier MS
* identifier.use from IdentifierUseVS (required)
* identifier.type from IdentifierTypeVS (required)
* identifier ^slicing.discriminator.type = #value
* identifier ^slicing.discriminator.path = "system"
* identifier ^slicing.rules = #open
* identifier ^slicing.description = "Ways a practitioner can be identified"
* identifier ^slicing.ordered = false
* identifier contains nationalId 0..1 MS

* identifier[nationalId]
  * ^short = "PINFL of the practitioner"
  * system 1..1 MS
  * system = $nationaluniqueID
  * type 1..1 MS
  * type = $identifier-type#NI "National unique individual identifier"
  * use = #official
  * value 1..1 MS

* active MS
* name MS
  * use and text and family and given and suffix and period MS
  * use from NameUseVS (required)
* insert MultilingualHumanName
* telecom MS
  * system and value and use and rank and period MS
  * system from ContactPointSystemVS (required)
* gender MS
  * extension contains GenderOtherUZ named gender-other 0..1 MS
* obeys uzcore-gender-other-2
* birthDate MS
* deceasedDateTime and deceasedBoolean MS
* insert IntAndUzAddressRules
* photo MS
  * url and size MS
* qualification MS
  * identifier MS
    * ^short = "Certificate number"
    * ^comment = "For a specialist certificate issued by the Ministry of Health, use the system https://dhp.uz/fhir/core/sid/pro/uz/specialist-certificate and put the series followed by the number, without separators (e.g. CA123456), in value."
    * system and value MS
  * code and period and issuer MS
  * code from LicenseCertificateVS (required)
  * code.text MS
    * ^short = "Specialty, qualification category and medical role as free text"
    * ^comment = "Until these are coded, describe the certificate in plain text, e.g. 'Psixiatriya, oliy toifa, shifokor'. Add translations to other languages with the translation extension."
    * extension contains $translation-extension named translation 0..* MS
    * extension[translation] ^short = "Specialty, qualification category and medical role in other languages"
  * period
    * ^short = "Date of issue (start) and end of validity (end)"

Instance: example-practitioner
InstanceOf: UZCorePractitioner
Description: "Example of a practitioner"
Usage: #example
* language = #uz
* identifier[nationalId]
  * value = "90000000000006"
* active = true
* name
  * use = #official
  * text = "Rahimova Dilnoza Akmalovna"
    * extension[translation]
      * extension[lang].valueCode = #ru
      * extension[content].valueString = "Рахимова Дилноза Акмаловна"
  * family = "Rahimova"
    * extension[translation]
      * extension[lang].valueCode = #ru
      * extension[content].valueString = "Рахимова"
  * given = "Dilnoza"
    * extension[translation]
      * extension[lang].valueCode = #ru
      * extension[content].valueString = "Дилноза"
  * suffix = "Akmalovna"
    * extension[translation]
      * extension[lang].valueCode = #ru
      * extension[content].valueString = "Акмаловна"
* telecom
  * system = #phone
  * value = "975555555"
  * use = #mobile
* gender = #female
* birthDate = "1985-05-06"
* deceasedBoolean = true
* address
  * use = #temp
  * type = #physical
  * line = "mahallasi Dilobod, Katortol ko'chasi, 9-uy, 15-xonadon"
  * city = "22070033"
  * district = "1703217"
  * country = "182"
* photo
  * contentType = #image/png
  * data = "iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAQAAAC1HAwCAAAAC0lEQVR42mP8/x8AAusB9Wl2n1cAAAAASUVORK5CYII="
  * size = 68
* qualification[0]
  * code = $qualification-codes#DIP
  * issuer = Reference(example-organization)
* qualification[+]
  * identifier
    * system = $specialist-certificate
    * value = "CA123456"
  * code = $qualification-codes#CER "Certificate"
  * code.text = "Psixiatriya, oliy toifa, shifokor"
  * code.text.extension[+].url = $translation-extension
  * code.text.extension[=].extension[0].url = "lang"
  * code.text.extension[=].extension[=].valueCode = #ru
  * code.text.extension[=].extension[+].url = "content"
  * code.text.extension[=].extension[=].valueString = "Психиатрия, высшая категория, врач"
  * code.text.extension[+].url = $translation-extension
  * code.text.extension[=].extension[0].url = "lang"
  * code.text.extension[=].extension[=].valueCode = #en
  * code.text.extension[=].extension[+].url = "content"
  * code.text.extension[=].extension[=].valueString = "Psychiatry, higher category, doctor"
  * period
    * start = "2025-03-10"
    * end = "2030-03-10"

Instance: example-practitioner-gender-other
InstanceOf: UZCorePractitioner
Description: "Example of a practitioner with a gender extension"
Usage: #example
* language = #uz
* identifier[nationalId]
  * value = "90000000000007"
* active = true
* gender = #other
* gender.extension[gender-other].valueCoding = GenderOtherCS#regis0007.00005 "Jinsni erkakka o'zgartirdi"

Instance: example-patronage-nurse
InstanceOf: UZCorePractitioner
Title: "Example UZ Core Practitioner - Patronage Nurse"
Description: "A family polyclinic patronage nurse who visits newborns at home"
Usage: #example
* language = #uz
* identifier[nationalId]
  * value = "90000000000004"
* active = true
* name
  * use = #official
  * text = "Yusupova Malika Rustamovna"
  * family = "Yusupova"
  * given = "Malika"
  * suffix = "Rustamovna"
* gender = #female

Instance: example-physiotherapist
InstanceOf: UZCorePractitioner
Title: "Example UZ Core Practitioner - Physiotherapist"
Description: "A physiotherapy doctor who plans and carries out therapeutic massage courses"
Usage: #example
* language = #uz
* identifier[nationalId]
  * value = "90000000000002"
* active = true
* name
  * use = #official
  * text = "Ivanov Pavel Sergeyevich"
  * family = "Ivanov"
  * given = "Pavel"
  * suffix = "Sergeyevich"
* gender = #male

Instance: example-internist
InstanceOf: UZCorePractitioner
Title: "Example UZ Core Practitioner - Internist"
Description: "An internist who examines blood donors and lifts their medical deferrals"
Usage: #example
* language = #uz
* identifier[nationalId]
  * value = "90000000000008"
* active = true
* name
  * use = #official
  * text = "Karimov Bobur Rustamovich"
  * family = "Karimov"
  * given = "Bobur"
  * suffix = "Rustamovich"
* gender = #male

Instance: example-general-practitioner
InstanceOf: UZCorePractitioner
Title: "Example UZ Core Practitioner - General Practitioner"
Description: "A general practitioner at a family polyclinic whose visits patients book online"
Usage: #example
* language = #uz
* identifier[nationalId]
  * value = "90000000000009"
* active = true
* name
  * use = #official
  * text = "Yusupova Nodira Alisherovna"
  * family = "Yusupova"
  * given = "Nodira"
  * suffix = "Alisherovna"
* gender = #female

Instance: example-hospital-internist
InstanceOf: UZCorePractitioner
Title: "Example UZ Core Practitioner - Hospital Internist"
Description: "An internist in the inpatient department of a city medical association who treats patients during a hospital stay and writes their discharge summaries"
Usage: #example
* language = #uz
* identifier[nationalId]
  * value = "90000000000010"
* active = true
* name
  * use = #official
  * text = "Rahimova Dilnoza Akmalovna"
  * family = "Rahimova"
  * given = "Dilnoza"
  * suffix = "Akmalovna"
* gender = #female

Instance: example-ambulance-doctor
InstanceOf: UZCorePractitioner
Title: "Example UZ Core Practitioner - Ambulance Doctor"
Description: "An emergency physician in an ambulance crew who records the call card in the ambulance dispatch system"
Usage: #example
* language = #uz
* identifier[nationalId]
  * value = "90000000000011"
* active = true
* name
  * use = #official
  * text = "Tursunov Jasur Odilovich"
  * family = "Tursunov"
  * given = "Jasur"
  * suffix = "Odilovich"
* gender = #male
