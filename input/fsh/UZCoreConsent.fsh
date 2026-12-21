Profile: UZCoreConsent
Parent: Consent
Id: uz-core-consent
Title: "UZ Core Consent"
Description: "Uzbekistan Core Consent profile, used to manage patient consent for data sharing and processing"
* ^experimental = true
* ^status = #active
* ^date = "2025-06-02"
* ^publisher = "Uzinfocom"

* status and subject and period and grantor and sourceAttachment and sourceReference and regulatoryBasis and decision and provision MS
* status from ConsentStateCodesVS (required)

* period
  * start and end MS

* sourceAttachment
  * url and creation MS

* sourceReference only Reference(UZCoreConsent or UZCoreDocumentReference or Contract or UZCoreQuestionnaireResponse)

* policyText only Reference(UZCoreDocumentReference)
* policyText ^short = "Text of the consent the patient read, such as a version of a research consent text"

* regulatoryBasis from ConsentPolicyVS (preferred)
* regulatoryBasis ^slicing.discriminator.type = #value
* regulatoryBasis ^slicing.discriminator.path = "$this"
* regulatoryBasis ^slicing.rules = #open
* regulatoryBasis ^slicing.description = "Regulatory bases from the national value set; codes from other systems are allowed alongside them"
* regulatoryBasis ^slicing.ordered = false
* regulatoryBasis contains dhpRegulatoryBasis 0..* MS
* regulatoryBasis[dhpRegulatoryBasis] from ConsentPolicyVS (required)
* regulatoryBasis[dhpRegulatoryBasis] ^short = "Regulatory basis from the national value set"

* decision from ConsentProvisionTypeVS (required)

* provision
  * action from ConsentActionVS (preferred)
  * action ^slicing.discriminator.type = #value
  * action ^slicing.discriminator.path = "$this"
  * action ^slicing.rules = #open
  * action ^slicing.description = "Actions from the national value set; codes from other systems are allowed alongside them"
  * action ^slicing.ordered = false
  * action contains dhpAction 0..*
  * action[dhpAction] from ConsentActionVS (required)
  * action[dhpAction] ^short = "Action from the national value set"
  * purpose from ConsentPurposeOfUseVS (extensible)

Instance: example-consent
InstanceOf: UZCoreConsent
Description: "Example of a consent"
Usage: #example
* language = #uz
* status = #active
* subject = Reference(example-patient)
* period
  * start = "2025-02-15T14:02:52+05:00"
  * end = "2026-02-15T14:02:52+05:00"
* grantor = Reference(example-patient)
* regulatoryBasis = ConsentPolicyCS#uz-LRU-547
* decision = $consent-provision-type#permit
* provision
  * action = $consent-action#disclose
  * purpose = $v3-ActReason#RECORDMGT
  * period 
    * start = "2025-02-15T14:02:52+05:00"
    * end = "2026-02-15T14:02:52+05:00"

Instance: example-research-consent
InstanceOf: UZCoreConsent
Usage: #example
Title: "Example UZ Core Consent - Research Participation"
Description: "Consent a patient gives in the Patient Portal to participate in a voluntary research group, before answering the study questionnaire."
* language = #uz
* status = #active
* category = $consentscope#research
* subject = Reference(Patient/example-salim)
* date = "2026-12-09"
* period.start = "2026-12-09"
* grantor = Reference(Patient/example-salim)
* regulatoryBasis = ConsentPolicyCS#uz-LRU-547
* policyText = Reference(DocumentReference/example-research-consent-text)
* decision = $consent-provision-type#permit
* provision.purpose = $v3-ActReason#HRESCH

Instance: example-research-consent-inactive
InstanceOf: UZCoreConsent
Usage: #example
Title: "Example UZ Core Consent - Research Participation Ended"
Description: "The research participation consent after the patient left the voluntary research group: the same consent, now inactive."
* language = #uz
* status = #inactive
* category = $consentscope#research
* subject = Reference(Patient/example-salim)
* date = "2026-12-09"
* period
  * start = "2026-12-09"
  * end = "2026-12-15"
* grantor = Reference(Patient/example-salim)
* regulatoryBasis = ConsentPolicyCS#uz-LRU-547
* policyText = Reference(DocumentReference/example-research-consent-text)
* decision = $consent-provision-type#permit
* provision.purpose = $v3-ActReason#HRESCH

Instance: example-research-consent-ineligible
InstanceOf: UZCoreConsent
Usage: #example
Title: "Example UZ Core Consent - Research Participation, Ineligible Patient"
Description: "Consent a patient gives in the Patient Portal to participate in a voluntary research group before answering the study questionnaire, whose answers then exclude participation: the answers are kept and the consent is now inactive."
* language = #uz
* status = #inactive
* category = $consentscope#research
* subject = Reference(Patient/example-nodira)
* date = "2026-12-10"
* period
  * start = "2026-12-10"
  * end = "2026-12-10"
* grantor = Reference(Patient/example-nodira)
* regulatoryBasis = ConsentPolicyCS#uz-LRU-547
* policyText = Reference(DocumentReference/example-research-consent-text)
* decision = $consent-provision-type#permit
* provision.purpose = $v3-ActReason#HRESCH

Instance: example-research-consent-text-agreed
InstanceOf: UZCoreConsent
Title: "Example UZ Core Consent - Agreement to a Research Consent Text"
Description: "Salim's consent to participate in a voluntary research group, given by tapping agree in the Patient Portal after reading version 1.0.0 of the consent text, which policyText points to."
Usage: #example
* language = #uz
* status = #active
* category = $consentscope#research
* subject = Reference(Patient/example-salim)
* date = "2026-12-10"
* period.start = "2026-12-10"
* grantor = Reference(Patient/example-salim)
* regulatoryBasis = ConsentPolicyCS#uz-LRU-547
* policyText = Reference(DocumentReference/example-consent-text-document)
* decision = $consent-provision-type#permit
* provision.purpose = $v3-ActReason#HRESCH
