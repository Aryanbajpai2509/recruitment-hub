# Recruitment Hub

A Recruitment Management System built on the Salesforce platform. It tracks job requisitions, candidates and interviews, automates interview creation, prevents duplicate candidates, and lets recruiters search candidates by name or skill.

## Features

- **Data model:** three custom objects (Job Requisition, Candidate, Interview) connected with lookup relationships, picklists, a Full-Time record type and custom page layouts.
- **Flow automation:** a record-triggered Flow creates an Interview record, linked to the candidate and their job requisition, when a candidate's status changes to "Interview". It includes fault handling.
- **Duplicate prevention:** an Apex trigger with a handler class blocks candidates with a duplicate email.
- **Candidate search:** a Lightning Web Component (`candidateSearch`) searches candidates by name or skill and shows the results in a datatable.
- **Reporting:** custom report types, reports and a dashboard showing open requisitions and the candidate pipeline by status.

## Tech Stack

Apex, SOQL, Lightning Web Components (HTML, JavaScript), Salesforce Flow, Reports , Dashboards and Visual Studio Code

## How It Works

### Duplicate email prevention
The trigger `CandidateTrigger` runs before insert and before update and calls `CandidateTriggerHandler`. The handler:

1. Collects the emails (lowercased) from the records being saved.
2. Runs one SOQL query to find existing candidates with those emails, excluding the records being saved, so editing a candidate never flags it as a duplicate of itself.
3. Adds an error to any record whose email already exists in the database, or that appears earlier in the same batch.

The handler is bulk-safe: it uses a single query regardless of how many records are saved.

### Candidate search
`CandidateSearchController.searchCandidates` is an `@AuraEnabled(cacheable=true)` method that returns candidates whose Name or Skills contains the search text (up to 50 results). The `candidateSearch` LWC calls it with async/await as the user types and displays the results in a `lightning-datatable`.

## Testing

`CandidateTriggerTest` covers:

- a duplicate email being blocked, and the error message returned
- an existing candidate being edited successfully
- a candidate with a blank email being saved

Code coverage for `CandidateTriggerHandler` is 95%.

## Repository Contents

```
force-app/main/default/
├── classes/
│   ├── CandidateTriggerHandler.cls
│   ├── CandidateTriggerTest.cls
│   └── CandidateSearchController.cls
├── triggers/
│   └── CandidateTrigger.trigger
└── lwc/
    └── candidateSearch/
```

The custom objects, Flow, reports and dashboard are configured in the Salesforce org.

## Screenshots

### Candidate Search
![Candidate search](screenshots/candidate-search.png)

### Data Model
![Data model](screenshots/data-model.png)

### Flow Automation
![Interview creation flow](screenshots/flow.png)

### Duplicate Email Prevention
![Duplicate email error](screenshots/duplicate-error.png)

## Author

Aryan Bajpai
