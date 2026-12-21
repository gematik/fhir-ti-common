
FHIR Data Services der TI verarbeiten FHIR-Ressourcen auf Grundlage definierter FHIR-Profile und weiterer Vorgaben der jeweils zugrunde liegenden Implementation Guides. Für eine einheitliche und reproduzierbare Verarbeitung ist dabei insbesondere relevant, welche Versionen der verwendeten FHIR-Artefakte der Implementierung und Validierung zugrunde liegen.

Neben der strukturellen Validierung anhand von FHIR-Profilen können zusätzliche fachliche oder anwendungsübergreifende Vorgaben für die Verarbeitung von FHIR-Ressourcen bestehen. Diese können insbesondere Prüfungen erfordern, die nicht allein durch die FHIR-Profilierung oder einen FHIR-Validator abgebildet werden können.

Die folgenden Abschnitte beschreiben eine gemeinsame Vorgehensweise für FHIR-basierte TI-Services und beteiligte Systeme.

### Package-Abhängigkeiten und Validierungsgrundlage

Die in einem Implementation Guide (IG) direkt deklarierten FHIR-Package-Abhängigkeiten legen fest, welche Versionen externer FHIR-Artefakte für diesen IG maßgeblich sind.

Ausschließlich transitive Abhängigkeiten gelten nicht als verbindliche Grundlage für die Definition der Profile dieses IG. Verwendet der IG Artefakte aus einem solchen Package direkt, deklariert er das Package mit der vorgesehenen Version als direkte Abhängigkeit.

Für die Validierung gilt die IG-Version, nach der der FHIR Data Service die Instanz an der jeweiligen Schnittstelle verarbeitet. Unterstützt der Dienst mehrere IGs oder mehrere Versionen eines IG parallel, verwendet er für jede Kombination aus IG und Version einen eigenen Validierungskontext. Die in <i>meta.profile</i> angegebenen Profile löst der Dienst innerhalb des maßgeblichen Kontexts auf und prüft die Instanz gegen diese Profile.

Pro Validierungskontext wird jedes Package in genau einer Version verwendet. Die im IG direkt deklarierte Version hat Vorrang vor abweichenden Versionen aus transitiven Abhängigkeiten. Ist ein Package ausschließlich transitiv in mehreren Versionen eingebunden, deklariert der IG die vorgesehene Version als direkte Abhängigkeit. Die Auflösung der Package-Abhängigkeiten wird vor der Veröffentlichung geprüft.

Zur Validierungsgrundlage gehören neben den deklarierten Paketabhängigkeiten auch die separat bereitzustellenden Terminologiepakete. Dazu zählen für die betreffenden Bindings das KBV-Paket `kbv.all.st` und das TI-Terminologiepaket `de.gematik.terminology`. Für jedes dieser Pakete gilt die jeweils festgelegte Mindestversion.

Für das TI-Terminologiepaket gilt mindestens die zum Veröffentlichungsstand dieses IG aktuelle Version des FHIR-Pakets aus gemIG_TI_Terminology. Produkttypsteckbriefe können eine neuere Mindestversion festlegen. Diese Regel gilt auch für Implementation Guides, die auf TI Common aufbauen.

Implementierungen können die Versionen der separat bereitzustellenden Terminologiepakete über ihre Konfiguration festlegen oder zur Laufzeit aktualisieren. Dadurch lässt sich beispielsweise eine neuere Version der KBV-Schlüsseltabellen oder der TI-Terminologie einbinden, ohne das TI-Common-Paket oder einen darauf aufbauenden IG erneut zu veröffentlichen. Dabei gelten weiterhin die für den jeweiligen Validierungskontext vorgegebenen Mindestversionen und expliziten Versionsreferenzen. Pro Validierungskontext wird auch nach einer Aktualisierung genau eine Version je Paket verwendet.

Eine Offline-Prüfung von Codes aus `IFA_DARREICHUNGSFORM` setzt voraus, dass dem Validator die IFA-Codeliste vorliegt.

Bei versionierten Terminologiereferenzen ist die angegebene Version für die Validierung maßgeblich. Dies gilt auch, wenn ein Backport-Paket ein Terminologieartefakt mit derselben Canonical-URL in einer anderen Version enthält.

Durch die explizite Deklaration der verwendeten Packages und ihrer Versionen wird sichergestellt, dass sowohl bei der Implementierung als auch bei der Validierung ein einheitlicher und reproduzierbarer Stand der zugrunde liegenden FHIR-Artefakte verwendet wird.



#### Beispiel: Verwendung von Artefakten aus einer transitiven Abhängigkeit

Das FHIR-Package eines Implementation Guides (Package A) deklariert Package B als direkte Abhängigkeit. Package B besitzt wiederum eine Abhängigkeit zu Package C:

