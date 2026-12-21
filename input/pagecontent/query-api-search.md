Diese Seite beschreibt Standard-API-Zugriffe für eine clientseitige Suche und Bereitstellung von Daten eines FHIR Data Service. Im Detail bedeutet dies das Navigieren in Suchergebnisseiten, die kompakte Suche mit verknüpften FHIR-Ressourcen sowie die Suche unter Nutzung von Vergleichsoperatoren.


### Suche

Die FHIR-Schnittstellen eines FHIR Data Service unterstützen standardmäßige [FHIR-Suchoperationen] gemäß den Vorgaben der FHIR-Spezifikation. Bei einer Suche wird ein _Search Set Bundle_ zurückgegeben.

<requirement conformance="SHALL" key="IG-TI43409LRQ" title="Verwendung von entry.search.mode = match" version="0">
    <meta lockversion="false"/>
    <actor name="EPA-Audit-Service" description="EPA-Audit-Service">
        <testProcedure id="Produkttest">funkt. Eignung: Test Produkt/FA</testProcedure>
    </actor>
    <actor name="EPA-Query-Responder" description="EPA-Query-Responder">
        <testProcedure id="Produkttest">funkt. Eignung: Test Produkt/FA</testProcedure>
    </actor>
    <actor name="EPA-Medication-Service" description="EPA-Medication-Service">
        <testProcedure id="Produkttest">funkt. Eignung: Test Produkt/FA</testProcedure>
    </actor>
    <actor name="EPA-MHD-Service" description="EPA-MHD-Service">
        <testProcedure id="Produkttest">funkt. Eignung: Test Produkt/FA</testProcedure>
    </actor>
    <actor name="EPA-Patient-Service" description="EPA-Patient-Service">
        <testProcedure id="Produkttest">funkt. Eignung: Test Produkt/FA</testProcedure>
    </actor>
    <actor name="TI-Flow_FD" description="TI-Flow-Fachdienst">
        <testProcedure id="Produkttest">funkt. Eignung: Test Produkt/FA</testProcedure>
    </actor>
    Der FHIR Data Service MUSS sicherstellen, dass für jede Ressource, die direkt den in der Suchanfrage angegebenen Kriterien entspricht, das Attribut <i>entry.search.mode</i> auf <i>match</i> gesetzt wird.
</requirement>

"Direkt den in der Suchanfrage angegebenen Kriterien entsprechen" heißt in diesem Fall, dass das entsprechende Ergebnis nicht über einen <i>_include</i>- oder <i>_revinclude</i>-Parameter der Ergebnismenge hinzugefügt wurde.

#### fullUrl in FHIR Bundles

<requirement conformance="SHALL" key="IG-TI64797XGV" title="Formatierungsvorgaben für das fullUrl-Feld in FHIR-Bundles" version="0">
    <meta lockversion="false"/>
    <actor name="EPA-Audit-Service" description="EPA-Audit-Service">
        <testProcedure id="Produkttest">funkt. Eignung: Test Produkt/FA</testProcedure>
    </actor>
    <actor name="EPA-Query-Responder" description="EPA-Query-Responder">
        <testProcedure id="Produkttest">funkt. Eignung: Test Produkt/FA</testProcedure>
    </actor>
    <actor name="EPA-Medication-Service" description="EPA-Medication-Service">
        <testProcedure id="Produkttest">funkt. Eignung: Test Produkt/FA</testProcedure>
    </actor>
    <actor name="EPA-MHD-Service" description="EPA-MHD-Service">
        <testProcedure id="Produkttest">funkt. Eignung: Test Produkt/FA</testProcedure>
    </actor>
    <actor name="EPA-Patient-Service" description="EPA-Patient-Service">
        <testProcedure id="Produkttest">funkt. Eignung: Test Produkt/FA</testProcedure>
    </actor>
    <actor name="TI-Flow_FD" description="TI-Flow-Fachdienst">
        <testProcedure id="Produkttest">funkt. Eignung: Test Produkt/FA</testProcedure>
    </actor>
    Der FHIR Data Service MUSS sicherstellen, dass das <i>fullUrl</i>-Feld in jedem <i>Entry</i> (<i>Bundle.entry.fullUrl</i>) wie in der HL7-FHIR-Spezifikation als absolute URL oder als UUID-basierte URI (urn:uuid) angegeben wird. Relative Pfade sind im <i>fullUrl</i>-Feld nicht zulässig. Für absolute URLs gilt zusätzlich, dass sie das Format <i>[base]/[Ressourcentyp]/[ResourceId]</i> aufweisen müssen.
</requirement>

<requirement conformance="SHALL" key="IG-TI29911V07" title="Konsistente Referenzierung innerhalb eines Bundles" version="0">
    <meta lockversion="false"/>
    <actor name="EPA-Audit-Service" description="EPA-Audit-Service">
        <testProcedure id="Produkttest">funkt. Eignung: Test Produkt/FA</testProcedure>
    </actor>
    <actor name="EPA-Query-Responder" description="EPA-Query-Responder">
        <testProcedure id="Produkttest">funkt. Eignung: Test Produkt/FA</testProcedure>
    </actor>
    <actor name="EPA-Medication-Service" description="EPA-Medication-Service">
        <testProcedure id="Produkttest">funkt. Eignung: Test Produkt/FA</testProcedure>
    </actor>
    <actor name="EPA-MHD-Service" description="EPA-MHD-Service">
        <testProcedure id="Produkttest">funkt. Eignung: Test Produkt/FA</testProcedure>
    </actor>
    <actor name="EPA-Patient-Service" description="EPA-Patient-Service">
        <testProcedure id="Produkttest">funkt. Eignung: Test Produkt/FA</testProcedure>
    </actor>
    <actor name="TI-Flow_FD" description="TI-Flow-Fachdienst">
        <testProcedure id="Produkttest">funkt. Eignung: Test Produkt/FA</testProcedure>
    </actor>
    Der FHIR Data Service MUSS sicherstellen, dass, wenn im <i>Bundle.entry.fullUrl</i> eine UUID-basierte URI (<i>urn:uuid</i>) verwendet wird, alle Referenzen innerhalb desselben Bundles ebenfalls in der Form <i>urn:uuid:[UUID]</i> angegeben werden. Eine Mischung aus absoluten URLs, UUID-basierten URIs und relativen Referenzen innerhalb eines Bundles darf nicht verwendet werden.
