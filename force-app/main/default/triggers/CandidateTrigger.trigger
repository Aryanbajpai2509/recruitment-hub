trigger CandidateTrigger on Candidate__c (before insert, before update) {

    CandidateTriggerHandler.checkDuplicateEmails(Trigger.new , Trigger.oldMap);

}