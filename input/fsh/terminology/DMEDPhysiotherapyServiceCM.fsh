Instance: dmed-physiotherapy-service-to-dhp-cm
InstanceOf: ConceptMap
Usage: #definition
Title: "Temporary DMED to DHP physiotherapy service mapping"
Description: "Maps DMED physiotherapy service codes to the codes the national procedure and ServiceRequest ValueSets use: SNOMED CT or PhysiotherapyProcedureCS where they already have the service, and DHP physiotherapy service codes otherwise. A DMED service that only adds a body area, drug, device or session count maps to the general service as source-is-narrower-than-target. When multiple DMED entries share a label with one service, the map records an association pending confirmation that the DMED entries denote the same service. The repeat TERMU procedure is related to the DHP TERMU procedure; the DMED catalog does not document a parent-child relationship."
* url = "https://terminology.dhp.uz/fhir/core/ConceptMap/dmed-physiotherapy-service-to-dhp-cm"
* name = "DMEDPhysiotherapyServiceToDHP"
* status = #draft
* experimental = true
* publisher = "Uzinfocom"

* group[0].source = Canonical(DMEDPhysiotherapyServiceCS)
* group[=].target = $sct

* group[=].element[+].code = #6818
* group[=].element[=].target[0].code = #91480001
* group[=].element[=].target[0].display = "Iontophoresis procedure"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #7052
* group[=].element[=].target[0].code = #91480001
* group[=].element[=].target[0].display = "Iontophoresis procedure"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #7097
* group[=].element[=].target[0].code = #57942008
* group[=].element[=].target[0].display = "Therapeutic electrical stimulation"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #7109
* group[=].element[=].target[0].code = #702808009
* group[=].element[=].target[0].display = "Aerosol therapy"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #7110
* group[=].element[=].target[0].code = #387854002
* group[=].element[=].target[0].display = "Massage physiotherapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #7112
* group[=].element[=].target[0].code = #89002000
* group[=].element[=].target[0].display = "Therapeutic ultrasound"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #7113
* group[=].element[=].target[0].code = #169421008
* group[=].element[=].target[0].display = "Infrared radiation therapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #5147
* group[=].element[=].target[0].code = #51998003
* group[=].element[=].target[0].display = "Therapeutic exercise"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #7339
* group[=].element[=].target[0].code = #229558009
* group[=].element[=].target[0].display = "Interferential therapy"
* group[=].element[=].target[0].relationship = #equivalent

* group[=].element[+].code = #7343
* group[=].element[=].target[0].code = #57942008
* group[=].element[=].target[0].display = "Therapeutic electrical stimulation"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #7346
* group[=].element[=].target[0].code = #57942008
* group[=].element[=].target[0].display = "Therapeutic electrical stimulation"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #5150
* group[=].element[=].target[0].code = #387854002
* group[=].element[=].target[0].display = "Massage physiotherapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #21377
* group[=].element[=].target[0].code = #91480001
* group[=].element[=].target[0].display = "Iontophoresis procedure"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #21379
* group[=].element[=].target[0].code = #89002000
* group[=].element[=].target[0].display = "Therapeutic ultrasound"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #22155
* group[=].element[=].target[0].code = #91480001
* group[=].element[=].target[0].display = "Iontophoresis procedure"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #21380
* group[=].element[=].target[0].code = #49913004
* group[=].element[=].target[0].display = "Ultrashort wave diathermy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #22156
* group[=].element[=].target[0].code = #89002000
* group[=].element[=].target[0].display = "Therapeutic ultrasound"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #22159
* group[=].element[=].target[0].code = #363695005
* group[=].element[=].target[0].display = "Ultraviolet light therapy"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #22161
* group[=].element[=].target[0].code = #31394004
* group[=].element[=].target[0].display = "Light therapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #22157
* group[=].element[=].target[0].code = #49913004
* group[=].element[=].target[0].display = "Ultrashort wave diathermy"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #21079
* group[=].element[=].target[0].code = #91480001
* group[=].element[=].target[0].display = "Iontophoresis procedure"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #21086
* group[=].element[=].target[0].code = #31394004
* group[=].element[=].target[0].display = "Light therapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #9731
* group[=].element[=].target[0].code = #89002000
* group[=].element[=].target[0].display = "Therapeutic ultrasound"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #9728
* group[=].element[=].target[0].code = #91480001
* group[=].element[=].target[0].display = "Iontophoresis procedure"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #9729
* group[=].element[=].target[0].code = #266694003
* group[=].element[=].target[0].display = "Heat therapy"
* group[=].element[=].target[0].relationship = #equivalent

* group[=].element[+].code = #9732
* group[=].element[=].target[0].code = #49913004
* group[=].element[=].target[0].display = "Ultrashort wave diathermy"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #9943
* group[=].element[=].target[0].code = #387854002
* group[=].element[=].target[0].display = "Massage physiotherapy"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #10894
* group[=].element[=].target[0].code = #91480001
* group[=].element[=].target[0].display = "Iontophoresis procedure"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #9942
* group[=].element[=].target[0].code = #387854002
* group[=].element[=].target[0].display = "Massage physiotherapy"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #10898
* group[=].element[=].target[0].code = #702808009
* group[=].element[=].target[0].display = "Aerosol therapy"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #10907
* group[=].element[=].target[0].code = #57942008
* group[=].element[=].target[0].display = "Therapeutic electrical stimulation"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #10897
* group[=].element[=].target[0].code = #702808009
* group[=].element[=].target[0].display = "Aerosol therapy"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #10912
* group[=].element[=].target[0].code = #387854002
* group[=].element[=].target[0].display = "Massage physiotherapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #10910
* group[=].element[=].target[0].code = #387854002
* group[=].element[=].target[0].display = "Massage physiotherapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #10914
* group[=].element[=].target[0].code = #387854002
* group[=].element[=].target[0].display = "Massage physiotherapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #10915
* group[=].element[=].target[0].code = #387854002
* group[=].element[=].target[0].display = "Massage physiotherapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #10916
* group[=].element[=].target[0].code = #387854002
* group[=].element[=].target[0].display = "Massage physiotherapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #10918
* group[=].element[=].target[0].code = #387854002
* group[=].element[=].target[0].display = "Massage physiotherapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #10919
* group[=].element[=].target[0].code = #387854002
* group[=].element[=].target[0].display = "Massage physiotherapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #10955
* group[=].element[=].target[0].code = #51998003
* group[=].element[=].target[0].display = "Therapeutic exercise"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #10948
* group[=].element[=].target[0].code = #4827002
* group[=].element[=].target[0].display = "Shower hydrotherapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #10964
* group[=].element[=].target[0].code = #51998003
* group[=].element[=].target[0].display = "Therapeutic exercise"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #11230
* group[=].element[=].target[0].code = #387854002
* group[=].element[=].target[0].display = "Massage physiotherapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #11636
* group[=].element[=].target[0].code = #89002000
* group[=].element[=].target[0].display = "Therapeutic ultrasound"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #11227
* group[=].element[=].target[0].code = #91480001
* group[=].element[=].target[0].display = "Iontophoresis procedure"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #6543
* group[=].element[=].target[0].code = #91480001
* group[=].element[=].target[0].display = "Iontophoresis procedure"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #11231
* group[=].element[=].target[0].code = #387854002
* group[=].element[=].target[0].display = "Massage physiotherapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #6
* group[=].element[=].target[0].code = #91480001
* group[=].element[=].target[0].display = "Iontophoresis procedure"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #13261
* group[=].element[=].target[0].code = #91480001
* group[=].element[=].target[0].display = "Iontophoresis procedure"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #13268
* group[=].element[=].target[0].code = #49913004
* group[=].element[=].target[0].display = "Ultrashort wave diathermy"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #13272
* group[=].element[=].target[0].code = #89002000
* group[=].element[=].target[0].display = "Therapeutic ultrasound"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #13368
* group[=].element[=].target[0].code = #91480001
* group[=].element[=].target[0].display = "Iontophoresis procedure"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #13372
* group[=].element[=].target[0].code = #49913004
* group[=].element[=].target[0].display = "Ultrashort wave diathermy"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #13375
* group[=].element[=].target[0].code = #89002000
* group[=].element[=].target[0].display = "Therapeutic ultrasound"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #13376
* group[=].element[=].target[0].code = #91480001
* group[=].element[=].target[0].display = "Iontophoresis procedure"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #6754
* group[=].element[=].target[0].code = #91480001
* group[=].element[=].target[0].display = "Iontophoresis procedure"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #7121
* group[=].element[=].target[0].code = #51998003
* group[=].element[=].target[0].display = "Therapeutic exercise"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #13515
* group[=].element[=].target[0].code = #89002000
* group[=].element[=].target[0].display = "Therapeutic ultrasound"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #13517
* group[=].element[=].target[0].code = #91480001
* group[=].element[=].target[0].display = "Iontophoresis procedure"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #17370
* group[=].element[=].target[0].code = #313129006
* group[=].element[=].target[0].display = "Constant direct current therapy"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #17374
* group[=].element[=].target[0].code = #89002000
* group[=].element[=].target[0].display = "Therapeutic ultrasound"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #21065
* group[=].element[=].target[0].code = #49913004
* group[=].element[=].target[0].display = "Ultrashort wave diathermy"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #21075
* group[=].element[=].target[0].code = #702808009
* group[=].element[=].target[0].display = "Aerosol therapy"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #21081
* group[=].element[=].target[0].code = #89002000
* group[=].element[=].target[0].display = "Therapeutic ultrasound"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #35847
* group[=].element[=].target[0].code = #91480001
* group[=].element[=].target[0].display = "Iontophoresis procedure"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #9510
* group[=].element[=].target[0].code = #387854002
* group[=].element[=].target[0].display = "Massage physiotherapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #9514
* group[=].element[=].target[0].code = #387854002
* group[=].element[=].target[0].display = "Massage physiotherapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #9512
* group[=].element[=].target[0].code = #387854002
* group[=].element[=].target[0].display = "Massage physiotherapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #24450
* group[=].element[=].target[0].code = #387854002
* group[=].element[=].target[0].display = "Massage physiotherapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #22163
* group[=].element[=].target[0].code = #702808009
* group[=].element[=].target[0].display = "Aerosol therapy"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #22183
* group[=].element[=].target[0].code = #91480001
* group[=].element[=].target[0].display = "Iontophoresis procedure"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #22185
* group[=].element[=].target[0].code = #89002000
* group[=].element[=].target[0].display = "Therapeutic ultrasound"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #22197
* group[=].element[=].target[0].code = #31394004
* group[=].element[=].target[0].display = "Light therapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #22202
* group[=].element[=].target[0].code = #702808009
* group[=].element[=].target[0].display = "Aerosol therapy"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #22697
* group[=].element[=].target[0].code = #91480001
* group[=].element[=].target[0].display = "Iontophoresis procedure"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #22698
* group[=].element[=].target[0].code = #89002000
* group[=].element[=].target[0].display = "Therapeutic ultrasound"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #22700
* group[=].element[=].target[0].code = #49913004
* group[=].element[=].target[0].display = "Ultrashort wave diathermy"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #28982
* group[=].element[=].target[0].code = #363695005
* group[=].element[=].target[0].display = "Ultraviolet light therapy"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #23739
* group[=].element[=].target[0].code = #363695005
* group[=].element[=].target[0].display = "Ultraviolet light therapy"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #35877
* group[=].element[=].target[0].code = #702808009
* group[=].element[=].target[0].display = "Aerosol therapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #23747
* group[=].element[=].target[0].code = #49913004
* group[=].element[=].target[0].display = "Ultrashort wave diathermy"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #23750
* group[=].element[=].target[0].code = #89002000
* group[=].element[=].target[0].display = "Therapeutic ultrasound"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #23755
* group[=].element[=].target[0].code = #31394004
* group[=].element[=].target[0].display = "Light therapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #23761
* group[=].element[=].target[0].code = #91480001
* group[=].element[=].target[0].display = "Iontophoresis procedure"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #35879
* group[=].element[=].target[0].code = #4827002
* group[=].element[=].target[0].display = "Shower hydrotherapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #28984
* group[=].element[=].target[0].code = #89002000
* group[=].element[=].target[0].display = "Therapeutic ultrasound"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #23890
* group[=].element[=].target[0].code = #31394004
* group[=].element[=].target[0].display = "Light therapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #23898
* group[=].element[=].target[0].code = #91480001
* group[=].element[=].target[0].display = "Iontophoresis procedure"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #23912
* group[=].element[=].target[0].code = #89002000
* group[=].element[=].target[0].display = "Therapeutic ultrasound"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #23914
* group[=].element[=].target[0].code = #51998003
* group[=].element[=].target[0].display = "Therapeutic exercise"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #23915
* group[=].element[=].target[0].code = #89002000
* group[=].element[=].target[0].display = "Therapeutic ultrasound"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #23925
* group[=].element[=].target[0].code = #387854002
* group[=].element[=].target[0].display = "Massage physiotherapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #23927
* group[=].element[=].target[0].code = #387854002
* group[=].element[=].target[0].display = "Massage physiotherapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #23928
* group[=].element[=].target[0].code = #387854002
* group[=].element[=].target[0].display = "Massage physiotherapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #23929
* group[=].element[=].target[0].code = #387854002
* group[=].element[=].target[0].display = "Massage physiotherapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #28986
* group[=].element[=].target[0].code = #49913004
* group[=].element[=].target[0].display = "Ultrashort wave diathermy"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #24451
* group[=].element[=].target[0].code = #387854002
* group[=].element[=].target[0].display = "Massage physiotherapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #24452
* group[=].element[=].target[0].code = #387854002
* group[=].element[=].target[0].display = "Massage physiotherapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #10884
* group[=].element[=].target[0].code = #363695005
* group[=].element[=].target[0].display = "Ultraviolet light therapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #10880
* group[=].element[=].target[0].code = #89002000
* group[=].element[=].target[0].display = "Therapeutic ultrasound"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #13752
* group[=].element[=].target[0].code = #91480001
* group[=].element[=].target[0].display = "Iontophoresis procedure"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #24379
* group[=].element[=].target[0].code = #20185002
* group[=].element[=].target[0].display = "Contrast water bath hydrotherapy"
* group[=].element[=].target[0].relationship = #equivalent

