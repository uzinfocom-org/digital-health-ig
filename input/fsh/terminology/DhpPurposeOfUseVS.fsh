ValueSet: DhpPurposeOfUseVS
Id: dhp-purpose-of-use-vs
Title: "DHP purpose of use"
Description: "Purposes of use proposed for the first phase of access control on the Uzbekistan Digital Health Platform"
* ^url = "https://terminology.dhp.uz/fhir/core/ValueSet/dhp-purpose-of-use-vs"
* ^status = #draft
* ^experimental = true
* ^extension[0].url = $valueset-supplement
* ^extension[=].valueCanonical = Canonical(ActReasonCS)

// When these codes change, update the purpose of use table in input/pagecontent/restricted-access.md and its ru and uz translations.
* include $v3-ActReason#TREAT
* include $v3-ActReason#COC
* include $v3-ActReason#PATADMIN
* include $v3-ActReason#HPAYMT
* include $v3-ActReason#GOV
* include $v3-ActReason#PATRQT
* include $v3-ActReason#HPRGRP
* include $v3-ActReason#CAREMGT
* include $v3-ActReason#HOPERAT
