ValueSet: ServiceRequestCodesVS
Id: service-request-code-vs
Title: "ServiceRequest procedures and investigations"
Description: "Defines the set of codes that may be used in ServiceRequest to specify a particular service, such as a procedure, diagnostic investigation, or panel of investigations, within the DHP ecosystem."
* ^url = "https://terminology.dhp.uz/fhir/core/ValueSet/service-request-code-vs"
* ^experimental = true
* ^extension[0].url = $valueset-supplement
* ^extension[=].valueCanonical = Canonical(ScreeningSctCS)
* ^extension[+].url = $valueset-supplement
* ^extension[=].valueCanonical = Canonical(EncounterTypeAmbulanceSCTCS)

* include codes from system $loinc where CLASSTYPE = "1"
* include codes from system lab-pan-cs
* include codes from system $sct where concept is-a #71388002
* include codes from system screening-code-cs
* include codes from system nursing-visit-purpose-cs
* include codes from valueset TXMKRadiologyVS
// Screening and patronage (home visit) services coded in SNOMED CT. Already covered by the
// procedure filter above; listed so they are named in the value set and pick up the
// Uzbek and Russian translations from ScreeningSctCS. Services with no suitable SNOMED CT
// concept stay in screening-code-cs
// or, for Nursing visit purposes, nursing-visit-purpose-cs.
* $sct#171223006 "Ischemic heart disease screening"
* $sct#408961002 "Fertility care assessment"
* $sct#171147008 "Screening for intestinal helminthiasis"
* $sct#300007000 "Screening for cardiovascular system disease"
* $sct#171183004 "Diabetes mellitus screening"
* $sct#268547008 "Screening for malignant neoplasm of breast"
* $sct#762445000 "Screening for hematological disorder"
* $sct#171149006 "Screening for malignant neoplasm of cervix"
* $sct#170549007 "Chronic disease monitoring"
* $sct#60689008 "Home care of patient"
* $sct#103740001 "Periodic physical examination"
* $sct#424525001 "Antenatal care"
* $sct#133906008 "Postpartum care"
* $sct#408987002 "Newborn care assessment"
* $sct#409027005 "Infant care assessment"
* $sct#440068009 "Home visit for newborn care and assessment"
* $sct#410620009 "Well child visit"

// Hospital referral, with translations from ScreeningSctCS, and ambulance transport, with translations from EncounterTypeAmbulanceSCTCS.
* $sct#310449005 "Referral to hospital"
* $sct#715537001 "Transportation by ambulance"