</requirement>

<requirement conformance="SHALL" key="IG-TI95143N18" title="Formatierung von Referenzen im fullUrl-Feld" version="2">
    <meta lockversion="false"/>
    <actor name="EPA-Audit-Service" description="EPA-Audit-Service">
        <testProcedure id="Produkttest">funkt. Eignung: Test Produkt/FA</testProcedure>
    </actor>
    <actor name="EPA-Query-Responder" description="EPA-Query-Responder">
        <testProcedure id="Produkttest">funkt. Eignung: Test Produkt/FA</testProcedure>
    </actor>
    <actor name="EPA-Medication-Service" description="EPA-Medication-Service">
        <testProcedure id="Produkttest">funkt. Eignung: Test Produkt/FA</testProcedure>
    </actor>
    <actor name="EPA-MHD-Service" description="EPA-MHD-Service">
        <testProcedure id="Produkttest">funkt. Eignung: Test Produkt/FA</testProcedure>
    </actor>
    <actor name="EPA-Patient-Service" description="EPA-Patient-Service">
        <testProcedure id="Produkttest">funkt. Eignung: Test Produkt/FA</testProcedure>
    </actor>
    <actor name="TI-Flow_FD" description="TI-Flow-Fachdienst">
        <testProcedure id="Produkttest">funkt. Eignung: Test Produkt/FA</testProcedure>
    </actor>
    Der FHIR Data Service MUSS sicherstellen, dass relative Referenzen - wie <i>literal</i>-Referenzen in der Form [Ressourcentyp]/[ResourceId] - nicht im Feld <i>Bundle.entry.fullUrl</i> verwendet werden. Alle Verweise auf Ressourcen innerhalb des FHIR Data Service MÜSSEN entweder als absolute URLs oder als UUID-basierte URIs (urn:uuid) angegeben werden.
</requirement>


**Beispiel**

Eine UUID-basierte URI muss das Format `urn:uuid:[UUID]` haben, zum Beispiel:

```
urn:uuid:ea01ccbc-aa5d-4c34-8292-d95678d52c98
```

#### Beispiele für Standardsuchparameter

_\_id_: Bezieht sich auf die logische ID der Ressource

```
GET [base]/epa/audit/api/v1/fhir/AuditEvent?_id=ea01ccbc-aa5d-4c34-8292-d95678d52c98
```

_\_lastUpdated_: Kann verwendet werden, um Ressourcen basierend auf dem letzten Änderungszeitpunkt auszuwählen

```
GET [base]/epa/audit/api/v1/fhir/AuditEvent?_lastUpdated=2025-01-15
```


#### Einbeziehung verknüpfter Ressourcen in das Ergebnis

##### _include

In der FHIR-Spezifikation wird der Suchparameter <i>_include</i> verwendet, um zu fordern, dass der Server nicht nur die angeforderten Ressourcen, sondern auch andere Ressourcen, die über eine angegebene Referenz mit ihnen verbunden sind, zurückgibt. Dieser Parameter ist besonders nützlich, um verknüpfte Ressourcen in einer einzigen Abfrage abzurufen, wodurch die Notwendigkeit nachfolgender Anfragen verringert wird. Wird beispielsweise eine Abfrage an <i>MedicationRequest</i>-Instanzen mit einem <i>_include</i>-Parameter wie <i>MedicationRequest:medication</i> durchgeführt, gibt der FHIR Data Service die angeforderten <i>MedicationRequest</i>-Instanzen zusammen mit verknüpften <i>Medication</i>-Instanzen zurück. Das bedeutet, dass eine Liste von <i>Medication</i>-Instanzen zusätzlich enthalten ist.

**Beispiel**

```
GET [base]/epa/medication/api/v1/fhir/MedicationRequest?_include=MedicationRequest:medication
```

In dieser Abfrage bedeutet:

1. _MedicationRequest_ der FHIR-Ressourcentyp, der abgefragt wird

2. <i>_include=MedicationRequest:medication</i> die Anweisung an den FHIR Data Service, die <i>Medication</i>-Instanzen einzubeziehen, die in den <i>MedicationRequest</i>-Instanzen referenziert werden

Diese Abfrage gibt ein <i>Search Set Bundle</i> zurück, welches alle im FHIR Data Service verfügbaren <i>MedicationRequest</i>-Instanzen sowie die zugehörigen <i>Medication</i>-Instanzen enthält. Hinweis: Dies kann potenziell eine große Ergebnismenge bedeuten und ist davon abhängig, wie viele <i>MedicationRequest</i>-Datensätze gespeichert sind.

<requirement conformance="SHALL" key="IG-TI38183K0G" title="Unterstützung der _include-Suche im FHIR Data Service gemäß FHIR" version="2">
    <meta lockversion="false"/>
    <actor name="EPA-Medication-Service" description="EPA-Medication-Service">
        <testProcedure id="Produkttest">funkt. Eignung: Test Produkt/FA</testProcedure>
    </actor>
    <actor name="EPA-Query-Responder" description="EPA-Query-Responder">
        <testProcedure id="Produkttest">funkt. Eignung: Test Produkt/FA</testProcedure>
    </actor>
    Der FHIR Data Service MUSS die <i>_include</i>-Suche gemäß der [FHIR Search Include] unterstützen, sodass referenzierte Ressourcen innerhalb der Suchergebnisse automatisch mit einbezogen werden können.
</requirement>


##### _revinclude

In der FHIR-Spezifikation ist <i>_revinclude</i> ein Suchparameter, der es ermöglicht, Ressourceninstanzen in die Ergebnismenge einzubeziehen, die jeweils auf die primäre Ressourceninstanz verweisen.