* group[=].element[+].code = #24417
* group[=].element[=].target[0].code = #387854002
* group[=].element[=].target[0].display = "Massage physiotherapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #24433
* group[=].element[=].target[0].code = #387854002
* group[=].element[=].target[0].display = "Massage physiotherapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #24373
* group[=].element[=].target[0].code = #4827002
* group[=].element[=].target[0].display = "Shower hydrotherapy"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #10908
* group[=].element[=].target[0].code = #387854002
* group[=].element[=].target[0].display = "Massage physiotherapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #24416
* group[=].element[=].target[0].code = #387854002
* group[=].element[=].target[0].display = "Massage physiotherapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #10954
* group[=].element[=].target[0].code = #51998003
* group[=].element[=].target[0].display = "Therapeutic exercise"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #24420
* group[=].element[=].target[0].code = #387854002
* group[=].element[=].target[0].display = "Massage physiotherapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #24421
* group[=].element[=].target[0].code = #387854002
* group[=].element[=].target[0].display = "Massage physiotherapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #24422
* group[=].element[=].target[0].code = #387854002
* group[=].element[=].target[0].display = "Massage physiotherapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #24424
* group[=].element[=].target[0].code = #387854002
* group[=].element[=].target[0].display = "Massage physiotherapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #24426
* group[=].element[=].target[0].code = #387854002
* group[=].element[=].target[0].display = "Massage physiotherapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #24431
* group[=].element[=].target[0].code = #387854002
* group[=].element[=].target[0].display = "Massage physiotherapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #24446
* group[=].element[=].target[0].code = #387854002
* group[=].element[=].target[0].display = "Massage physiotherapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #24428
* group[=].element[=].target[0].code = #387854002
* group[=].element[=].target[0].display = "Massage physiotherapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #24430
* group[=].element[=].target[0].code = #387854002
* group[=].element[=].target[0].display = "Massage physiotherapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #24434
* group[=].element[=].target[0].code = #387854002
* group[=].element[=].target[0].display = "Massage physiotherapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #24436
* group[=].element[=].target[0].code = #387854002
* group[=].element[=].target[0].display = "Massage physiotherapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #24437
* group[=].element[=].target[0].code = #387854002
* group[=].element[=].target[0].display = "Massage physiotherapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #24439
* group[=].element[=].target[0].code = #387854002
* group[=].element[=].target[0].display = "Massage physiotherapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #24440
* group[=].element[=].target[0].code = #387854002
* group[=].element[=].target[0].display = "Massage physiotherapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #24444
* group[=].element[=].target[0].code = #387854002
* group[=].element[=].target[0].display = "Massage physiotherapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #24442
* group[=].element[=].target[0].code = #387854002
* group[=].element[=].target[0].display = "Massage physiotherapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #24447
* group[=].element[=].target[0].code = #387854002
* group[=].element[=].target[0].display = "Massage physiotherapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #24448
* group[=].element[=].target[0].code = #387854002
* group[=].element[=].target[0].display = "Massage physiotherapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #24455
* group[=].element[=].target[0].code = #387854002
* group[=].element[=].target[0].display = "Massage physiotherapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #28050
* group[=].element[=].target[0].code = #49913004
* group[=].element[=].target[0].display = "Ultrashort wave diathermy"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #35887
* group[=].element[=].target[0].code = #363695005
* group[=].element[=].target[0].display = "Ultraviolet light therapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #27711
* group[=].element[=].target[0].code = #387854002
* group[=].element[=].target[0].display = "Massage physiotherapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #27703
* group[=].element[=].target[0].code = #51998003
* group[=].element[=].target[0].display = "Therapeutic exercise"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #35892
* group[=].element[=].target[0].code = #31394004
* group[=].element[=].target[0].display = "Light therapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #25246
* group[=].element[=].target[0].code = #89002000
* group[=].element[=].target[0].display = "Therapeutic ultrasound"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #25249
* group[=].element[=].target[0].code = #702808009
* group[=].element[=].target[0].display = "Aerosol therapy"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #25253
* group[=].element[=].target[0].code = #91480001
* group[=].element[=].target[0].display = "Iontophoresis procedure"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #25259
* group[=].element[=].target[0].code = #49913004
* group[=].element[=].target[0].display = "Ultrashort wave diathermy"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #25274
* group[=].element[=].target[0].code = #363695005
* group[=].element[=].target[0].display = "Ultraviolet light therapy"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #27674
* group[=].element[=].target[0].code = #229557004
* group[=].element[=].target[0].display = "Phonophoresis therapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #27657
* group[=].element[=].target[0].code = #91480001
* group[=].element[=].target[0].display = "Iontophoresis procedure"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #27686
* group[=].element[=].target[0].code = #49913004
* group[=].element[=].target[0].display = "Ultrashort wave diathermy"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #27659
* group[=].element[=].target[0].code = #91480001
* group[=].element[=].target[0].display = "Iontophoresis procedure"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #27680
* group[=].element[=].target[0].code = #229557004
* group[=].element[=].target[0].display = "Phonophoresis therapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #27663
* group[=].element[=].target[0].code = #91480001
* group[=].element[=].target[0].display = "Iontophoresis procedure"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #27665
* group[=].element[=].target[0].code = #91480001
* group[=].element[=].target[0].display = "Iontophoresis procedure"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #27682
* group[=].element[=].target[0].code = #89002000
* group[=].element[=].target[0].display = "Therapeutic ultrasound"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #27688
* group[=].element[=].target[0].code = #702808009
* group[=].element[=].target[0].display = "Aerosol therapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #27684
* group[=].element[=].target[0].code = #363695005
* group[=].element[=].target[0].display = "Ultraviolet light therapy"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #25703
* group[=].element[=].target[0].code = #363695005
* group[=].element[=].target[0].display = "Ultraviolet light therapy"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #27709
* group[=].element[=].target[0].code = #387854002
* group[=].element[=].target[0].display = "Massage physiotherapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #27697
* group[=].element[=].target[0].code = #702808009
* group[=].element[=].target[0].display = "Aerosol therapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #25701
* group[=].element[=].target[0].code = #91480001
* group[=].element[=].target[0].display = "Iontophoresis procedure"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #25704
* group[=].element[=].target[0].code = #31394004
* group[=].element[=].target[0].display = "Light therapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #27704
* group[=].element[=].target[0].code = #387854002
* group[=].element[=].target[0].display = "Massage physiotherapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #27705
* group[=].element[=].target[0].code = #387854002
* group[=].element[=].target[0].display = "Massage physiotherapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #27706
* group[=].element[=].target[0].code = #387854002
* group[=].element[=].target[0].display = "Massage physiotherapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #27707
* group[=].element[=].target[0].code = #387854002
* group[=].element[=].target[0].display = "Massage physiotherapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #27708
* group[=].element[=].target[0].code = #387854002
* group[=].element[=].target[0].display = "Massage physiotherapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #27710
* group[=].element[=].target[0].code = #387854002
* group[=].element[=].target[0].display = "Massage physiotherapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #27712
* group[=].element[=].target[0].code = #387854002
* group[=].element[=].target[0].display = "Massage physiotherapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #27713
* group[=].element[=].target[0].code = #387854002
* group[=].element[=].target[0].display = "Massage physiotherapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #27714
* group[=].element[=].target[0].code = #387854002
* group[=].element[=].target[0].display = "Massage physiotherapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #27715
* group[=].element[=].target[0].code = #387854002
* group[=].element[=].target[0].display = "Massage physiotherapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #10891
* group[=].element[=].target[0].code = #49913004
* group[=].element[=].target[0].display = "Ultrashort wave diathermy"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #10945
* group[=].element[=].target[0].code = #4827002
* group[=].element[=].target[0].display = "Shower hydrotherapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #26223
* group[=].element[=].target[0].code = #91480001
* group[=].element[=].target[0].display = "Iontophoresis procedure"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #26248
* group[=].element[=].target[0].code = #49913004
* group[=].element[=].target[0].display = "Ultrashort wave diathermy"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #26232
* group[=].element[=].target[0].code = #89002000
* group[=].element[=].target[0].display = "Therapeutic ultrasound"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #26260
* group[=].element[=].target[0].code = #31394004
* group[=].element[=].target[0].display = "Light therapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #28059
* group[=].element[=].target[0].code = #91480001
* group[=].element[=].target[0].display = "Iontophoresis procedure"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #26268
* group[=].element[=].target[0].code = #702808009
* group[=].element[=].target[0].display = "Aerosol therapy"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #35904
* group[=].element[=].target[0].code = #702808009
* group[=].element[=].target[0].display = "Aerosol therapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #30081
* group[=].element[=].target[0].code = #387854002
* group[=].element[=].target[0].display = "Massage physiotherapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #37023
* group[=].element[=].target[0].code = #89002000
* group[=].element[=].target[0].display = "Therapeutic ultrasound"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #28979
* group[=].element[=].target[0].code = #31394004
* group[=].element[=].target[0].display = "Light therapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #28988
* group[=].element[=].target[0].code = #91480001
* group[=].element[=].target[0].display = "Iontophoresis procedure"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #36988
* group[=].element[=].target[0].code = #387854002
* group[=].element[=].target[0].display = "Massage physiotherapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #37015
* group[=].element[=].target[0].code = #387854002
* group[=].element[=].target[0].display = "Massage physiotherapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #29260
* group[=].element[=].target[0].code = #91480001
* group[=].element[=].target[0].display = "Iontophoresis procedure"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #36967
* group[=].element[=].target[0].code = #387854002
* group[=].element[=].target[0].display = "Massage physiotherapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #36969
* group[=].element[=].target[0].code = #387854002
* group[=].element[=].target[0].display = "Massage physiotherapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #36971
* group[=].element[=].target[0].code = #387854002
* group[=].element[=].target[0].display = "Massage physiotherapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #36974
* group[=].element[=].target[0].code = #387854002
* group[=].element[=].target[0].display = "Massage physiotherapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #36975
* group[=].element[=].target[0].code = #387854002
* group[=].element[=].target[0].display = "Massage physiotherapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #36978
* group[=].element[=].target[0].code = #387854002
* group[=].element[=].target[0].display = "Massage physiotherapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #37702
* group[=].element[=].target[0].code = #89002000
* group[=].element[=].target[0].display = "Therapeutic ultrasound"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #36981
* group[=].element[=].target[0].code = #387854002
* group[=].element[=].target[0].display = "Massage physiotherapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #37698
* group[=].element[=].target[0].code = #89002000
* group[=].element[=].target[0].display = "Therapeutic ultrasound"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #36983
* group[=].element[=].target[0].code = #387854002
* group[=].element[=].target[0].display = "Massage physiotherapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #36984
* group[=].element[=].target[0].code = #387854002
* group[=].element[=].target[0].display = "Massage physiotherapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #36990
* group[=].element[=].target[0].code = #387854002
* group[=].element[=].target[0].display = "Massage physiotherapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #36991
* group[=].element[=].target[0].code = #387854002
* group[=].element[=].target[0].display = "Massage physiotherapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #36995
* group[=].element[=].target[0].code = #387854002
* group[=].element[=].target[0].display = "Massage physiotherapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #37006
* group[=].element[=].target[0].code = #387854002
* group[=].element[=].target[0].display = "Massage physiotherapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #29681
* group[=].element[=].target[0].code = #89002000
* group[=].element[=].target[0].display = "Therapeutic ultrasound"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #29685
* group[=].element[=].target[0].code = #49913004
* group[=].element[=].target[0].display = "Ultrashort wave diathermy"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #29686
* group[=].element[=].target[0].code = #47902005
* group[=].element[=].target[0].display = "Microwave diathermy"
* group[=].element[=].target[0].relationship = #equivalent

