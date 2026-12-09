# PSS Feedback Operation Definition - Prescription Search Support v1.1.0

## OperationDefinition: PSS Feedback Operation Definition 

 The $feedback operation and the search for feedback is a new feature and may be the subject of further refinementm due to evolution of international guidance or implementer needs. Implementers are advised to consult this specification for any upcoming changes and clarification, and provide feedback. 



## Resource Content

```json
{
  "resourceType" : "OperationDefinition",
  "id" : "feedback",
  "extension" : [{
    "url" : "http://hl7.org/fhir/5.0/StructureDefinition/extension-OperationDefinition.identifier",
    "valueIdentifier" : {
      "system" : "urn:ietf:rfc:3986",
      "value" : "urn:oid:2.16.840.1.113883.2.51.22.2.33.2"
    }
  }],
  "url" : "https://www.ehealth.fgov.be/standards/fhir/pss/OperationDefinition/feedback",
  "version" : "1.1.0",
  "name" : "Feedback",
  "title" : "PSS Feedback",
  "status" : "active",
  "kind" : "operation",
  "experimental" : false,
  "date" : "2026-12-08T15:40:54+00:00",
  "publisher" : "eHealth Platform",
  "contact" : [{
    "name" : "eHealth Platform",
    "telecom" : [{
      "system" : "url",
      "value" : "https://www.ehealth.fgov.be/standards/fhir/"
    },
    {
      "system" : "email",
      "value" : "support@be-ehealth-standards.atlassian.net"
    }]
  },
  {
    "name" : "Message Structure eHealth",
    "telecom" : [{
      "system" : "email",
      "value" : "support@be-ehealth-standards.atlassian.net",
      "use" : "work"
    }]
  }],
  "description" : "Operation to provide feedback on PSS suggestions",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "BE",
      "display" : "Belgium"
    }]
  }],
  "affectsState" : false,
  "code" : "feedback",
  "comment" : "The operation has a single input: the Task, or the Bundle. The client POSTs it directly as the body of the request, without a Parameters resource, as FHIR allows for an operation with exactly one input parameter of type Resource.\n\nThe PSS ID is not a separate parameter: it is carried in `Task.groupIdentifier`, which holds the `RequestGroup.groupIdentifier` of the response the feedback is about.",
  "resource" : ["PlanDefinition"],
  "system" : false,
  "type" : true,
  "instance" : true,
  "parameter" : [{
    "name" : "feedback-resource",
    "use" : "in",
    "min" : 1,
    "max" : "1",
    "documentation" : "A Task, or a Bundle containing the Tasks as well as a new request when one exists, representing the decision on the PSS request. Each Task carries the PSS ID in `Task.groupIdentifier`. In case the decision is to override an original proposal, or go for a completely different proposal that is not among those provided by PSS, the client shall provide that order, anonymized, with intent=`proposal`, and with a new `id`.\nIf the user doesn't accept any of the options provided by PSS, a feedback is still required to finish the PSS process. \n\nA Task is always required, in either of the possible scenarios:\n- if one of the options is accepted, only the corresponding Task needs to be submitted as feedback (the rejected ones are optional)\n- if the user doesn't select any option but presents an alternative (other), the Task and the Request will be present\n- if the user doesn't select any option does not present an alternative (other), there has to be at least one Task to explain the rejection of each recommendation.",
    "type" : "Resource",
    "targetProfile" : ["https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSFeedbackBundle",
    "https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/FeedbackTask"]
  }]
}

```