<requirement conformance="SHALL" key="IG-TI44886ZXA" title="Unterstützung der _revinclude-Suche im FHIR Data Service gemäß FHIR" version="2">
    <meta lockversion="false"/>
    <actor name="EPA-Medication-Service" description="EPA-Medication-Service">
        <testProcedure id="Produkttest">funkt. Eignung: Test Produkt/FA</testProcedure>
    </actor>
    <actor name="EPA-Query-Responder" description="EPA-Query-Responder">
        <testProcedure id="Produkttest">funkt. Eignung: Test Produkt/FA</testProcedure>
    </actor>
    Der FHIR Data Service MUSS die <i>_revinclude</i>-Suche gemäß der [FHIR Search Revinclude] unterstützen, sodass Ressourcen, die auf die gesuchten Ressourcen verweisen, innerhalb der Suchergebnisse automatisch mit einbezogen werden können.
</requirement>


**Beispiel**

```
GET [base]/epa/medication/api/v1/fhir/MedicationRequest?_revinclude=MedicationDispense:prescription
```

In dieser Abfrage bedeutet:

1. <i>MedicationRequest</i> der FHIR-Ressourcentyp, der abgefragt wird

2. <i>_revinclude=MedicationDispense:prescription</i> die Anweisung an den FHIR Data Service, die <i>MedicationDispense</i>-Instanzen einzuschließen, die eine <i>authorizingPrescription</i>-Referenz haben, welche wiederum auf die <i>MedicationRequest</i>-Instanzen verweist

Diese Abfrage gibt ein <i>Search Set Bundle</i> zurück, welches die <i>MedicationRequest</i>-Instanzen zusammen mit den zugehörigen <i>MedicationDispense</i>-Instanzen enthält.

<requirement conformance="SHALL" key="IG-TI08134XQ4" title="Verarbeitung von referenzierten Ressourcen in Include-Suchen" version="0">
    <meta lockversion="false"/>
    <actor name="EPA-Medication-Service" description="EPA-Medication-Service">
        <testProcedure id="Produkttest">funkt. Eignung: Test Produkt/FA</testProcedure>
    </actor>
    <actor name="EPA-Query-Responder" description="EPA-Query-Responder">
        <testProcedure id="Produkttest">funkt. Eignung: Test Produkt/FA</testProcedure>
    </actor>
    Der FHIR Data Service MUSS für jede zurückgegebene Ressource die zugehörigen Ressourcen gemäß den Verknüpfungskriterien ermitteln und mit <i>entry.search.mode = "include"</i> in die Antwort aufnehmen. Falls eine referenzierte Ressource nicht existiert, nicht gefunden wird oder nicht abrufbar ist, darf kein Fehler zurückgegeben werden.
</requirement>

<requirement conformance="SHALL" key="IG-TI92941JBA" title="Einbeziehung verknüpfter Ressourcen auf derselben Ergebnisseite" version="0">
    <meta lockversion="false"/>
    <actor name="EPA-Medication-Service" description="EPA-Medication-Service">
        <testProcedure id="Produkttest">funkt. Eignung: Test Produkt/FA</testProcedure>
    </actor>
    <actor name="EPA-Query-Responder" description="EPA-Query-Responder">
        <testProcedure id="Produkttest">funkt. Eignung: Test Produkt/FA</testProcedure>
    </actor>
    Der FHIR Data Service MUSS sicherstellen, dass Ressourcen, die durch <i>_include</i> oder <i>_revinclude</i> in das Suchergebnis aufgenommen werden, stets auf derselben Ergebnisseite wie die zugehörigen Suchtreffer (<i>entry.search.mode = "match"</i>) enthalten sind.
</requirement>


#### Unterstützung des :iterate-Modifikators

Der <i>:iterate</i>-Modifikator ermöglicht es, bei der Verwendung von <i>_include</i> und <i>_revinclude</i> die Einschlusslogik rekursiv anzuwenden. Dadurch werden nicht nur direkt referenzierte Ressourcen in das Suchergebnis aufgenommen, sondern auch alle Ressourcen, die durch die eingeschlossenen Ressourcen weiter referenziert werden. Dies ist besonders nützlich für mehrstufige Abhängigkeiten und zirkuläre Beziehungen.

<requirement conformance="SHALL" key="IG-TI97020UTC" title="Unterstützung des :iterate-Modifikators" version="0">
    <meta lockversion="false"/>
    <actor name="EPA-Medication-Service" description="EPA-Medication-Service">
        <testProcedure id="Produkttest">funkt. Eignung: Test Produkt/FA</testProcedure>
    </actor>
    <actor name="EPA-Query-Responder" description="EPA-Query-Responder">
        <testProcedure id="Produkttest">funkt. Eignung: Test Produkt/FA</testProcedure>
    </actor>
    Der FHIR Data Service MUSS den <i>:iterate</i>-Modifikator für <i>_include</i> und <i>_revinclude</i> unterstützen, um rekursive Einschlussabfragen gemäß der FHIR-Spezifikation zu ermöglichen.
</requirement>

<requirement conformance="SHALL" key="IG-TI00242W49" title="Unterstützung von _include:iterate" version="0">
    <meta lockversion="false"/>
    <actor name="EPA-Medication-Service" description="EPA-Medication-Service">
        <testProcedure id="Produkttest">funkt. Eignung: Test Produkt/FA</testProcedure>
    </actor>
    <actor name="EPA-Query-Responder" description="EPA-Query-Responder">
        <testProcedure id="Produkttest">funkt. Eignung: Test Produkt/FA</testProcedure>
    </actor>
    Der FHIR Data Service MUSS alle weiter referenzierten Ressourcen gemäß der angegebenen Referenzpfade iterativ in die Antwort aufnehmen, wenn <i>_include:iterate</i> verwendet wird.
</requirement>

<requirement conformance="SHALL" key="IG-TI17755AMW" title="Unterstützung von _revinclude:iterate" version="0">
    <meta lockversion="false"/>
    <actor name="EPA-Medication-Service" description="EPA-Medication-Service">
        <testProcedure id="Produkttest">funkt. Eignung: Test Produkt/FA</testProcedure>
    </actor>
    <actor name="EPA-Query-Responder" description="EPA-Query-Responder">
        <testProcedure id="Produkttest">funkt. Eignung: Test Produkt/FA</testProcedure>
    </actor>
    Der FHIR Data Service MUSS alle iterativ verknüpften rückreferenzierenden Ressourcen zurückgeben, wenn <i>_revinclude:iterate</i> verwendet wird.
</requirement>