* group[=].element[+].code = #29688
* group[=].element[=].target[0].code = #702808009
* group[=].element[=].target[0].display = "Aerosol therapy"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #29701
* group[=].element[=].target[0].code = #31394004
* group[=].element[=].target[0].display = "Light therapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #37001
* group[=].element[=].target[0].code = #387854002
* group[=].element[=].target[0].display = "Massage physiotherapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #37002
* group[=].element[=].target[0].code = #387854002
* group[=].element[=].target[0].display = "Massage physiotherapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #37697
* group[=].element[=].target[0].code = #89002000
* group[=].element[=].target[0].display = "Therapeutic ultrasound"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #37053
* group[=].element[=].target[0].code = #31394004
* group[=].element[=].target[0].display = "Light therapy"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #37701
* group[=].element[=].target[0].code = #89002000
* group[=].element[=].target[0].display = "Therapeutic ultrasound"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #37008
* group[=].element[=].target[0].code = #387854002
* group[=].element[=].target[0].display = "Massage physiotherapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #37040
* group[=].element[=].target[0].code = #91480001
* group[=].element[=].target[0].display = "Iontophoresis procedure"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #37010
* group[=].element[=].target[0].code = #387854002
* group[=].element[=].target[0].display = "Massage physiotherapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #37012
* group[=].element[=].target[0].code = #387854002
* group[=].element[=].target[0].display = "Massage physiotherapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #37696
* group[=].element[=].target[0].code = #89002000
* group[=].element[=].target[0].display = "Therapeutic ultrasound"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #37699
* group[=].element[=].target[0].code = #89002000
* group[=].element[=].target[0].display = "Therapeutic ultrasound"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #37700
* group[=].element[=].target[0].code = #89002000
* group[=].element[=].target[0].display = "Therapeutic ultrasound"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #37018
* group[=].element[=].target[0].code = #387854002
* group[=].element[=].target[0].display = "Massage physiotherapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #37703
* group[=].element[=].target[0].code = #89002000
* group[=].element[=].target[0].display = "Therapeutic ultrasound"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #37028
* group[=].element[=].target[0].code = #229557004
* group[=].element[=].target[0].display = "Phonophoresis therapy"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #37724
* group[=].element[=].target[0].code = #387854002
* group[=].element[=].target[0].display = "Massage physiotherapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #37030
* group[=].element[=].target[0].code = #49913004
* group[=].element[=].target[0].display = "Ultrashort wave diathermy"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #37726
* group[=].element[=].target[0].code = #387854002
* group[=].element[=].target[0].display = "Massage physiotherapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #37035
* group[=].element[=].target[0].code = #313129006
* group[=].element[=].target[0].display = "Constant direct current therapy"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #37039
* group[=].element[=].target[0].code = #91480001
* group[=].element[=].target[0].display = "Iontophoresis procedure"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #37721
* group[=].element[=].target[0].code = #313129006
* group[=].element[=].target[0].display = "Constant direct current therapy"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #37722
* group[=].element[=].target[0].code = #49913004
* group[=].element[=].target[0].display = "Ultrashort wave diathermy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #30057
* group[=].element[=].target[0].code = #387854002
* group[=].element[=].target[0].display = "Massage physiotherapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #37725
* group[=].element[=].target[0].code = #387854002
* group[=].element[=].target[0].display = "Massage physiotherapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #30065
* group[=].element[=].target[0].code = #387854002
* group[=].element[=].target[0].display = "Massage physiotherapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #30078
* group[=].element[=].target[0].code = #387854002
* group[=].element[=].target[0].display = "Massage physiotherapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #37727
* group[=].element[=].target[0].code = #387854002
* group[=].element[=].target[0].display = "Massage physiotherapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #30056
* group[=].element[=].target[0].code = #387854002
* group[=].element[=].target[0].display = "Massage physiotherapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #37728
* group[=].element[=].target[0].code = #387854002
* group[=].element[=].target[0].display = "Massage physiotherapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #30058
* group[=].element[=].target[0].code = #387854002
* group[=].element[=].target[0].display = "Massage physiotherapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #30059
* group[=].element[=].target[0].code = #387854002
* group[=].element[=].target[0].display = "Massage physiotherapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #30062
* group[=].element[=].target[0].code = #387854002
* group[=].element[=].target[0].display = "Massage physiotherapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #37729
* group[=].element[=].target[0].code = #387854002
* group[=].element[=].target[0].display = "Massage physiotherapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #30060
* group[=].element[=].target[0].code = #387854002
* group[=].element[=].target[0].display = "Massage physiotherapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #30061
* group[=].element[=].target[0].code = #387854002
* group[=].element[=].target[0].display = "Massage physiotherapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #30063
* group[=].element[=].target[0].code = #387854002
* group[=].element[=].target[0].display = "Massage physiotherapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #30064
* group[=].element[=].target[0].code = #387854002
* group[=].element[=].target[0].display = "Massage physiotherapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #30066
* group[=].element[=].target[0].code = #387854002
* group[=].element[=].target[0].display = "Massage physiotherapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #30067
* group[=].element[=].target[0].code = #387854002
* group[=].element[=].target[0].display = "Massage physiotherapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #30068
* group[=].element[=].target[0].code = #387854002
* group[=].element[=].target[0].display = "Massage physiotherapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #30069
* group[=].element[=].target[0].code = #387854002
* group[=].element[=].target[0].display = "Massage physiotherapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #30070
* group[=].element[=].target[0].code = #387854002
* group[=].element[=].target[0].display = "Massage physiotherapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #30071
* group[=].element[=].target[0].code = #387854002
* group[=].element[=].target[0].display = "Massage physiotherapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #30072
* group[=].element[=].target[0].code = #387854002
* group[=].element[=].target[0].display = "Massage physiotherapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #30073
* group[=].element[=].target[0].code = #387854002
* group[=].element[=].target[0].display = "Massage physiotherapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #30075
* group[=].element[=].target[0].code = #387854002
* group[=].element[=].target[0].display = "Massage physiotherapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #30076
* group[=].element[=].target[0].code = #387854002
* group[=].element[=].target[0].display = "Massage physiotherapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #30077
* group[=].element[=].target[0].code = #387854002
* group[=].element[=].target[0].display = "Massage physiotherapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #30079
* group[=].element[=].target[0].code = #387854002
* group[=].element[=].target[0].display = "Massage physiotherapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #30080
* group[=].element[=].target[0].code = #387854002
* group[=].element[=].target[0].display = "Massage physiotherapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #37060
* group[=].element[=].target[0].code = #702808009
* group[=].element[=].target[0].display = "Aerosol therapy"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #34990
* group[=].element[=].target[0].code = #31394004
* group[=].element[=].target[0].display = "Light therapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #36674
* group[=].element[=].target[0].code = #31394004
* group[=].element[=].target[0].display = "Light therapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #36672
* group[=].element[=].target[0].code = #49913004
* group[=].element[=].target[0].display = "Ultrashort wave diathermy"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #36679
* group[=].element[=].target[0].code = #89002000
* group[=].element[=].target[0].display = "Therapeutic ultrasound"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #36680
* group[=].element[=].target[0].code = #89002000
* group[=].element[=].target[0].display = "Therapeutic ultrasound"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #36681
* group[=].element[=].target[0].code = #91480001
* group[=].element[=].target[0].display = "Iontophoresis procedure"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #36683
* group[=].element[=].target[0].code = #91480001
* group[=].element[=].target[0].display = "Iontophoresis procedure"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #36695
* group[=].element[=].target[0].code = #91480001
* group[=].element[=].target[0].display = "Iontophoresis procedure"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #36685
* group[=].element[=].target[0].code = #91480001
* group[=].element[=].target[0].display = "Iontophoresis procedure"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #36686
* group[=].element[=].target[0].code = #91480001
* group[=].element[=].target[0].display = "Iontophoresis procedure"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #10911
* group[=].element[=].target[0].code = #387854002
* group[=].element[=].target[0].display = "Massage physiotherapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #36690
* group[=].element[=].target[0].code = #91480001
* group[=].element[=].target[0].display = "Iontophoresis procedure"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #36691
* group[=].element[=].target[0].code = #91480001
* group[=].element[=].target[0].display = "Iontophoresis procedure"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #36702
* group[=].element[=].target[0].code = #702808009
* group[=].element[=].target[0].display = "Aerosol therapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #36692
* group[=].element[=].target[0].code = #91480001
* group[=].element[=].target[0].display = "Iontophoresis procedure"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #36697
* group[=].element[=].target[0].code = #91480001
* group[=].element[=].target[0].display = "Iontophoresis procedure"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #36699
* group[=].element[=].target[0].code = #91480001
* group[=].element[=].target[0].display = "Iontophoresis procedure"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #36701
* group[=].element[=].target[0].code = #702808009
* group[=].element[=].target[0].display = "Aerosol therapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #36703
* group[=].element[=].target[0].code = #702808009
* group[=].element[=].target[0].display = "Aerosol therapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #36705
* group[=].element[=].target[0].code = #702808009
* group[=].element[=].target[0].display = "Aerosol therapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #36706
* group[=].element[=].target[0].code = #702808009
* group[=].element[=].target[0].display = "Aerosol therapy"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #36710
* group[=].element[=].target[0].code = #91480001
* group[=].element[=].target[0].display = "Iontophoresis procedure"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #36711
* group[=].element[=].target[0].code = #91480001
* group[=].element[=].target[0].display = "Iontophoresis procedure"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #35860
* group[=].element[=].target[0].code = #89002000
* group[=].element[=].target[0].display = "Therapeutic ultrasound"
* group[=].element[=].target[0].relationship = #related-to