- `Package A → Package B → Package C`

Solange Artefakte aus Package C ausschließlich aufgrund der Abhängigkeiten von Package B benötigt werden, ist Package C für Package A eine transitive Abhängigkeit.

Verwendet Package A dagegen selbst ein Profil, eine Extension, ein ValueSet oder ein anderes Artefakt aus Package C, ist Package C zusätzlich mit der verwendeten Version als direkte Abhängigkeit zu deklarieren:

- `Package A → Package B`
- `Package A → Package C`

Damit wird explizit festgelegt, welche Version von Package C für den Implementation Guide maßgeblich ist. Änderungen der Abhängigkeiten von Package B verändern dadurch nicht implizit die für Package A vorgesehene Version von Package C.

#### Beispiel: Validierung von FHIR-Daten

Package A deklariert Package B und Package C mit den jeweils vorgesehenen Versionen als direkte Abhängigkeiten:

- `Package A → Package B`
- `Package A → Package C`

Bei der Validierung von FHIR-Ressourcen nach dem IG von Package A werden Package B und Package C in den dort direkt deklarierten Versionen verwendet. Verweist Package B auf eine andere Version von Package C, gilt für die Validierung weiterhin die Version von Package C, die Package A direkt deklariert.

### Strukturierte Dosierinformationen

Der [Medication IG DE] der HL7 DE definiert als ersten Anwendungsfall für die deutschlandweite Nutzung von Profilen für den Arzneimittelbereich die Angabe strukturierter Dosierinformationen.

In diesem IG wurden Festlegungen getroffen wie diese Dosierungen anzugeben und zu validieren sind. Neben der FHIR-Struktur, die durch die Profildefinitionen vorgegeben ist, müssen FHIR Data Services der TI auch außerhalb der FHIR-Validierung die textuelle Repräsentation der Dosierung prüfen.

Client-Systeme können Dosierinformationen strukturiert oder als Freitext an einen FHIR Data Service übertragen. Für die Dosierinformation wird in einer dafür vorgesehenen Extension eine textuelle Repräsentation bereitgestellt. Bei strukturierten Dosierinformationen wird diese aus den strukturierten Angaben generiert; bei einer Dosierung als Freitext wird die textuelle Angabe entsprechend übernommen. Der FHIR Data Service prüft diese textuelle Repräsentation anschließend nach den Vorgaben des Algorithmus.

Für die Erzeugung und Validierung des Dosiertextes gilt die [dgMP-DosageTextgenerierung-Spezifikation] von HL7 Deutschland in der jeweils maßgeblichen Algorithmusversion. Das [dgMP-DosageTextgenerierung-Skript] ist eine Beispielimplementierung. Bei Abweichungen gilt die Spezifikation.

#### Umsetzung für Clients
Client-Systeme, die strukturierte Dosierinformationen schreiben, müssen neben dieser eine textuelle Repräsentation erzeugen und in der Instanz angeben. Fehlende Angaben der textuellen Repräsentation, sowie deren Metadaten, werden vom FHIR Data Service als invalide abgewiesen.

Client-Systeme, die strukturierte Dosierinformationen lesen, müssen in der Lage sein, mindestens die textuelle Repräsentation anzuzeigen. Darüber hinaus können lesende Client-Systeme auch Logiken auf den Dosierinformationen aufbauen und dem Nutzer Funktionalitäten bereitstellen (bspw. die Erinnerung zur Einnahme von Medikamenten).

Im Verordnungsdatensatz und der Dispensierinformation für ein Arzneimittel können Angaben zur Dosierung gemacht werden. Im Kontext des digital gestützten Medikationsprozesses (dgMP) gibt es hierfür einen übergreifenden FHIR Implementation Guide [Medication IG DE] von HL7 Deutschland e.V., der entsprechende Vorgaben dazu macht. Hierzu muss u.a. für jede Angabe der Dosierung eine textuelle Darstellung nach [dgMP-DosageTextgenerierung-Spezifikation] erzeugt und im Datensatz angegeben werden.

