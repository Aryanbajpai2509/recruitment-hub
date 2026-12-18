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

# ------------------------------------------------------------------------------

# Project 2: Lead Qualification with Salesforce AI

**Problem:** sales reps spend time on weak leads and can miss strong ones, which lowers the number of leads that become opportunities.

## What I Built

- **Lead Score and Lead Priority:** formula fields that score each lead from its contact details, lead source and company size, and label it Hot, Warm or Cold. The weights are example values that a company can tune.
- **Hot-lead automation:** a record-triggered Flow creates a follow-up task, due the next day, for the lead owner when a lead reaches a Hot score.
- **AI next action:** a Prompt Builder (Field Generation) template summarizes the lead, explains the score rule by rule, and suggests the next action, channel and timing. It is told to use only the lead's data and to say when a detail is missing.
- **Conversion tracking:** a report and dashboard showing converted and unconverted leads by priority, so a team can measure whether prioritizing leads changes conversion.

## Lead Score and Priority

Each lead gets a score and a Hot, Warm or Cold label based on its details.

![Lead score and priority](screenshots/lead-score-priority.png)

## Hot Lead Follow-Up Automation

When a lead reaches a Hot score, a Flow creates a follow-up task for the lead owner, due the next day.

![Hot lead follow-up task](screenshots/hot-lead-task.png)

## AI Prompt Template: Hot Lead Preview

The template explains the score rule by rule and recommends a next action for a Hot lead.

![Prompt preview, hot lead](screenshots/prompt-preview-hot.png)

## AI Prompt Template: Cold Lead Preview

For a Cold lead, the same template recommends a lower-effort follow-up and notes the missing contact details.

![Prompt preview, cold lead](screenshots/prompt-preview-cold.png)

## AI Next Action on the Lead Record

The generated text is saved into the AI Next Action field on the lead, so reps see it where they work.

![AI Next Action on a lead](screenshots/lead-ai-next-action.png)

## Lead Conversion Dashboard

A dashboard showing converted and unconverted leads by priority.

![Lead dashboard](screenshots/lead-dashboard.png)

## Note

This was tested with sample leads, so it demonstrates the approach and does not claim a measured conversion improvement.

## Author

Aryan Bajpai