* group[+].source = Canonical(DMEDPhysiotherapyServiceCS)
* group[=].target = Canonical(PhysiotherapyProcedureCS)

* group[=].element[+].code = #7116
* group[=].element[=].target[0].code = #proce-0001-00044
* group[=].element[=].target[0].display = "Magnitoterapiya"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #7111
* group[=].element[=].target[0].code = #proce-0001-00066
* group[=].element[=].target[0].display = "Ultrabinafsha nurlanish. Tubus-kvars"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #7117
* group[=].element[=].target[0].code = #proce-0001-00052
* group[=].element[=].target[0].display = "Parafin bilan davolash"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #7118
* group[=].element[=].target[0].code = #proce-0001-00041
* group[=].element[=].target[0].display = "Lazer terapiyasi"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #7119
* group[=].element[=].target[0].code = #proce-0001-00027
* group[=].element[=].target[0].display = "Galoterapiya (tuz aerozoli bilan davolash)"
* group[=].element[=].target[0].relationship = #equivalent

* group[=].element[+].code = #7347
* group[=].element[=].target[0].code = #proce-0001-00066
* group[=].element[=].target[0].display = "Ultrabinafsha nurlanish. Tubus-kvars"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #21378
* group[=].element[=].target[0].code = #proce-0001-00031
* group[=].element[=].target[0].display = "Darsonvalizatsiya"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #22158
* group[=].element[=].target[0].code = #proce-0001-00066
* group[=].element[=].target[0].display = "Ultrabinafsha nurlanish. Tubus-kvars"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #22160
* group[=].element[=].target[0].code = #proce-0001-00056
* group[=].element[=].target[0].display = "Yorug‘lik vannasi"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #21069
* group[=].element[=].target[0].code = #proce-0001-00056
* group[=].element[=].target[0].display = "Yorug‘lik vannasi"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #21077
* group[=].element[=].target[0].code = #proce-0001-00001
* group[=].element[=].target[0].display = "Amplipulsterapiya (sinusoidal modulyatsiyalangan toklar bilan davolash)"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #16092
* group[=].element[=].target[0].code = #proce-0001-00001
* group[=].element[=].target[0].display = "Amplipulsterapiya (sinusoidal modulyatsiyalangan toklar bilan davolash)"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #10893
* group[=].element[=].target[0].code = #proce-0001-00044
* group[=].element[=].target[0].display = "Magnitoterapiya"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #10896
* group[=].element[=].target[0].code = #proce-0001-00041
* group[=].element[=].target[0].display = "Lazer terapiyasi"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #10892
* group[=].element[=].target[0].code = #proce-0001-00053
* group[=].element[=].target[0].display = "Santimetr to‘lqinli terapiya (SMV-terapiya)"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #11229
* group[=].element[=].target[0].code = #proce-0001-00041
* group[=].element[=].target[0].display = "Lazer terapiyasi"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #11226
* group[=].element[=].target[0].code = #proce-0001-00044
* group[=].element[=].target[0].display = "Magnitoterapiya"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #11239
* group[=].element[=].target[0].code = #proce-0001-00060
* group[=].element[=].target[0].display = "Umurtqa pog‘onasini traksion tortish"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #10630
* group[=].element[=].target[0].code = #proce-0001-00031
* group[=].element[=].target[0].display = "Darsonvalizatsiya"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #10906
* group[=].element[=].target[0].code = #proce-0001-00048
* group[=].element[=].target[0].display = "Vakuumli massaj"
* group[=].element[=].target[0].relationship = #equivalent