// Physiotherapy procedures with an equivalent SNOMED CT concept are ordered by that concept;
// the local codes stay in physiotherapy-procedure-cs and map to SNOMED CT in physiotherapy-procedure-to-snomed.
* $sct#46903006 "Hydrotherapy"
* $sct#439352000 "Taking medicated bath"
* $sct#20185002 "Contrast water bath hydrotherapy"
* $sct#113133001 "Hydrotherapy with whirlpool bath"
* $sct#4827002 "Shower hydrotherapy"
* $sct#313129006 "Constant direct current therapy"
* $sct#702808009 "Aerosol therapy"
* $sct#169421008 "Infrared radiation therapy"
* $sct#229558009 "Interferential therapy"
* $sct#231088001 "Laser acupuncture"
* $sct#51998003 "Therapeutic exercise"
* $sct#387854002 "Massage physiotherapy"
* $sct#57485005 "Oxygen therapy"
* $sct#47902005 "Microwave diathermy"
* $sct#31394004 "Light therapy"
* $sct#69446009 "Skeletal traction"
* $sct#266694003 "Heat therapy"
* $sct#49913004 "Ultrashort wave diathermy"
* $sct#89002000 "Therapeutic ultrasound"
* $sct#363695005 "Ultraviolet light therapy"
* $sct#229557004 "Phonophoresis therapy"
* $sct#91480001 "Iontophoresis procedure"
* $sct#57942008 "Therapeutic electrical stimulation"
// Physiotherapy procedures with no equivalent SNOMED CT concept
* include physiotherapy-procedure-cs#proce-0001-00001 "Amplipulsterapiya (sinusoidal modulyatsiyalangan toklar bilan davolash)"
* include physiotherapy-procedure-cs#proce-0001-00002 "Aeroionoterapiya"
* include physiotherapy-procedure-cs#proce-0001-00003 "Baroterapiya"
* include physiotherapy-procedure-cs#proce-0001-00006 "Gidrogalvanik vannalar"
* include physiotherapy-procedure-cs#proce-0001-00007 "Mineral vannalar"
* include physiotherapy-procedure-cs#proce-0001-00008 "Vodorod sulfidli vannalar"
* include physiotherapy-procedure-cs#proce-0001-00009 "Radonli vannalar"
* include physiotherapy-procedure-cs#proce-0001-00010 "Gazli vannalar (kislorodli, karbonat angidridli, azotli)"
* include physiotherapy-procedure-cs#proce-0001-00011 "Xushbo‘y moddali vannalar"
* include physiotherapy-procedure-cs#proce-0001-00014 "Quruq havo vannalari"
* include physiotherapy-procedure-cs#proce-0001-00015 "Shifobaxsh balchiqli vannalar"
* include physiotherapy-procedure-cs#proce-0001-00016 "Havo pufakchali (marvaridli) vannalar"
* include physiotherapy-procedure-cs#proce-0001-00017 "Suv ostida ichakni yuvish vannasi"
* include physiotherapy-procedure-cs#proce-0001-00018 "Yod-bromli vanna"
* include physiotherapy-procedure-cs#proce-0001-00019 "Qum vannalari"
* include physiotherapy-procedure-cs#proce-0001-00021 "Suv osti dush-massaji"
* include physiotherapy-procedure-cs#proce-0001-00022 "Suv ostida umurtqa pog‘onasini tortish"
* include physiotherapy-procedure-cs#proce-0001-00024 "Gelioterapiya (quyosh nuri bilan davolash)"
* include physiotherapy-procedure-cs#proce-0001-00025 "Gipoksiterapiya"
* include physiotherapy-procedure-cs#proce-0001-00026 "Balchiq bilan davolash (peloidoterapiya)"
* include physiotherapy-procedure-cs#proce-0001-00027 "Galoterapiya (tuz aerozoli bilan davolash)"
* include physiotherapy-procedure-cs#proce-0001-00028 "Galvanobalchiq terapiyasi"
* include physiotherapy-procedure-cs#proce-0001-00029 "Balchiqli induktotermiya"
* include physiotherapy-procedure-cs#proce-0001-00030 "Pelofonoterapiya"
* include physiotherapy-procedure-cs#proce-0001-00031 "Darsonvalizatsiya"
* include physiotherapy-procedure-cs#proce-0001-00032 "Detsimetr to‘lqinli terapiya (DMV-terapiya)"
* include physiotherapy-procedure-cs#proce-0001-00033 "Diadinamik toklar bilan davolash (DDT)"
* include physiotherapy-procedure-cs#proce-0001-00034 "Duodenal zondlash"
* include physiotherapy-procedure-cs#proce-0001-00035 "Induktotermiya"
* include physiotherapy-procedure-cs#proce-0001-00039 "Kislorod chodirida kislorod terapiyasi"
* include physiotherapy-procedure-cs#proce-0001-00040 "O‘ta yuqori chastotali millimetr to‘lqinli terapiya (KVCh-terapiya)"
* include physiotherapy-procedure-cs#proce-0001-00041 "Lazer terapiyasi"
* include physiotherapy-procedure-cs#proce-0001-00044 "Magnitoterapiya"
* include physiotherapy-procedure-cs#proce-0001-00045 "Magnitopunktura"
* include physiotherapy-procedure-cs#proce-0001-00047 "Kriomassaj"
* include physiotherapy-procedure-cs#proce-0001-00048 "Vakuumli massaj"
* include physiotherapy-procedure-cs#proce-0001-00049 "Ultrabinafsha nurlanish uchun biodozani aniqlash"
* include physiotherapy-procedure-cs#proce-0001-00050 "Ozokerit bilan davolash"
* include physiotherapy-procedure-cs#proce-0001-00052 "Parafin bilan davolash"
* include physiotherapy-procedure-cs#proce-0001-00053 "Santimetr to‘lqinli terapiya (SMV-terapiya)"
* include physiotherapy-procedure-cs#proce-0001-00056 "Yorug‘lik vannasi"
* include physiotherapy-procedure-cs#proce-0001-00059 "Tyubaj (zondsiz o‘t ajralishini rag‘batlantirish)"
* include physiotherapy-procedure-cs#proce-0001-00060 "Umurtqa pog‘onasini traksion tortish"
* include physiotherapy-procedure-cs#proce-0001-00061 "Ultratonoterapiya (UTT)"
* include physiotherapy-procedure-cs#proce-0001-00065 "Ultrabinafsha nurlanish. PUVA vannalari"
* include physiotherapy-procedure-cs#proce-0001-00066 "Ultrabinafsha nurlanish. Tubus-kvars"
* include physiotherapy-procedure-cs#proce-0001-00067 "Franklinizatsiya"
* include physiotherapy-procedure-cs#proce-0001-00069 "Flyuktuorizatsiya"
* include physiotherapy-procedure-cs#proce-0001-00071 "Elektrosuyqu terapiyasi"
* include physiotherapy-procedure-cs#proce-0001-00072 "Elektrotrankvilizatsiya"
* include codes from system DHPPhysiotherapyServiceCS
