
Invariant: vris-bdp-1
Description: "An aliquot must reference its parent product (ee Pakendil peab olema viide vanemmaterjalile)"
Severity: #error
Expression: "division.exists() implies parent.exists()"

Invariant: vris-bdp-2
Description: "Cryopreserved material must have storage temperature requirements (ee Külmutatud materjalil peab olema hoiustamistemperatuur)"
Severity: #error
Expression: "property.where(type.coding.code='preservation-state').value.ofType(CodeableConcept).coding.code='cryopreserved' implies storageTempRequirements.exists()"

Invariant: vris-bdp-3
Description: "Fresh material must have an expiration date (ee Värskel materjalil peab olema kehtivusaeg)"
Severity: #error
Expression: "property.where(type.coding.code='preservation-state').value.ofType(CodeableConcept).coding.code='fresh' implies expirationDate.exists()"

Invariant: vris-bdp-4
Description: "Source material must record collection details (ee Lähtematerjalil peavad olema kogumisandmed)"
Severity: #error
Expression: "division.empty() implies collection.exists()"

Invariant: vris-embryo-2
Description: "Instants on kas pakend (division) või üksikembrüo (extension[package]), mitte mõlemat korraga"
Expression: "division.exists() xor extension('https://fhir.ee/vris/StructureDefinition/ee-vris-package').exists()"
Severity: #error

Invariant: vris-embryo-4
Description: "Üksikembrüol peavad olema nii munaraku- kui spermaviide"
Expression: "extension('https://fhir.ee/vris/StructureDefinition/ee-vris-package').empty() or parent.count() >= 2"
Severity: #warning

Invariant: vris-embryo-5
Description: "Pakendil ei tohi olla parent-viiteid; sisu viitab pakendile"
Expression: "division.empty() or parent.empty()"
Severity: #error


Invariant: vris-stim-1
Description: "If ovarian stimulation = false, pre-stimulation treatment, LH suppression and gonadotropin data must not be present. (ee Kui munasarjade stimulatsioon = ei, ei tohi täita stimulatsioonieelse ravi, LH supressiooni ega gonadotropiini andmeid.)"
Severity: #error
Expression: "component.where(code.coding.code = 'ovarian-stimulation').value.ofType(boolean) = false implies component.where(code.coding.code in ('pre-stimulation-treatment' | 'pre-stimulation-treatment-method' | 'lh-suppression' | 'lh-suppression-method' | 'gonadotropin-use')).empty()"

Invariant: vris-stim-2
Description: "A method component may only be present when its corresponding yes/no component is true. (ee Meetodi komponenti tohib täita ainult siis, kui vastav Jah/Ei komponent on true.)"
Severity: #error
Expression: "(component.where(code.coding.code = 'pre-stimulation-treatment-method').exists() implies component.where(code.coding.code = 'pre-stimulation-treatment').value.ofType(boolean) = true) and (component.where(code.coding.code = 'lh-suppression-method').exists() implies component.where(code.coding.code = 'lh-suppression').value.ofType(boolean) = true) and (component.where(code.coding.code = 'final-oocyte-maturation-trigger-method').exists() implies component.where(code.coding.code = 'final-oocyte-maturation-trigger').value.ofType(boolean) = true) and (component.where(code.coding.code = 'luteal-phase-support-method').exists() implies component.where(code.coding.code = 'luteal-phase-support').value.ofType(boolean) = true)"

Invariant: vris-stim-3
Description: "The same method value must not be repeated within a component slice. (ee Sama meetodi väärtust ei tohi komponendi lõikes korrata.)"
Severity: #error
Expression: "component.where(value is CodeableConcept).select(code.coding.code.first() & '|' & value.coding.code.first()).isDistinct()"

Invariant: vris-stim-4
Description: "Each component must have either a value or a dataAbsentReason. The ovarian stimulation component and method components must always have a value. (ee Igal komponendil peab olema kas väärtus või dataAbsentReason. Munasarjade stimulatsiooni ja meetodi komponentidel peab alati olema väärtus — teadmata meetodit ei sisestata.)"
Severity: #error
Expression: "component.all(value.exists() or dataAbsentReason.exists()) and component.where(code.coding.code in ('ovarian-stimulation' | 'pre-stimulation-treatment-method' | 'lh-suppression-method' | 'gonadotropin-use' | 'final-oocyte-maturation-trigger-method' | 'luteal-phase-support-method')).all(value.exists())"