##### Beispiel: Einbeziehung von _MedicationDispense_ und der zugehörigen abgebenden Leistungserbringerinstitution (LEI) in die Medikamentensuche

Die folgende FHIR-Suchanfrage kombiniert <i>_revinclude</i> und <i>_include:iterate</i>, um sowohl rückverknüpfte als auch iterativ eingeschlossene Ressourcen in die Antwort aufzunehmen:

```
GET [base]/Medication?_revinclude=MedicationDispense:medication&_include:iterate=MedicationDispense:performer
```

In dieser Abfrage bedeutet:
1. _revinclude=MedicationDispense:medication
  - Sucht alle _Medication_-Instanzen und schließt zusätzlich alle _MedicationDispense_-Instanzen ein, die diese Medikamente referenzieren.
2. _include:iterate=MedicationDispense:performer
  - Nachdem die _MedicationDispense_-Instanzen über <i>\_revinclude</i> einbezogen wurden, bewirkt der _:iterate_-Modifikator, dass die in _MedicationDispense.performer_ referenzierten Organisationen ebenfalls in die Antwort aufgenommen werden.

##### Beispiel: Abruf aller Verschreibungen mit zugehörigem verschreibenden Leistungserbringer (LE) und verschreibender Leistungserbringerinstitution (LEI)

Die folgende FHIR-Suchanfrage kombiniert <i>\_include</i> und <i>\_include:iterate</i>, um eine vollständige Abfrage aller _MedicationRequest_-Instanzen mit den relevanten Informationen zum verschreibenden LE und zur verschreibenden LEI durchzuführen. Diese Abfrage ermöglicht es, alle Verschreibungen (_MedicationRequest_) mit dem zugehörigen verschreibenden LE (_Practitioner_) und der verschreibenden LEI (_Organization_) abzurufen.

```
GET [base]/MedicationRequest?_include=MedicationRequest:medication
    &_include=MedicationRequest:requester
    &_include:iterate=PractitionerRole:organization
    &_include:iterate=PractitionerRole:practitioner
```

In dieser Abfrage bedeutet:
1. _include=MedicationRequest:medication
  - Bezieht die in _MedicationRequest.medication_ referenzierte _Medication_-Instanz in die Antwort ein.
2. _include=MedicationRequest:requester
  - Bezieht die in _MedicationRequest.requester_ referenzierte _PractitionerRole_-Instanz mit ein.
3. _include:iterate=PractitionerRole:organization
  - Falls die _PractitionerRole_-Instanz eine Referenz zu einer _Organization_ enthält, wird diese in die Antwort aufgenommen.
  - So kann die verschreibende LEI (z. B. eine Praxis oder Klinik) ermittelt werden.
4. _include:iterate=PractitionerRole:practitioner
  - Falls die _PractitionerRole_-Instanz eine Referenz zu einer _Practitioner_-Instanz enthält, wird diese in die Antwort aufgenommen.
  - So kann der verschreibende LE ermittelt werden.

### Vergleiche und Präzision für Zahlen, Daten und Mengen

Bei einer Suche, die numerische oder Datumsparameter umfasst, hängen die verwendeten Werte von der Präzision des bereitgestellten Parameters ab. Zum Beispiel erstreckt sich für das Datum 2025-02-11 der Bereich von 2025-02-11, um 00:00:00 Uhr (inklusive) bis 2025-02-12, um 00:00:00 Uhr (exklusive).

#### Präfix

In FHIR werden Gleitkommazahlen durch Datentypen wie [FHIR decimal] und [FHIR Quantity] dargestellt, die die Präzision des gespeicherten Werts erfassen. Dies schließt jedoch einige Felder aus, die einfache Ganzzahlen verwenden. Suchoperationen in diesen Feldern führen zu exakten numerischen Übereinstimmungen. Bei numerischen Vergleichen ([FHIR Search number], [FHIR Search quantity]) mit einem einzelnen Wert gelten die nachfolgenden Präfixe. Wenn kein Präfix angegeben wird, wird standardmäßig _eq_ verwendet. Weitere Details finden sich hier: [FHIR Search Prefixes]

<figure>
  <table style="width: 100%">
    <thead>
      <tr>
        <th>Präfix</th>
        <th>Beschreibung</th>
      </tr>
    </thead>
    <tbody>
      <tr>
        <td><code>eq</code></td>
        <td>Der Wert des Parameters in der Ressource ist gleich dem bereitgestellten Wert.</td>
      </tr>
      <tr>
        <td><code>ne</code></td>
        <td>Der Wert des Parameters in der Ressource ist nicht gleich dem bereitgestellten Wert.</td>
      </tr>
      <tr>
        <td><code>gt</code></td>
        <td>Der Wert des Parameters in der Ressource ist größer als der bereitgestellte Wert.</td>
      </tr>
      <tr>
        <td><code>lt</code></td>
        <td>Der Wert des Parameters in der Ressource ist kleiner als der bereitgestellte Wert.</td>
      </tr>
      <tr>
        <td><code>ge</code></td>
        <td>Der Wert des Parameters in der Ressource ist größer oder gleich dem bereitgestellten Wert.</td>
      </tr>
      <tr>
        <td><code>le</code></td>
        <td>Der Wert des Parameters in der Ressource ist kleiner oder gleich dem bereitgestellten Wert.</td>
      </tr>
    </tbody>
  </table>
  <figcaption><strong>Tabelle:</strong> Präfixe für numerische Vergleiche</figcaption>
</figure>

<br/>

Datumsangaben haben einen Bereich, der auf ihrer Präzision (Jahr, Monat, Tag) basiert. Für Typen wie [FHIR Range] oder [FHIR Period] sind eindeutige obere und untere Grenzen definiert. Es gibt spezifische Präfixe für derartige Vergleiche. Wird kein Präfix angegeben, ist _eq_ die Standardwahl.

