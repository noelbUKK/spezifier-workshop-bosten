Profile: NBPatientProfil
Parent: Patient
Title: "NB´s Patienten-Profil"
Description: "Dies ist ein Profil einer Patientenressource von NB für die Übung"

* name 1..3 MS //1..3 = kardinalität (1 minimum & 3 maximum) und MS = Must Support
  * given MS //zum einrücken immer 2 Leerzeichen
  * family 1.. MS
* birthDate MS
* address 1.. MS
* address only NBAdresseProfil //Muss-Verweis auf MeineAdresse-Profil
* contact.address only NBAdresseProfil


Profile: NBAdresseProfil
Parent: Address
Title: "NB´s Adress-Profil"
Description: "Dies ist ein Profil einer AdressenRessource von NB für die Übung"
* insert Metadaten
* use MS
* line 1.. MS //1.. bedeutet minimum 1 & beliebig viele Werte
  * ^short = "Adresszeile"
* postalCode 1.. MS
  * ^short = "Postleitzahl"
  * ^comment = "Wichtig für Statistik"
* city 1.. MS
  * ^comment = "Stadt ist wichtig, weil sonst Brief nicht ankommt"
* extension contains http://fhir.ufp/StructureDefinition/planet named planet 1..1 MS //1...1 minimal 1 & maximum 1
  * ^comment = "Angabe zum Planeten ist wichtig für Poststelle"
* extension contains Quadranten named quadrant 0..1 MS
  

  Instance: BeispielPatientNB1
  InstanceOf: NBPatientProfil
  Description: "Dies ist ein Beispielpatient von NB"
* name[+] //das Plus erlaubt mehrere Einträge im Profil dann zu haben. ohne das würde immer das davor überschrieben werden
  * family = "BNachname"
  * given = "NVorname"
* name[+]
  * family = "BNachname1"
  * given = "NVorname1"
* name[+]
  * family = "BNachname2"
  * given = "NVorname2"
* gender = #male
* address
  * line = "Milchstr. 42"
  * postalCode = "12345"
  * city = "Spöck"
  * extension[planet].valueString = "Erde"
  * extension[quadrant].valueCode = #alpha


CodeSystem: QuadrantenDerMilchstrasse
Title: "Quadranten der Milchstraße"
Description: "Terminologie zur Codierung der Quadranten der Milchstraße"
* insert Metadaten
* #alpha "Alpha-Quadrant" "Alpha-Quadrant der Milchstraße"
* #beta "Beta-Quadrant" "Beta-Quadrant der Milchstraße"
* #gamma "Gamma-Quadrant" "Gamma-Quadrant der Milchstraße"
* #delta "Delta-Quadrant" "Delta-Quadrant der Milchstraße"

ValueSet: QuadrantenValueSet
* insert Metadaten
* include codes from system QuadrantenDerMilchstrasse

Extension: Quadranten
* value[x] only code
* value[x] from QuadrantenValueSet (required)

RuleSet: Metadaten
* ^purpose = "Dies ist ein Test"
* ^copyright = "Jeder kann machen, was er will"