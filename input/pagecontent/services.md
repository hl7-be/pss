
These are the services identified for PSS:

The services build on the CPG, CDS Hooks and WHO SMART Guidelines standards: see [Foundations](foundations.html).




### PSS-0 Consent

The Consent service is provided by the PSS system to register a user's acceptance of the terms and conditions for PSS (or opt-out, if that is their preference).  
This service accept POSTs of Consent following the [Consent profile](#).  
This service requests and stores information as described in the [model](StructureDefinition-PSSConsentModel.html).

* The user ID is an anonymised number that uniquely identifies a professional. This way the system doesn't ask for consent in every session.
* The version is important for when the terms change, that the user may need to be asked to renew their consent.

The consent will have 2 provisions:
* use system data exchange, 
* include in statistics for PSS

This consists of a QuestionnaireResponse 

<!-- ask the WG if they prefer a questionnaire 

We need to catch consent:
- at first usage
- after each change of policy for each user or each new nihdi number

- consent should capture either snapshot OR the versioned terms and condition
  - maybe version to be explicit to allow search

- how does this work wehn consent is withdrawn? 401 

-->




### PSS-1 Get Diagnoses
This service asks for Diagnoses based on some provided data. The response is in the form of a Bundle with a RequestGroup containing a Task with the Conditions to be considered.


### PSS-2 Get Data to Collect
This service asks for Data to be collected. The response is in the form of a Bundle with a RequestGroup containing the task indicating the Questionnaire to be filled in; This Questionnaire can be presented to the user or mapped from FHIR resources. The mapping is out of scope of the current specification.


### PSS-3 Get Recommendations
This service asks for possible matching actions. The response is a Bundle with a RequestGroup containing the different options in form of Requests.

The same service also evaluates the screening guidelines that apply to the patient, such as PSA screening. See [Screening](screening.html).


### PSS-4 Give feedback 
This service informs the PSS of the options accepted, refused, or overridden.
It also allows informing that the user selected something different, not one of the returned options


### PSS-5 Consult prior result

This is a simple request for a prior PSS ID. There are no searches possible via the FHIR interface.


### PSS and the CPG $apply operation

The services PSS-1 to PSS-3 use the [`$apply` operation of the Clinical Practice Guidelines IG (CPG)](https://hl7.org/fhir/uv/cpg/STU2/OperationDefinition-cpg-plandefinition-apply.html): the EHR sends a `Parameters` resource with `subject` (a reference to the Patient, as a string) and `data` (the [PSSRequestBundle](StructureDefinition-PSSRequestBundle.html)). PSS differs from, or adds to, that operation in these points:

* **PSS stores its results.** The result of CPG `$apply` is transient: the server does not keep the resources it returns. PSS keeps each response, identified by its PSS ID (in `RequestGroup.identifier` and `RequestGroup.groupIdentifier`), so that the response can be consulted later ([PSS-5](#pss-5-consult-prior-result)) and can receive feedback ([PSS-4](#pss-4-give-feedback)). The PSS ID, feedback and consultation are PSS additions: CPG does not define them.
* **PSS returns one response Bundle.** CPG `$apply` returns a Bundle for each subject. A PSS request has one subject, so PSS returns one [PSSResponseBundle](StructureDefinition-PSSResponseBundle.html). The request Bundle may contain more than one Patient (for example a mother and her child); `subject` says which one the request is about.
* **The requests in the response are options.** As in CPG, PSS returns its proposals within a RequestGroup, with the intent `proposal`; each request within it has the intent `option`.