* group[=].element[+].code = #10956
* group[=].element[=].target[0].code = #proce-0001-00060
* group[=].element[=].target[0].display = "Umurtqa pog‘onasini traksion tortish"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #16162
* group[=].element[=].target[0].code = #proce-0001-00060
* group[=].element[=].target[0].display = "Umurtqa pog‘onasini traksion tortish"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #9515
* group[=].element[=].target[0].code = #proce-0001-00060
* group[=].element[=].target[0].display = "Umurtqa pog‘onasini traksion tortish"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #13262
* group[=].element[=].target[0].code = #proce-0001-00031
* group[=].element[=].target[0].display = "Darsonvalizatsiya"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #13264
* group[=].element[=].target[0].code = #proce-0001-00044
* group[=].element[=].target[0].display = "Magnitoterapiya"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #13265
* group[=].element[=].target[0].code = #proce-0001-00031
* group[=].element[=].target[0].display = "Darsonvalizatsiya"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #13269
* group[=].element[=].target[0].code = #proce-0001-00066
* group[=].element[=].target[0].display = "Ultrabinafsha nurlanish. Tubus-kvars"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #13270
* group[=].element[=].target[0].code = #proce-0001-00066
* group[=].element[=].target[0].display = "Ultrabinafsha nurlanish. Tubus-kvars"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #13266
* group[=].element[=].target[0].code = #proce-0001-00031
* group[=].element[=].target[0].display = "Darsonvalizatsiya"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #13271
* group[=].element[=].target[0].code = #proce-0001-00066
* group[=].element[=].target[0].display = "Ultrabinafsha nurlanish. Tubus-kvars"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #13267
* group[=].element[=].target[0].code = #proce-0001-00044
* group[=].element[=].target[0].display = "Magnitoterapiya"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #16163
* group[=].element[=].target[0].code = #proce-0001-00060
* group[=].element[=].target[0].display = "Umurtqa pog‘onasini traksion tortish"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #5
* group[=].element[=].target[0].code = #proce-0001-00052
* group[=].element[=].target[0].display = "Parafin bilan davolash"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #13369
* group[=].element[=].target[0].code = #proce-0001-00031
* group[=].element[=].target[0].display = "Darsonvalizatsiya"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #13371
* group[=].element[=].target[0].code = #proce-0001-00044
* group[=].element[=].target[0].display = "Magnitoterapiya"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #13373
* group[=].element[=].target[0].code = #proce-0001-00066
* group[=].element[=].target[0].display = "Ultrabinafsha nurlanish. Tubus-kvars"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #13374
* group[=].element[=].target[0].code = #proce-0001-00001
* group[=].element[=].target[0].display = "Amplipulsterapiya (sinusoidal modulyatsiyalangan toklar bilan davolash)"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #13513
* group[=].element[=].target[0].code = #proce-0001-00044
* group[=].element[=].target[0].display = "Magnitoterapiya"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #13519
* group[=].element[=].target[0].code = #proce-0001-00041
* group[=].element[=].target[0].display = "Lazer terapiyasi"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #10953
* group[=].element[=].target[0].code = #proce-0001-00021
* group[=].element[=].target[0].display = "Suv osti dush-massaji"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #17372
* group[=].element[=].target[0].code = #proce-0001-00044
* group[=].element[=].target[0].display = "Magnitoterapiya"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #17373
* group[=].element[=].target[0].code = #proce-0001-00041
* group[=].element[=].target[0].display = "Lazer terapiyasi"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #17375
* group[=].element[=].target[0].code = #proce-0001-00060
* group[=].element[=].target[0].display = "Umurtqa pog‘onasini traksion tortish"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #17376
* group[=].element[=].target[0].code = #proce-0001-00060
* group[=].element[=].target[0].display = "Umurtqa pog‘onasini traksion tortish"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #21067
* group[=].element[=].target[0].code = #proce-0001-00031
* group[=].element[=].target[0].display = "Darsonvalizatsiya"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #21072
* group[=].element[=].target[0].code = #proce-0001-00061
* group[=].element[=].target[0].display = "Ultratonoterapiya (UTT)"
* group[=].element[=].target[0].relationship = #equivalent

* group[=].element[+].code = #35844
* group[=].element[=].target[0].code = #proce-0001-00031
* group[=].element[=].target[0].display = "Darsonvalizatsiya"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #35881
* group[=].element[=].target[0].code = #proce-0001-00021
* group[=].element[=].target[0].display = "Suv osti dush-massaji"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #35861
* group[=].element[=].target[0].code = #proce-0001-00001
* group[=].element[=].target[0].display = "Amplipulsterapiya (sinusoidal modulyatsiyalangan toklar bilan davolash)"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #20292
* group[=].element[=].target[0].code = #proce-0001-00052
* group[=].element[=].target[0].display = "Parafin bilan davolash"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #22162
* group[=].element[=].target[0].code = #proce-0001-00031
* group[=].element[=].target[0].display = "Darsonvalizatsiya"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #22189
* group[=].element[=].target[0].code = #proce-0001-00044
* group[=].element[=].target[0].display = "Magnitoterapiya"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #22192
* group[=].element[=].target[0].code = #proce-0001-00031
* group[=].element[=].target[0].display = "Darsonvalizatsiya"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #22194
* group[=].element[=].target[0].code = #proce-0001-00066
* group[=].element[=].target[0].display = "Ultrabinafsha nurlanish. Tubus-kvars"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #22200
* group[=].element[=].target[0].code = #proce-0001-00056
* group[=].element[=].target[0].display = "Yorug‘lik vannasi"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #22701
* group[=].element[=].target[0].code = #proce-0001-00066
* group[=].element[=].target[0].display = "Ultrabinafsha nurlanish. Tubus-kvars"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #35875
* group[=].element[=].target[0].code = #proce-0001-00044
* group[=].element[=].target[0].display = "Magnitoterapiya"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #35876
* group[=].element[=].target[0].code = #proce-0001-00071
* group[=].element[=].target[0].display = "Elektrosuyqu terapiyasi"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #23743
* group[=].element[=].target[0].code = #proce-0001-00041
* group[=].element[=].target[0].display = "Lazer terapiyasi"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #23753
* group[=].element[=].target[0].code = #proce-0001-00031
* group[=].element[=].target[0].display = "Darsonvalizatsiya"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #23757
* group[=].element[=].target[0].code = #proce-0001-00071
* group[=].element[=].target[0].display = "Elektrosuyqu terapiyasi"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #23882
* group[=].element[=].target[0].code = #proce-0001-00066
* group[=].element[=].target[0].display = "Ultrabinafsha nurlanish. Tubus-kvars"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #23885
* group[=].element[=].target[0].code = #proce-0001-00001
* group[=].element[=].target[0].display = "Amplipulsterapiya (sinusoidal modulyatsiyalangan toklar bilan davolash)"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #23891
* group[=].element[=].target[0].code = #proce-0001-00044
* group[=].element[=].target[0].display = "Magnitoterapiya"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #23895
* group[=].element[=].target[0].code = #proce-0001-00031
* group[=].element[=].target[0].display = "Darsonvalizatsiya"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #23908
* group[=].element[=].target[0].code = #proce-0001-00056
* group[=].element[=].target[0].display = "Yorug‘lik vannasi"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #23917
* group[=].element[=].target[0].code = #proce-0001-00041
* group[=].element[=].target[0].display = "Lazer terapiyasi"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #23919
* group[=].element[=].target[0].code = #proce-0001-00044
* group[=].element[=].target[0].display = "Magnitoterapiya"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #35883
* group[=].element[=].target[0].code = #proce-0001-00050
* group[=].element[=].target[0].display = "Ozokerit bilan davolash"
* group[=].element[=].target[0].relationship = #equivalent

* group[=].element[+].code = #28018
* group[=].element[=].target[0].code = #proce-0001-00052
* group[=].element[=].target[0].display = "Parafin bilan davolash"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #10887
* group[=].element[=].target[0].code = #proce-0001-00066
* group[=].element[=].target[0].display = "Ultrabinafsha nurlanish. Tubus-kvars"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #10832
* group[=].element[=].target[0].code = #proce-0001-00031
* group[=].element[=].target[0].display = "Darsonvalizatsiya"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #10890
* group[=].element[=].target[0].code = #proce-0001-00032
* group[=].element[=].target[0].display = "Detsimetr to‘lqinli terapiya (DMV-terapiya)"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #35884
* group[=].element[=].target[0].code = #proce-0001-00026
* group[=].element[=].target[0].display = "Balchiq bilan davolash (peloidoterapiya)"
* group[=].element[=].target[0].relationship = #equivalent