<figure>
  <table style="width: 100%">
    <thead>
      <tr>
        <th>Präfix</th>
        <th>Beschreibung</th>
      </tr>
    </thead>
    <tbody>
      <tr>
        <td><code>eq</code></td>
        <td>Der Bereich des Suchwerts enthält den Bereich des Zielwerts vollständig.</td>
      </tr>
      <tr>
        <td><code>ne</code></td>
        <td>Der Bereich des Suchwerts enthält den Bereich des Zielwerts nicht vollständig.</td>
      </tr>
      <tr>
        <td><code>gt</code></td>
        <td>Der Bereich oberhalb des Suchwerts überlappt mit dem Bereich des Zielwerts.</td>
      </tr>
      <tr>
        <td><code>lt</code></td>
        <td>Der Bereich unterhalb des Suchwerts überlappt mit dem Bereich des Zielwerts.</td>
      </tr>
      <tr>
        <td><code>ge</code></td>
        <td>Der Bereich oberhalb des Suchwerts überlappt mit oder schließt den Bereich des Zielwerts vollständig ein.</td>
      </tr>
      <tr>
        <td><code>le</code></td>
        <td>Der Bereich unterhalb des Suchwerts überlappt mit oder schließt den Bereich des Zielwerts vollständig ein.</td>
      </tr>
      <tr>
        <td><code>sa</code></td>
        <td>Der Bereich des Zielwerts liegt vollständig nach dem Bereich des Suchwerts.</td>
      </tr>
      <tr>
        <td><code>eb</code></td>
        <td>Der Bereich des Zielwerts liegt vollständig vor dem Bereich des Suchwerts.</td>
      </tr>
    </tbody>
  </table>
  <figcaption><strong>Tabelle:</strong> Präfixe für datumsbasierte Vergleiche</figcaption>
</figure>

<br/>

<requirement conformance="SHALL" key="IG-TI31988JEY" title="Unterstützung der Präzision bei numerischen und datumsbasierten Suchparametern" version="0">
    <meta lockversion="false"/>
    <actor name="EPA-Audit-Service" description="EPA-Audit-Service">
        <testProcedure id="Produkttest">funkt. Eignung: Test Produkt/FA</testProcedure>
    </actor>
    <actor name="EPA-Query-Responder" description="EPA-Query-Responder">
        <testProcedure id="Produkttest">funkt. Eignung: Test Produkt/FA</testProcedure>
    </actor>
    <actor name="EPA-Medication-Service" description="EPA-Medication-Service">
        <testProcedure id="Produkttest">funkt. Eignung: Test Produkt/FA</testProcedure>
    </actor>
    <actor name="EPA-MHD-Service" description="EPA-MHD-Service">
        <testProcedure id="Produkttest">funkt. Eignung: Test Produkt/FA</testProcedure>
    </actor>
    <actor name="TI-Flow_FD" description="TI-Flow-Fachdienst">
        <testProcedure id="Produkttest">funkt. Eignung: Test Produkt/FA</testProcedure>
    </actor>
    Der FHIR Data Service MUSS numerische und datumsbasierte Suchparameter so verarbeiten, dass die Suchwerte entsprechend ihrer Präzision interpretiert werden. Beispielsweise muss eine Suche nach 2025-02-11 den Bereich von 2025-02-11T00:00:00 (inklusive) bis 2025-02-12T00:00:00 (exklusive) abdecken.
</requirement>

<requirement conformance="SHALL" key="IG-TI28968WCS" title="Unterstützung von Präfixen für numerische und Datumsvergleiche" version="0">
    <meta lockversion="false"/>
    <actor name="EPA-Audit-Service" description="EPA-Audit-Service">
        <testProcedure id="Produkttest">funkt. Eignung: Test Produkt/FA</testProcedure>
    </actor>
    <actor name="EPA-Query-Responder" description="EPA-Query-Responder">
        <testProcedure id="Produkttest">funkt. Eignung: Test Produkt/FA</testProcedure>
    </actor>
    <actor name="EPA-Medication-Service" description="EPA-Medication-Service">
        <testProcedure id="Produkttest">funkt. Eignung: Test Produkt/FA</testProcedure>
    </actor>
    <actor name="EPA-MHD-Service" description="EPA-MHD-Service">
        <testProcedure id="Produkttest">funkt. Eignung: Test Produkt/FA</testProcedure>
    </actor>
    <actor name="TI-Flow_FD" description="TI-Flow-Fachdienst">
        <testProcedure id="Produkttest">funkt. Eignung: Test Produkt/FA</testProcedure>
    </actor>
  Der FHIR Data Service MUSS die in der [FHIR Search Prefixes] definierten Vergleichspräfixe für numerische (<i>number</i>, <i>quantity</i>) und Datumsparameter (<i>date</i>, <i>Range</i>, <i>Period</i>) unterstützen.
</requirement>

<requirement conformance="SHALL" key="IG-TI40876FQM" title="Standardpräfix für Vergleiche" version="0">
    <meta lockversion="false"/>
    <actor name="EPA-Audit-Service" description="EPA-Audit-Service">
        <testProcedure id="Produkttest">funkt. Eignung: Test Produkt/FA</testProcedure>
    </actor>
    <actor name="EPA-Medication-Service" description="EPA-Medication-Service">
        <testProcedure id="Produkttest">funkt. Eignung: Test Produkt/FA</testProcedure>
    </actor>
    <actor name="EPA-Query-Responder" description="EPA-Query-Responder">
        <testProcedure id="Produkttest">funkt. Eignung: Test Produkt/FA</testProcedure>
    </actor>
    <actor name="EPA-MHD-Service" description="EPA-MHD-Service">
        <testProcedure id="Produkttest">funkt. Eignung: Test Produkt/FA</testProcedure>
    </actor>
    <actor name="TI-Flow_FD" description="TI-Flow-Fachdienst">
        <testProcedure id="Produkttest">funkt. Eignung: Test Produkt/FA</testProcedure>
    </actor>
  Der FHIR Data Service MUSS standardmäßig das Präfix <i>eq</i> verwenden, falls kein Vergleichspräfix angegeben wird.
</requirement>