#### Umsetzung für den FHIR Data Service
Der FHIR Data Service muss eingehende Instanzen zunächst gemäß FHIR validieren und nachfolgend überprüfen, ob die textuelle Repräsentation der Dosierung dem Ergebnis des Algorithmus, der im [dgMP-DosageTextgenerierung-Spezifikation] definiert ist, entspricht. Falls das Client-System keinen korrekten Text erzeugt und übermittelt hat, wird die Instanz mit einem entsprechenden Fehler abgewiesen und überträgt auch die erwartete textuelle Repräsentation der Dosierung. Eine Auflistung an Beispielen ist hier zu finden: [Medication IG - Beispiele](https://ig.fhir.de/igs/medication/2.0.0/dosierung-beispiele.html).

#### Validierung von strukturierten Dosierungen

In FHIR-Ressourcen ist es möglich, strukturierte Dosierinformationen anzugeben. Diese Angaben sind im komplexen FHIR-Datentyp _Dosage_ definiert. Beispielsweise bieten die FHIR-Ressourcen _MedicationRequest_ und _MedicationDispense_ die Möglichkeit, diese Angaben unter _dosagelnstruction_ zu vermerken. Der [Medication IG DE] legt für den dgMP fest, dass diese strukturierten Dosierinformationen zusätzlich als textuelle Repräsentation von erzeugenden Systemen bereitgestellt und von entgegennehmenden zentralen Diensten validiert werden müssen. Der FHIR Data Service ist daher verpflichtet, über die strukturelle FHIR-Validierung hinaus sicherzustellen, dass die textuelle Repräsentation mit den strukturierten Dosierinformationen übereinstimmt.

Der FHIR Data Service vergleicht den übermittelten Dosiertext mit dem Ergebnis nach der [dgMP-DosageTextgenerierung-Spezifikation] für die angegebene Algorithmusversion und Sprache. Das Ausgabeformat kann sich zwischen Hauptversionen ändern.

Algorithmusversion und Sprache stehen in der Extension `generatedDosageInstructionsMeta` unter

- `.extension:language`
- `.extension: algorithmVersion`

Diese Werte werden bei der Validierung berücksichtigt, sodass nur Repräsentationen entsprechend einer gültigen Version und Sprache im FHIR Data Service eingestellt werden können.

Die Validierung von Dosierungen gilt jeweils für freitextliche Dosierinformationen (_.dosagelnstruction.text_), sowie für strukturierte Dosierinformationen (_.dosagelnstruction.timing_ und _.dosagelnstruction.doseAndRate_). Eine unstrukturierte Freitextangabe der Dosierung ist weiterhin möglich. Hierzu ist unter _extension[renderedDosagelnstruction]_ der identische Text wie in _.dosagelnstruction.text_ anzugeben.

#### Anforderungen an einen FHIR Data Service

<requirement conformance="SHALL" key="IG-TI83690KSY" title="Strukturierte Dosierung - Validierung von Version und Sprache" version="0">
    <meta lockversion="false"/>
    <actor name="TI-Flow_FD" description="TI-Flow-Fachdienst">
        <testProcedure id="Produkttest">funkt. Eignung: Test Produkt/FA</testProcedure>
    </actor>
    <actor name="EPA-Medication-Service" description="EPA-Medication-Service">
        <testProcedure id="Produkttest">funkt. Eignung: Test Produkt/FA</testProcedure>
    </actor>
    Der FHIR Data Service MUSS für die Validierung von Dosierungen die Angaben von Version und Sprache unter
    <ul>
        <li>MedicationRequest.extension.generatedDosageInstructionsMeta</li>
        <li>MedicationDispense.extension.generatedDosageInstructionsMeta</li>
        <li>MedicationStatement.extension.generatedDosageInstructionsMeta</li>
    </ul>
    mit dem aktuellen Implementierungsstand vergleichen und bei Abweichungen die Operation mit dem HTTP-Fehlercode 400 und einer Fehlermeldung inklusive implementierter Version und Sprache abbrechen.
</requirement>

<requirement conformance="SHALL" key="IG-TI96213YXB" title="Strukturierte Dosierung - Validierung der generierten Dosierungsangabe" version="0">
    <meta lockversion="false"/>
    <actor name="TI-Flow_FD" description="TI-Flow-Fachdienst">
        <testProcedure id="Produkttest">funkt. Eignung: Test Produkt/FA</testProcedure>
    </actor>
    <actor name="EPA-Medication-Service" description="EPA-Medication-Service">
        <testProcedure id="Produkttest">funkt. Eignung: Test Produkt/FA</testProcedure>
    </actor>
     Der FHIR Data Service MUSS für die Validierung von Dosierungen prüfen, ob der in
    <ul>
        <li>MedicationRequest.extension:renderedDosageInstruction</li>
        <li>MedicationDispense.extension:renderedDosageInstruction</li>
        <li>MedicationStatement.extension:renderedDosageInstruction</li>
    </ul>
angegebene String den Vorgaben der Validierung von strukturierten Dosierungen entspricht und andernfalls die Operation mit dem HTTP Status Code 400 und einer Fehlermeldung inklusive erwarteter textueller Repräsentation abbrechen.
</requirement>

<requirement conformance="SHALL" key="IG-TI17421K31" title="Strukturierte Dosierung - Implementierung der Dosiertexterzeugung" version="1">
    <meta lockversion="false"/>
    <actor name="TI-Flow_FD" description="TI-Flow-Fachdienst">
        <testProcedure id="Produkttest">funkt. Eignung: Test Produkt/FA</testProcedure>
    </actor>
    <actor name="EPA-Medication-Service" description="EPA-Medication-Service">
        <testProcedure id="Produkttest">funkt. Eignung: Test Produkt/FA</testProcedure>
    </actor>
     Der FHIR Data Service MUSS für die Validierung von Dosierungen eine Implementierung des [dgMP-DosageTextgenerierung-Spezifikation] bereitstellen, womit strukturierte Dosierinformationen validiert werden können.
</requirement>

<requirement conformance="SHALL" key="IG-TI74988KAT" title="Strukturierte Dosierung - Bereitstellen von Versionen und Sprachen" version="1">
    <meta lockversion="false"/>
    <actor name="TI-Flow_FD" description="TI-Flow-Fachdienst">
        <testProcedure id="Produkttest">funkt. Eignung: Test Produkt/FA</testProcedure>
    </actor>
    <actor name="EPA-Medication-Service" description="EPA-Medication-Service">
        <testProcedure id="Produkttest">funkt. Eignung: Test Produkt/FA</testProcedure>
    </actor>
     Der FHIR Data Service MUSS für die Validierung von Dosierungen Implementierungen des [dgMP-DosageTextgenerierung-Spezifikation] mit unterschiedlichen Versionen und Sprachen verwalten können.
</requirement>

<requirement conformance="SHALL" key="IG-TI39852FY6" title="Strukturierte Dosierung - Unterstützen mehrerer Versionen" version="0">
    <meta lockversion="false"/>
     <actor name="TI-Flow_FD" description="TI-Flow-Fachdienst">
        <testProcedure id="Produkttest">funkt. Eignung: Test Produkt/FA</testProcedure>
    </actor>
    <actor name="EPA-Medication-Service" description="EPA-Medication-Service">
        <testProcedure id="Produkttest">funkt. Eignung: Test Produkt/FA</testProcedure>
    </actor>
     Der FHIR Data Service MUSS bei der Validierung einer Instanz die zur jeweiligen Kombination aus Version und Sprache passende Implementierung des [dgMP-DosageTextgenerierung-Spezifikation] heranziehen.
</requirement>

<requirement conformance="SHALL" key="IG-TI43381BV9" title="Strukturierte Dosierung - Anwendung der Validierung" version="0">
    <meta lockversion="false"/>
    <actor name="TI-Flow_FD" description="TI-Flow-Fachdienst">
        <testProcedure id="Produkttest">funkt. Eignung: Test Produkt/FA</testProcedure>
    </actor>
    <actor name="EPA-Medication-Service" description="EPA-Medication-Service">
        <testProcedure id="Produkttest">funkt. Eignung: Test Produkt/FA</testProcedure>
    </actor>
     Der FHIR Data Service MUSS die Validierung von Dosierungen anwenden, wenn eines der folgenden Felder in einer FHIR-Ressource vorhanden ist:
    <ul>
        <li>MedicationRequest.dosageInstruction</li>
        <li>MedicationDispense.dosageInstruction</li>
        <li>MedicationStatement.dosage</li>
        <li>MedicationRequest.extension:renderedDosageInstruction</li>
        <li>MedicationDispense.extension:renderedDosageInstruction</li>
        <li>MedicationStatement.extension:renderedDosageInstruction</li>
    </ul>
</requirement>

<requirement conformance="SHALL" key="IG-TI20681JNN" title="Strukturierte Dosierung - Rückgabe erwarteter Dosierungstext" version="0">
    <meta lockversion="false"/>
    <actor name="TI-Flow_FD" description="TI-Flow-Fachdienst">
        <testProcedure id="Produkttest">funkt. Eignung: Test Produkt/FA</testProcedure>
    </actor>
    <actor name="EPA-Medication-Service" description="EPA-Medication-Service">
        <testProcedure id="Produkttest">funkt. Eignung: Test Produkt/FA</testProcedure>
    </actor>
     Der FHIR Data Service MUSS im Falle einer fehlerhaften Instanz den erwarteten Dosierungstext unformatiert in <i>OperationOutcome.issue.extension:expectedDosageText.valueMarkdown</i> einsetzen.
</requirement>

**Beispiel für ein OperationOutcome mit erwartetem Dosierungstext nach Algorithmusversion `2.0.0`**
<div class="gem-ig-example" data-title="OperationOutcome (JSON)">
    {% fragment OperationOutcome/5ab6bca4-fbdf-49c3-a693-a065187cffd6 JSON %}
</div>
<div class="gem-ig-example" data-title="OperationOutcome (XML)">
    {% fragment OperationOutcome/5ab6bca4-fbdf-49c3-a693-a065187cffd6 XML %}
</div>