* group[=].element[+].code = #24376
* group[=].element[=].target[0].code = #proce-0001-00016
* group[=].element[=].target[0].display = "Havo pufakchali (marvaridli) vannalar"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #10957
* group[=].element[=].target[0].code = #proce-0001-00060
* group[=].element[=].target[0].display = "Umurtqa pog‘onasini traksion tortish"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #28045
* group[=].element[=].target[0].code = #proce-0001-00066
* group[=].element[=].target[0].display = "Ultrabinafsha nurlanish. Tubus-kvars"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #28047
* group[=].element[=].target[0].code = #proce-0001-00053
* group[=].element[=].target[0].display = "Santimetr to‘lqinli terapiya (SMV-terapiya)"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #28049
* group[=].element[=].target[0].code = #proce-0001-00032
* group[=].element[=].target[0].display = "Detsimetr to‘lqinli terapiya (DMV-terapiya)"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #28054
* group[=].element[=].target[0].code = #proce-0001-00001
* group[=].element[=].target[0].display = "Amplipulsterapiya (sinusoidal modulyatsiyalangan toklar bilan davolash)"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #28055
* group[=].element[=].target[0].code = #proce-0001-00071
* group[=].element[=].target[0].display = "Elektrosuyqu terapiyasi"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #35889
* group[=].element[=].target[0].code = #proce-0001-00066
* group[=].element[=].target[0].display = "Ultrabinafsha nurlanish. Tubus-kvars"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #25247
* group[=].element[=].target[0].code = #proce-0001-00031
* group[=].element[=].target[0].display = "Darsonvalizatsiya"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #25248
* group[=].element[=].target[0].code = #proce-0001-00066
* group[=].element[=].target[0].display = "Ultrabinafsha nurlanish. Tubus-kvars"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #25262
* group[=].element[=].target[0].code = #proce-0001-00001
* group[=].element[=].target[0].display = "Amplipulsterapiya (sinusoidal modulyatsiyalangan toklar bilan davolash)"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #25273
* group[=].element[=].target[0].code = #proce-0001-00044
* group[=].element[=].target[0].display = "Magnitoterapiya"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #27669
* group[=].element[=].target[0].code = #proce-0001-00001
* group[=].element[=].target[0].display = "Amplipulsterapiya (sinusoidal modulyatsiyalangan toklar bilan davolash)"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #27654
* group[=].element[=].target[0].code = #proce-0001-00044
* group[=].element[=].target[0].display = "Magnitoterapiya"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #27672
* group[=].element[=].target[0].code = #proce-0001-00033
* group[=].element[=].target[0].display = "Diadinamik toklar bilan davolash (DDT)"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #27687
* group[=].element[=].target[0].code = #proce-0001-00066
* group[=].element[=].target[0].display = "Ultrabinafsha nurlanish. Tubus-kvars"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #27698
* group[=].element[=].target[0].code = #proce-0001-00031
* group[=].element[=].target[0].display = "Darsonvalizatsiya"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #25702
* group[=].element[=].target[0].code = #proce-0001-00031
* group[=].element[=].target[0].display = "Darsonvalizatsiya"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #27701
* group[=].element[=].target[0].code = #proce-0001-00035
* group[=].element[=].target[0].display = "Induktotermiya"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #26266
* group[=].element[=].target[0].code = #proce-0001-00071
* group[=].element[=].target[0].display = "Elektrosuyqu terapiyasi"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #35895
* group[=].element[=].target[0].code = #proce-0001-00056
* group[=].element[=].target[0].display = "Yorug‘lik vannasi"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #35896
* group[=].element[=].target[0].code = #proce-0001-00016
* group[=].element[=].target[0].display = "Havo pufakchali (marvaridli) vannalar"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #26237
* group[=].element[=].target[0].code = #proce-0001-00031
* group[=].element[=].target[0].display = "Darsonvalizatsiya"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #26243
* group[=].element[=].target[0].code = #proce-0001-00044
* group[=].element[=].target[0].display = "Magnitoterapiya"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #26252
* group[=].element[=].target[0].code = #proce-0001-00052
* group[=].element[=].target[0].display = "Parafin bilan davolash"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #26256
* group[=].element[=].target[0].code = #proce-0001-00066
* group[=].element[=].target[0].display = "Ultrabinafsha nurlanish. Tubus-kvars"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #26262
* group[=].element[=].target[0].code = #proce-0001-00066
* group[=].element[=].target[0].display = "Ultrabinafsha nurlanish. Tubus-kvars"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #28983
* group[=].element[=].target[0].code = #proce-0001-00041
* group[=].element[=].target[0].display = "Lazer terapiyasi"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #28985
* group[=].element[=].target[0].code = #proce-0001-00031
* group[=].element[=].target[0].display = "Darsonvalizatsiya"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #28987
* group[=].element[=].target[0].code = #proce-0001-00071
* group[=].element[=].target[0].display = "Elektrosuyqu terapiyasi"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #28052
* group[=].element[=].target[0].code = #proce-0001-00031
* group[=].element[=].target[0].display = "Darsonvalizatsiya"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #37708
* group[=].element[=].target[0].code = #proce-0001-00001
* group[=].element[=].target[0].display = "Amplipulsterapiya (sinusoidal modulyatsiyalangan toklar bilan davolash)"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #29680
* group[=].element[=].target[0].code = #proce-0001-00001
* group[=].element[=].target[0].display = "Amplipulsterapiya (sinusoidal modulyatsiyalangan toklar bilan davolash)"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #29684
* group[=].element[=].target[0].code = #proce-0001-00031
* group[=].element[=].target[0].display = "Darsonvalizatsiya"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #29691
* group[=].element[=].target[0].code = #proce-0001-00044
* group[=].element[=].target[0].display = "Magnitoterapiya"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #29692
* group[=].element[=].target[0].code = #proce-0001-00071
* group[=].element[=].target[0].display = "Elektrosuyqu terapiyasi"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #29695
* group[=].element[=].target[0].code = #proce-0001-00035
* group[=].element[=].target[0].display = "Induktotermiya"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #29696
* group[=].element[=].target[0].code = #proce-0001-00066
* group[=].element[=].target[0].display = "Ultrabinafsha nurlanish. Tubus-kvars"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #29699
* group[=].element[=].target[0].code = #proce-0001-00056
* group[=].element[=].target[0].display = "Yorug‘lik vannasi"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #37704
* group[=].element[=].target[0].code = #proce-0001-00031
* group[=].element[=].target[0].display = "Darsonvalizatsiya"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #37022
* group[=].element[=].target[0].code = #proce-0001-00031
* group[=].element[=].target[0].display = "Darsonvalizatsiya"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #37705
* group[=].element[=].target[0].code = #proce-0001-00031
* group[=].element[=].target[0].display = "Darsonvalizatsiya"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #37709
* group[=].element[=].target[0].code = #proce-0001-00001
* group[=].element[=].target[0].display = "Amplipulsterapiya (sinusoidal modulyatsiyalangan toklar bilan davolash)"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #37706
* group[=].element[=].target[0].code = #proce-0001-00031
* group[=].element[=].target[0].display = "Darsonvalizatsiya"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #37707
* group[=].element[=].target[0].code = #proce-0001-00001
* group[=].element[=].target[0].display = "Amplipulsterapiya (sinusoidal modulyatsiyalangan toklar bilan davolash)"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #37710
* group[=].element[=].target[0].code = #proce-0001-00001
* group[=].element[=].target[0].display = "Amplipulsterapiya (sinusoidal modulyatsiyalangan toklar bilan davolash)"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #37720
* group[=].element[=].target[0].code = #proce-0001-00033
* group[=].element[=].target[0].display = "Diadinamik toklar bilan davolash (DDT)"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #37711
* group[=].element[=].target[0].code = #proce-0001-00041
* group[=].element[=].target[0].display = "Lazer terapiyasi"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #37712
* group[=].element[=].target[0].code = #proce-0001-00041
* group[=].element[=].target[0].display = "Lazer terapiyasi"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #37031
* group[=].element[=].target[0].code = #proce-0001-00053
* group[=].element[=].target[0].display = "Santimetr to‘lqinli terapiya (SMV-terapiya)"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #37713
* group[=].element[=].target[0].code = #proce-0001-00041
* group[=].element[=].target[0].display = "Lazer terapiyasi"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #37714
* group[=].element[=].target[0].code = #proce-0001-00041
* group[=].element[=].target[0].display = "Lazer terapiyasi"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #37715
* group[=].element[=].target[0].code = #proce-0001-00041
* group[=].element[=].target[0].display = "Lazer terapiyasi"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #37716
* group[=].element[=].target[0].code = #proce-0001-00044
* group[=].element[=].target[0].display = "Magnitoterapiya"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #37717
* group[=].element[=].target[0].code = #proce-0001-00044
* group[=].element[=].target[0].display = "Magnitoterapiya"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #37718
* group[=].element[=].target[0].code = #proce-0001-00044
* group[=].element[=].target[0].display = "Magnitoterapiya"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #37719
* group[=].element[=].target[0].code = #proce-0001-00044
* group[=].element[=].target[0].display = "Magnitoterapiya"
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #37044
* group[=].element[=].target[0].code = #proce-0001-00001
* group[=].element[=].target[0].display = "Amplipulsterapiya (sinusoidal modulyatsiyalangan toklar bilan davolash)"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #37045
* group[=].element[=].target[0].code = #proce-0001-00052
* group[=].element[=].target[0].display = "Parafin bilan davolash"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #37049
* group[=].element[=].target[0].code = #proce-0001-00044
* group[=].element[=].target[0].display = "Magnitoterapiya"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #37056
* group[=].element[=].target[0].code = #proce-0001-00066
* group[=].element[=].target[0].display = "Ultrabinafsha nurlanish. Tubus-kvars"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #36678
* group[=].element[=].target[0].code = #proce-0001-00066
* group[=].element[=].target[0].display = "Ultrabinafsha nurlanish. Tubus-kvars"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #10895
* group[=].element[=].target[0].code = #proce-0001-00001
* group[=].element[=].target[0].display = "Amplipulsterapiya (sinusoidal modulyatsiyalangan toklar bilan davolash)"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #36689
* group[=].element[=].target[0].code = #proce-0001-00031
* group[=].element[=].target[0].display = "Darsonvalizatsiya"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #36707
* group[=].element[=].target[0].code = #proce-0001-00044
* group[=].element[=].target[0].display = "Magnitoterapiya"
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #36708
* group[=].element[=].target[0].code = #proce-0001-00001
* group[=].element[=].target[0].display = "Amplipulsterapiya (sinusoidal modulyatsiyalangan toklar bilan davolash)"
* group[=].element[=].target[0].relationship = #related-to