<requirement conformance="SHALL" key="IG-TI36297YXJ" title="Vergleichspräfixe für numerische Werte" version="0">
    <meta lockversion="false"/>
    <actor name="EPA-Audit-Service" description="EPA-Audit-Service">
        <testProcedure id="Produkttest">funkt. Eignung: Test Produkt/FA</testProcedure>
    </actor>
    <actor name="EPA-Medication-Service" description="EPA-Medication-Service">
        <testProcedure id="Produkttest">funkt. Eignung: Test Produkt/FA</testProcedure>
    </actor>
    <actor name="EPA-Query-Responder" description="EPA-Query-Responder">
        <testProcedure id="Produkttest">funkt. Eignung: Test Produkt/FA</testProcedure>
    </actor>
    <actor name="EPA-MHD-Service" description="EPA-MHD-Service">
        <testProcedure id="Produkttest">funkt. Eignung: Test Produkt/FA</testProcedure>
    </actor>
    <actor name="TI-Flow_FD" description="TI-Flow-Fachdienst">
        <testProcedure id="Produkttest">funkt. Eignung: Test Produkt/FA</testProcedure>
    </actor>
  Der FHIR Data Service MUSS die folgenden Vergleichspräfixe für numerische Werte (number, quantity) unterstützen: <i>eq</i>, <i>ne</i>, <i>gt</i>, <i>lt</i>, <i>ge</i>, <i>le</i>
</requirement>

<requirement conformance="SHALL" key="IG-TI85276Y4V" title="Vergleichspräfixe für Datumswerte" version="0">
    <meta lockversion="false"/>
    <actor name="EPA-Audit-Service" description="EPA-Audit-Service">
        <testProcedure id="Produkttest">funkt. Eignung: Test Produkt/FA</testProcedure>
    </actor>
    <actor name="EPA-Medication-Service" description="EPA-Medication-Service">
        <testProcedure id="Produkttest">funkt. Eignung: Test Produkt/FA</testProcedure>
    </actor>
    <actor name="EPA-Query-Responder" description="EPA-Query-Responder">
        <testProcedure id="Produkttest">funkt. Eignung: Test Produkt/FA</testProcedure>
    </actor>
    <actor name="EPA-MHD-Service" description="EPA-MHD-Service">
        <testProcedure id="Produkttest">funkt. Eignung: Test Produkt/FA</testProcedure>
    </actor>
    <actor name="TI-Flow_FD" description="TI-Flow-Fachdienst">
        <testProcedure id="Produkttest">funkt. Eignung: Test Produkt/FA</testProcedure>
    </actor>
  Der FHIR Data Service MUSS die folgenden Vergleichspräfixe für Datumswerte (date, Range, Period) unterstützen: <i>eq</i>, <i>ne</i>, <i>gt</i>, <i>lt</i>, <i>ge</i>, <i>le</i>, <i>sa</i>, <i>eb</i>
</requirement>

<requirement conformance="SHALL" key="IG-TI14253RWM" title="Exakte Übereinstimmungen bei Ganzzahlen" version="0">
    <meta lockversion="false"/>
    <actor name="EPA-Audit-Service" description="EPA-Audit-Service">
        <testProcedure id="Produkttest">funkt. Eignung: Test Produkt/FA</testProcedure>
    </actor>
    <actor name="EPA-Medication-Service" description="EPA-Medication-Service">
        <testProcedure id="Produkttest">funkt. Eignung: Test Produkt/FA</testProcedure>
    </actor>
    <actor name="EPA-Query-Responder" description="EPA-Query-Responder">
        <testProcedure id="Produkttest">funkt. Eignung: Test Produkt/FA</testProcedure>
    </actor>
    <actor name="EPA-MHD-Service" description="EPA-MHD-Service">
        <testProcedure id="Produkttest">funkt. Eignung: Test Produkt/FA</testProcedure>
    </actor>
    <actor name="TI-Flow_FD" description="TI-Flow-Fachdienst">
        <testProcedure id="Produkttest">funkt. Eignung: Test Produkt/FA</testProcedure>
    </actor>
  Der FHIR Data Service MUSS sicherstellen, dass Suchoperationen für Felder mit Ganzzahlen (<i>integer</i>) nur exakte numerische Übereinstimmungen liefern und keine Präzisionsanpassungen wie bei Gleitkommazahlen (<i>decimal</i>, <i>quantity</i>) vornehmen.
</requirement>

<requirement conformance="SHALL" key="IG-TI61163GRT" title="Bereichsprüfung für Range- und Period-Typen" version="0">
    <meta lockversion="false"/>
    <actor name="EPA-Audit-Service" description="EPA-Audit-Service">
        <testProcedure id="Produkttest">funkt. Eignung: Test Produkt/FA</testProcedure>
    </actor>
    <actor name="EPA-Medication-Service" description="EPA-Medication-Service">
        <testProcedure id="Produkttest">funkt. Eignung: Test Produkt/FA</testProcedure>
    </actor>
    <actor name="EPA-Query-Responder" description="EPA-Query-Responder">
        <testProcedure id="Produkttest">funkt. Eignung: Test Produkt/FA</testProcedure>
    </actor>
    <actor name="EPA-MHD-Service" description="EPA-MHD-Service">
        <testProcedure id="Produkttest">funkt. Eignung: Test Produkt/FA</testProcedure>
    </actor>
    <actor name="TI-Flow_FD" description="TI-Flow-Fachdienst">
        <testProcedure id="Produkttest">funkt. Eignung: Test Produkt/FA</testProcedure>
    </actor>
  Der FHIR Data Service MUSS für Suchanfragen, die Range- oder Period-Werte betreffen, sicherstellen, dass obere und untere Grenzen des Bereichs korrekt berücksichtigt werden und mit den definierten Vergleichspräfixen korrekt verarbeitet werden.
</requirement>

**Beispiele**

Alle <i>AuditEvent</i>s, die vor dem 15. Januar 2025 aktualisiert oder erstellt wurden:

```
GET [base]/epa/audit/api/v1/fhir/AuditEvent?_lastUpdated=lt2025-01-15T00:00:00Z
```

<br/>

Alle <i>AuditEvent</i>s nach dem 15. Januar 2025:

```
GET [base]/epa/audit/api/v1/fhir/AuditEvent?date=gt2025-01-15
```

<br/>

Alle <i>AuditEvent</i>s seit dem 15. Januar 2025 und von der Allgemeinarztpraxis "Praxis Dr. John Doe":

```
GET [base]/epa/audit/api/v1/fhir/AuditEvent?date=ge2025-01-15&altid=1-883110000092404
```

<br/>

