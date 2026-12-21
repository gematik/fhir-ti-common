ValueSet: ContextCodeVS
Id: context-code
Title: "Context Codes ValueSet"
Description: "Codes that define the context of a resource instance in the ePA context"
* insert Meta-VS
// preserve the version
* ^version = "1.5.0"
* ^date = "2026-12-08"
* ^status = #active

* include codes from system ContextCodeCS

* insert ExpansionTimestamp

// expansion of explicitly defined codes
* insert ExpansionCanonical(ContextCodeCS, PRESCRIPTION, [[Prescription]])
* insert ExpansionDesignation(de-DE, [[Verschreibung]])

* insert ExpansionCanonical(ContextCodeCS, MANUAL, [[Manual Entry]])
* insert ExpansionDesignation(de-DE, [[Nachtrag]])

* insert ExpansionCanonical(ContextCodeCS, EMP, [[eMP]])
* insert ExpansionDesignation(de-DE, [[eMP]])