* group[+].source = Canonical(DMEDPhysiotherapyServiceCS)
* group[=].target = Canonical(DHPPhysiotherapyServiceCS)

* group[=].element[+].code = #3313
* group[=].element[=].target[0].code = #proce-0002-00001
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #3528
* group[=].element[=].target[0].code = #proce-0002-00002
* group[=].element[=].target[0].relationship = #equivalent

* group[=].element[+].code = #5155
* group[=].element[=].target[0].code = #proce-0002-00003
* group[=].element[=].target[0].relationship = #equivalent

* group[=].element[+].code = #6179
* group[=].element[=].target[0].code = #proce-0002-00004
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #16085
* group[=].element[=].target[0].code = #proce-0002-00001
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #7096
* group[=].element[=].target[0].code = #proce-0002-00006
* group[=].element[=].target[0].relationship = #equivalent

* group[=].element[+].code = #7114
* group[=].element[=].target[0].code = #proce-0002-00011
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #7115
* group[=].element[=].target[0].code = #proce-0002-00015
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #7120
* group[=].element[=].target[0].code = #proce-0002-00001
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #7305
* group[=].element[=].target[0].code = #proce-0002-00021
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #7337
* group[=].element[=].target[0].code = #proce-0002-00022
* group[=].element[=].target[0].relationship = #equivalent

* group[=].element[+].code = #7345
* group[=].element[=].target[0].code = #proce-0002-00024
* group[=].element[=].target[0].relationship = #equivalent

* group[=].element[+].code = #21382
* group[=].element[=].target[0].code = #proce-0002-00036
* group[=].element[=].target[0].relationship = #equivalent

* group[=].element[+].code = #8143
* group[=].element[=].target[0].code = #proce-0002-00038
* group[=].element[=].target[0].relationship = #equivalent

* group[=].element[+].code = #10426
* group[=].element[=].target[0].code = #proce-0002-00039
* group[=].element[=].target[0].relationship = #equivalent

* group[=].element[+].code = #10430
* group[=].element[=].target[0].code = #proce-0002-00040
* group[=].element[=].target[0].relationship = #equivalent

* group[=].element[+].code = #10437
* group[=].element[=].target[0].code = #proce-0002-00041
* group[=].element[=].target[0].relationship = #equivalent

* group[=].element[+].code = #10065
* group[=].element[=].target[0].code = #proce-0002-00045
* group[=].element[=].target[0].relationship = #equivalent

* group[=].element[+].code = #10399
* group[=].element[=].target[0].code = #proce-0002-00046
* group[=].element[=].target[0].relationship = #equivalent

* group[=].element[+].code = #13753
* group[=].element[=].target[0].code = #proce-0002-00047
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #15940
* group[=].element[=].target[0].code = #proce-0002-00001
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #10899
* group[=].element[=].target[0].code = #proce-0002-00049
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #10902
* group[=].element[=].target[0].code = #proce-0002-00051
* group[=].element[=].target[0].relationship = #equivalent

* group[=].element[+].code = #10903
* group[=].element[=].target[0].code = #proce-0002-00053
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #10900
* group[=].element[=].target[0].code = #proce-0002-00047
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #10904
* group[=].element[=].target[0].code = #proce-0002-00054
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #10943
* group[=].element[=].target[0].code = #proce-0002-00062
* group[=].element[=].target[0].relationship = #equivalent

* group[=].element[+].code = #10960
* group[=].element[=].target[0].code = #proce-0002-00063
* group[=].element[=].target[0].relationship = #equivalent

* group[=].element[+].code = #10952
* group[=].element[=].target[0].code = #proce-0002-00064
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #10958
* group[=].element[=].target[0].code = #proce-0002-00067
* group[=].element[=].target[0].relationship = #equivalent

* group[=].element[+].code = #10959
* group[=].element[=].target[0].code = #proce-0002-00068
* group[=].element[=].target[0].relationship = #equivalent

* group[=].element[+].code = #11228
* group[=].element[=].target[0].code = #proce-0002-00049
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #11225
* group[=].element[=].target[0].code = #proce-0002-00072
* group[=].element[=].target[0].relationship = #equivalent

* group[=].element[+].code = #11242
* group[=].element[=].target[0].code = #proce-0002-00073
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #11240
* group[=].element[=].target[0].code = #proce-0002-00075
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #11241
* group[=].element[=].target[0].code = #proce-0002-00053
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #11574
* group[=].element[=].target[0].code = #proce-0002-00001
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #11579
* group[=].element[=].target[0].code = #proce-0002-00076
* group[=].element[=].target[0].relationship = #equivalent

* group[=].element[+].code = #10905
* group[=].element[=].target[0].code = #proce-0002-00054
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #11633
* group[=].element[=].target[0].code = #proce-0002-00080
* group[=].element[=].target[0].relationship = #equivalent

* group[=].element[+].code = #11634
* group[=].element[=].target[0].code = #proce-0002-00080
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #11635
* group[=].element[=].target[0].code = #proce-0002-00080
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #21629
* group[=].element[=].target[0].code = #proce-0002-00082
* group[=].element[=].target[0].relationship = #equivalent

* group[=].element[+].code = #13263
* group[=].element[=].target[0].code = #proce-0002-00015
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #13273
* group[=].element[=].target[0].code = #proce-0002-00086
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #13274
* group[=].element[=].target[0].code = #proce-0002-00086
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #13275
* group[=].element[=].target[0].code = #proce-0002-00015
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #13370
* group[=].element[=].target[0].code = #proce-0002-00015
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #6755
* group[=].element[=].target[0].code = #proce-0002-00021
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #17368
* group[=].element[=].target[0].code = #proce-0002-00099
* group[=].element[=].target[0].relationship = #equivalent

* group[=].element[+].code = #17367
* group[=].element[=].target[0].code = #proce-0002-00021
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #17369
* group[=].element[=].target[0].code = #proce-0002-00101
* group[=].element[=].target[0].relationship = #equivalent

* group[=].element[+].code = #17371
* group[=].element[=].target[0].code = #proce-0002-00103
* group[=].element[=].target[0].relationship = #equivalent

* group[=].element[+].code = #17377
* group[=].element[=].target[0].code = #proce-0002-00109
* group[=].element[=].target[0].relationship = #equivalent

* group[=].element[+].code = #17378
* group[=].element[=].target[0].code = #proce-0002-00011
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #1955
* group[=].element[=].target[0].code = #proce-0002-00054
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #1933
* group[=].element[=].target[0].code = #proce-0002-00054
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #9516
* group[=].element[=].target[0].code = #proce-0002-00053
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #21083
* group[=].element[=].target[0].code = #proce-0002-00115
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #10421
* group[=].element[=].target[0].code = #proce-0002-00116
* group[=].element[=].target[0].relationship = #equivalent

* group[=].element[+].code = #10406
* group[=].element[=].target[0].code = #proce-0002-00117
* group[=].element[=].target[0].relationship = #equivalent

* group[=].element[+].code = #10423
* group[=].element[=].target[0].code = #proce-0002-00118
* group[=].element[=].target[0].relationship = #equivalent

* group[=].element[+].code = #10390
* group[=].element[=].target[0].code = #proce-0002-00119
* group[=].element[=].target[0].relationship = #equivalent

* group[=].element[+].code = #10394
* group[=].element[=].target[0].code = #proce-0002-00120
* group[=].element[=].target[0].relationship = #equivalent

* group[=].element[+].code = #10396
* group[=].element[=].target[0].code = #proce-0002-00121
* group[=].element[=].target[0].relationship = #equivalent

* group[=].element[+].code = #10401
* group[=].element[=].target[0].code = #proce-0002-00122
* group[=].element[=].target[0].relationship = #equivalent

* group[=].element[+].code = #10409
* group[=].element[=].target[0].code = #proce-0002-00123
* group[=].element[=].target[0].relationship = #equivalent