Alle <i>AuditEvent</i>s ab dem 15. Januar 2025, die eine Erstellung protokollieren:

```
GET [base]/epa/audit/api/v1/fhir/AuditEvent?date=ge2025-01-15&action=C
```

<br/>

Alle <i>AuditEvent</i>s für das IHE XDS-Dokument mit dem Titel <i>Arztbrief4711</i>:

```
GET [base]/epa/audit/api/v1/fhir/AuditEvent?entity-name=Arztbrief4711
```

<br/>

### Verkettete Parameter (Chained Parameters)

Das Client-System kann in dem FHIR Data Service einen Referenzparameter mithilfe sogenannter "Chained Parameters" verwenden. Dabei wird ein Referenzparameter durch einen Punkt (``.``) mit dem Namen eines Suchparameters der Zielressource verknüpft. Diese Verkettung kann mehrstufig durchgeführt werden, indem ein logischer Pfad über mehrere verknüpfte Ressourcen definiert wird.

Die Syntax für eine verkettete Parametersuche sieht folgendermaßen aus:

```
[Referenzparameter]:[Ressourcentyp].[innerer Suchparameter]=[innerer Wert]
```

Wenn der Referenzparameter nur auf einen einzelnen Ressourcentyp verweist, kann <i>:[Ressourcentyp]</i> weggelassen werden. Die Syntax lautet dann:

```
[Referenzparameter].[innerer Suchparameter]=[innerer Wert]
```

<br/>

<requirement conformance="SHALL" key="IG-TI06315TQ1" title="Unterstützung verketteter Suchparameter" version="0">
    <meta lockversion="false"/>
    <actor name="EPA-Medication-Service" description="EPA-Medication-Service">
        <testProcedure id="Produkttest">funkt. Eignung: Test Produkt/FA</testProcedure>
    </actor>
    <actor name="EPA-Query-Responder" description="EPA-Query-Responder">
        <testProcedure id="Produkttest">funkt. Eignung: Test Produkt/FA</testProcedure>
    </actor>
    <actor name="TI-Flow_FD" description="TI-Flow-Fachdienst">
        <testProcedure id="Produkttest">funkt. Eignung: Test Produkt/FA</testProcedure>
    </actor>
    Der FHIR Data Service MUSS die Suche von verketteten Parametern gemäß der Spezifikation unter [FHIR Chained parameters] implementieren und unterstützen.
</requirement>

**Beispiel**

In diesem Beispiel gibt der FHIR Data Service nur <i>MedicationRequest</i>-Instanzen zurück, die sich auf das Medikament Ibuprofen beziehen:

```
GET [base]/MedicationRequest?medication.code=http://fhir.de/CodeSystem/bfarm/atc|M01AE01
```

### Reverse Chaining (_has)

Das Client-System kann in dem FHIR Data Service den <i>_has</i>-Parameter verwenden, um eine umgekehrte verkettete Parametersuche durchzuführen. Bei einer umgekehrten verketteten Parametersuche werden Ressourceninstanzen basierend auf den Kriterien von anderen Ressourceninstanzen abgeglichen, die auf sie verweisen. Dies ist das Gegenteil der verketteten Parametersuche, bei der Instanzen basierend auf den Eigenschaften von Ressourcen ausgewählt werden, auf die sie verweisen.

Die Syntax für eine umgekehrte verkettete Parametersuche sieht folgendermaßen aus:

```
_has:[Ressourcentyp]:[Referenzparameter]:[Suchparameter]=[Wert]
```

<br/>

<requirement conformance="SHALL" key="IG-TI87465NYV" title="Unterstützung der umgekehrten verketteten Parametersuche" version="0">
    <meta lockversion="false"/>
    <actor name="EPA-Medication-Service" description="EPA-Medication-Service">
        <testProcedure id="Produkttest">funkt. Eignung: Test Produkt/FA</testProcedure>
    </actor>
    <actor name="EPA-Query-Responder" description="EPA-Query-Responder">
        <testProcedure id="Produkttest">funkt. Eignung: Test Produkt/FA</testProcedure>
    </actor>
    <actor name="TI-Flow_FD" description="TI-Flow-Fachdienst">
        <testProcedure id="Produkttest">funkt. Eignung: Test Produkt/FA</testProcedure>
    </actor>
    Der FHIR Data Service MUSS die umgekehrte verkettete Parametersuche gemäß der Spezifikation unter [FHIR Reverse Chaining] implementieren und unterstützen.
</requirement>

**Beispiele**

In diesem Beispiel wird nach <i>Medication</i>-Ressourceninstanzen gesucht, die von <i>MedicationStatement</i>-Instanzen referenziert werden, deren Status auf "active" steht.

```
GET [base]/Medication?_has:MedicationStatement:medication:status=active
```

In diesem Beispiel wird nach <i>Medication</i>-Ressourceninstanzen gesucht, die von <i>MedicationStatement</i>-Instanzen referenziert werden, deren <i>effective</i>-Datum am oder nach dem 22. Juli 2025 liegt.

```
GET [base]/Medication?_has:MedicationStatement:medication:effective=ge2025-07-22
```

In diesem Beispiel wird nach <i>Medication</i>-Ressourceninstanzen gesucht, die von <i>MedicationStatement</i>-Instanzen referenziert werden, deren Status auf "stopped" steht. Mit dem <i>_revinclude</i>-Parameter werden zusätzlich alle zugehörigen <i>MedicationStatement</i>-Instanzen, die auf die jeweilige <i>Medication</i>-Ressource verweisen, in den Ergebnissen zurückgegeben.

```
GET [base]/Medication?_has:MedicationStatement:medication:status=stopped&_revinclude=MedicationStatement:medication
```

### Unterstützung des :not-Modifikators

Der <i>:not</i>-Modifikator ermöglicht es, bei Suchparametern vom Typ <i>token</i> Ressourcen anhand eines angegebenen Wertes aus der Ergebnismenge auszuschließen. Eine Ressource entspricht der Suchbedingung, wenn sie keinen dem angegebenen Suchwert entsprechenden Wert besitzt. Dies umfasst gemäß FHIR R4 auch Ressourcen, für die kein Wert für den betreffenden Suchparameter vorhanden ist.