* group[=].element[+].code = #10420
* group[=].element[=].target[0].code = #proce-0002-00124
* group[=].element[=].target[0].relationship = #equivalent

* group[=].element[+].code = #10428
* group[=].element[=].target[0].code = #proce-0002-00125
* group[=].element[=].target[0].relationship = #equivalent

* group[=].element[+].code = #10391
* group[=].element[=].target[0].code = #proce-0002-00126
* group[=].element[=].target[0].relationship = #equivalent

* group[=].element[+].code = #10393
* group[=].element[=].target[0].code = #proce-0002-00127
* group[=].element[=].target[0].relationship = #equivalent

* group[=].element[+].code = #10397
* group[=].element[=].target[0].code = #proce-0002-00128
* group[=].element[=].target[0].relationship = #equivalent

* group[=].element[+].code = #10402
* group[=].element[=].target[0].code = #proce-0002-00129
* group[=].element[=].target[0].relationship = #equivalent

* group[=].element[+].code = #10408
* group[=].element[=].target[0].code = #proce-0002-00130
* group[=].element[=].target[0].relationship = #equivalent

* group[=].element[+].code = #10410
* group[=].element[=].target[0].code = #proce-0002-00131
* group[=].element[=].target[0].relationship = #equivalent

* group[=].element[+].code = #10412
* group[=].element[=].target[0].code = #proce-0002-00132
* group[=].element[=].target[0].relationship = #equivalent

* group[=].element[+].code = #10424
* group[=].element[=].target[0].code = #proce-0002-00133
* group[=].element[=].target[0].relationship = #equivalent

* group[=].element[+].code = #10431
* group[=].element[=].target[0].code = #proce-0002-00134
* group[=].element[=].target[0].relationship = #equivalent

* group[=].element[+].code = #10433
* group[=].element[=].target[0].code = #proce-0002-00135
* group[=].element[=].target[0].relationship = #equivalent

* group[=].element[+].code = #10417
* group[=].element[=].target[0].code = #proce-0002-00136
* group[=].element[=].target[0].relationship = #equivalent

* group[=].element[+].code = #10419
* group[=].element[=].target[0].code = #proce-0002-00137
* group[=].element[=].target[0].relationship = #equivalent

* group[=].element[+].code = #10405
* group[=].element[=].target[0].code = #proce-0002-00138
* group[=].element[=].target[0].relationship = #equivalent

* group[=].element[+].code = #10429
* group[=].element[=].target[0].code = #proce-0002-00139
* group[=].element[=].target[0].relationship = #equivalent

* group[=].element[+].code = #10436
* group[=].element[=].target[0].code = #proce-0002-00140
* group[=].element[=].target[0].relationship = #equivalent

* group[=].element[+].code = #18348
* group[=].element[=].target[0].code = #proce-0002-00086
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #35852
* group[=].element[=].target[0].code = #proce-0002-00144
* group[=].element[=].target[0].relationship = #equivalent

* group[=].element[+].code = #19232
* group[=].element[=].target[0].code = #proce-0002-00145
* group[=].element[=].target[0].relationship = #equivalent

* group[=].element[+].code = #28980
* group[=].element[=].target[0].code = #proce-0002-00146
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #22164
* group[=].element[=].target[0].code = #proce-0002-00053
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #22204
* group[=].element[=].target[0].code = #proce-0002-00150
* group[=].element[=].target[0].relationship = #equivalent

* group[=].element[+].code = #35864
* group[=].element[=].target[0].code = #proce-0002-00151
* group[=].element[=].target[0].relationship = #equivalent

* group[=].element[+].code = #23738
* group[=].element[=].target[0].code = #proce-0002-00146
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #23759
* group[=].element[=].target[0].code = #proce-0002-00157
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #23887
* group[=].element[=].target[0].code = #proce-0002-00159
* group[=].element[=].target[0].relationship = #equivalent

* group[=].element[+].code = #23903
* group[=].element[=].target[0].code = #proce-0002-00160
* group[=].element[=].target[0].relationship = #equivalent

* group[=].element[+].code = #23905
* group[=].element[=].target[0].code = #proce-0002-00049
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #23910
* group[=].element[=].target[0].code = #proce-0002-00115
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #23920
* group[=].element[=].target[0].code = #proce-0002-00073
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #35885
* group[=].element[=].target[0].code = #proce-0002-00176
* group[=].element[=].target[0].relationship = #equivalent

* group[=].element[+].code = #24381
* group[=].element[=].target[0].code = #proce-0002-00064
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #10901
* group[=].element[=].target[0].code = #proce-0002-00004
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #24382
* group[=].element[=].target[0].code = #proce-0002-00049
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #28057
* group[=].element[=].target[0].code = #proce-0002-00201
* group[=].element[=].target[0].relationship = #equivalent

* group[=].element[+].code = #28459
* group[=].element[=].target[0].code = #proce-0002-00073
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #27702
* group[=].element[=].target[0].code = #proce-0002-00049
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #25269
* group[=].element[=].target[0].code = #proce-0002-00053
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #28128
* group[=].element[=].target[0].code = #proce-0002-00001
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #25700
* group[=].element[=].target[0].code = #proce-0002-00215
* group[=].element[=].target[0].relationship = #equivalent

* group[=].element[+].code = #35898
* group[=].element[=].target[0].code = #proce-0002-00216
* group[=].element[=].target[0].relationship = #equivalent

* group[=].element[+].code = #35894
* group[=].element[=].target[0].code = #proce-0002-00217
* group[=].element[=].target[0].relationship = #equivalent

* group[=].element[+].code = #25690
* group[=].element[=].target[0].code = #proce-0002-00219
* group[=].element[=].target[0].relationship = #equivalent

* group[=].element[+].code = #25689
* group[=].element[=].target[0].code = #proce-0002-00221
* group[=].element[=].target[0].relationship = #equivalent

* group[=].element[+].code = #25705
* group[=].element[=].target[0].code = #proce-0002-00224
* group[=].element[=].target[0].relationship = #equivalent

* group[=].element[+].code = #25691
* group[=].element[=].target[0].code = #proce-0002-00225
* group[=].element[=].target[0].relationship = #equivalent

* group[=].element[+].code = #25692
* group[=].element[=].target[0].code = #proce-0002-00226
* group[=].element[=].target[0].relationship = #equivalent

* group[=].element[+].code = #25693
* group[=].element[=].target[0].code = #proce-0002-00227
* group[=].element[=].target[0].relationship = #equivalent

* group[=].element[+].code = #25697
* group[=].element[=].target[0].code = #proce-0002-00228
* group[=].element[=].target[0].relationship = #equivalent

* group[=].element[+].code = #25698
* group[=].element[=].target[0].code = #proce-0002-00229
* group[=].element[=].target[0].relationship = #equivalent

* group[=].element[+].code = #25694
* group[=].element[=].target[0].code = #proce-0002-00230
* group[=].element[=].target[0].relationship = #equivalent

* group[=].element[+].code = #25695
* group[=].element[=].target[0].code = #proce-0002-00231
* group[=].element[=].target[0].relationship = #equivalent

* group[=].element[+].code = #25696
* group[=].element[=].target[0].code = #proce-0002-00232
* group[=].element[=].target[0].relationship = #equivalent

* group[=].element[+].code = #25699
* group[=].element[=].target[0].code = #proce-0002-00233
* group[=].element[=].target[0].relationship = #equivalent

* group[=].element[+].code = #10962
* group[=].element[=].target[0].code = #proce-0002-00244
* group[=].element[=].target[0].relationship = #equivalent

* group[=].element[+].code = #26263
* group[=].element[=].target[0].code = #proce-0002-00015
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #26269
* group[=].element[=].target[0].code = #proce-0002-00053
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #28977
* group[=].element[=].target[0].code = #proce-0002-00157
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #35914
* group[=].element[=].target[0].code = #proce-0002-00004
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #35916
* group[=].element[=].target[0].code = #proce-0002-00249
* group[=].element[=].target[0].relationship = #equivalent

* group[=].element[+].code = #37723
* group[=].element[=].target[0].code = #proce-0002-00004
* group[=].element[=].target[0].relationship = #source-is-narrower-than-target

* group[=].element[+].code = #29683
* group[=].element[=].target[0].code = #proce-0002-00053
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #29698
* group[=].element[=].target[0].code = #proce-0002-00260
* group[=].element[=].target[0].relationship = #equivalent

* group[=].element[+].code = #36529
* group[=].element[=].target[0].code = #proce-0002-00309
* group[=].element[=].target[0].relationship = #equivalent

* group[=].element[+].code = #37879
* group[=].element[=].target[0].code = #proce-0002-00021
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #34993
* group[=].element[=].target[0].code = #proce-0002-00157
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #36673
* group[=].element[=].target[0].code = #proce-0002-00049
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #36677
* group[=].element[=].target[0].code = #proce-0002-00311
* group[=].element[=].target[0].relationship = #equivalent

* group[=].element[+].code = #10909
* group[=].element[=].target[0].code = #proce-0002-00075
* group[=].element[=].target[0].relationship = #related-to

* group[=].element[+].code = #10961
* group[=].element[=].target[0].code = #proce-0002-00320
* group[=].element[=].target[0].relationship = #equivalent

* group[=].element[+].code = #36700
* group[=].element[=].target[0].code = #proce-0002-00326
* group[=].element[=].target[0].relationship = #equivalent

* group[=].element[+].code = #11580
* group[=].element[=].target[0].code = #proce-0002-00333
* group[=].element[=].target[0].relationship = #equivalent