Die Syntax für eine Suche mit dem <i>:not</i>-Modifikator sieht folgendermaßen aus:

```
[Suchparameter]:not=[Wert]
```

<br/>

<requirement conformance="SHALL" key="IG-TI08247KW8" title="Unterstützung des :not-Modifikators" version="0">
    <meta lockversion="false"/>
    <actor name="EPA-Medication-Service" description="EPA-Medication-Service">
        <testProcedure id="Produkttest">funkt. Eignung: Test Produkt/FA</testProcedure>
    </actor>
    <actor name="EPA-Query-Responder" description="EPA-Query-Responder">
        <testProcedure id="Produkttest">funkt. Eignung: Test Produkt/FA</testProcedure>
    </actor>
    <actor name="EPA-MHD-Service" description="EPA-MHD-Service">
        <testProcedure id="Produkttest">funkt. Eignung: Test Produkt/FA</testProcedure>
    </actor>
    Der FHIR Data Service MUSS den <i>:not</i>-Modifikator für Suchparameter vom Typ <i>token</i> gemäß [FHIR Search - Token] unterstützen, um Ressourceninstanzen anhand eines angegebenen Suchwertes aus der Ergebnismenge auszuschließen.
</requirement>

**Beispiele**

In diesem Beispiel wird nach <i>MedicationRequest</i>-Ressourceninstanzen gesucht, deren <i>status</i> <u>nicht</u> <i>completed</i> entspricht.

```
GET [base]/MedicationRequest?status:not=completed
```

In diesem Beispiel wird nach <i>DocumentReference</i>-Ressourceninstanzen gesucht, die der Kategorie <i>LAB</i> entsprechen, den Status <i>current</i> besitzen und deren <i>type</i> <u>nicht</u> dem Code <i>11502-2</i> entspricht.

```
GET [base]/DocumentReference?patient=Patient/123&category=urn:oid:1.3.6.1.4.1.19376.3.276.1.5.8|LAB&type:not=11502-2&status=current
```

### Sortierung

<requirement conformance="MAY" key="IG-TI27170FRR" title="Sortierung der Suchergebnisse durch _sort" version="3">
    <meta lockversion="false"/>
    <actor name="EPA-PS" description="ePA-Schnittstelle eines PS">
        <testProcedure id="Konformitätsbestätigung">funkt. Eignung: Konformitätsbestätigung</testProcedure>
    </actor>
    <actor name="EPA-FdV" description="ePA - Frontend des Versicherten">
        <testProcedure id="Produkttest">funkt. Eignung: Test Produkt/FA</testProcedure>
    </actor>
    <actor name="EPA-CS-Ombudsstelle" description="Clientsystem-Schnittstelle ePA: Ombudsstelle">
        <testProcedure id="Konformitätsbestätigung">funkt. Eignung: Konformitätsbestätigung</testProcedure>
    </actor>
    Das Client-System KANN die Reihenfolge der zurückgegebenen Ergebnisse durch den Parameter <i>_sort</i> angeben, der eine durch Kommas getrennte Liste von Sortierregeln in Prioritätsreihenfolge enthalten kann.
</requirement>

<requirement conformance="SHALL" key="IG-TI81327UVF" title="Umsetzung der Sortierfunktion gemäß FHIR" version="0">
    <meta lockversion="false"/>
    <actor name="EPA-Audit-Service" description="EPA-Audit-Service">
        <testProcedure id="Produkttest">funkt. Eignung: Test Produkt/FA</testProcedure>
    </actor>
    <actor name="EPA-Medication-Service" description="EPA-Medication-Service">
        <testProcedure id="Produkttest">funkt. Eignung: Test Produkt/FA</testProcedure>
    </actor>
    <actor name="EPA-Query-Responder" description="EPA-Query-Responder">
        <testProcedure id="Produkttest">funkt. Eignung: Test Produkt/FA</testProcedure>
    </actor>
    <actor name="EPA-MHD-Service" description="EPA-MHD-Service">
        <testProcedure id="Produkttest">funkt. Eignung: Test Produkt/FA</testProcedure>
    </actor>
    <actor name="TI-Flow_FD" description="TI-Flow-Fachdienst">
        <testProcedure id="Produkttest">funkt. Eignung: Test Produkt/FA</testProcedure>
    </actor>
    Der FHIR Data Service MUSS die Sortierfunktion nach [FHIR Sorting] implementieren.
</requirement>

**Beispiel**

```
GET [base]/epa/audit/api/v1/fhir/AuditEvent?_sort=action,-date
```

<requirement conformance="SHALL" key="IG-TI00141ZJ2" title="Sortierung des Datentyps Period" version="1">
    <meta lockversion="false"/>
    <actor name="EPA-Audit-Service" description="EPA-Audit-Service">
        <testProcedure id="Produkttest">funkt. Eignung: Test Produkt/FA</testProcedure>
    </actor>
    <actor name="EPA-Medication-Service" description="EPA-Medication-Service">
        <testProcedure id="Produkttest">funkt. Eignung: Test Produkt/FA</testProcedure>
    </actor>
    <actor name="EPA-Query-Responder" description="EPA-Query-Responder">
        <testProcedure id="Produkttest">funkt. Eignung: Test Produkt/FA</testProcedure>
    </actor>
    <actor name="EPA-MHD-Service" description="EPA-MHD-Service">
        <testProcedure id="Produkttest">funkt. Eignung: Test Produkt/FA</testProcedure>
    </actor>
    <actor name="TI-Flow_FD" description="TI-Flow-Fachdienst">
        <testProcedure id="Produkttest">funkt. Eignung: Test Produkt/FA</testProcedure>
    </actor>
    Der FHIR Data Service MUSS bei der Sortierung von Instanzen anhand des Datentyps <i>Period</i> nach dem Element <i>Period.start</i> sortieren. Sofern zwei Instanzen den gleichen <i>start</i>-Wert besitzen, muss, sofern vorhanden, weitergehend nach <i>Period.end</i> sortiert werden. Ein nicht angegebener <i>Period.start</i>-Wert oder <i>Period.end</i>-Wert ist hierbei als noch nicht gestartet, also negativ unendlich, bzw. offen, also unendlich anzusehen.
</requirement>
