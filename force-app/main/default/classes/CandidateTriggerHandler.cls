public with sharing class CandidateTriggerHandler {

    public static void checkDuplicateEmails(List<Candidate__c> newRec , Map<Id,Candidate__c> oldRec){

        Set<String> checkEmails = new Set<String>();
        Set<Id> currentIds = new Set<Id>();

        for(Candidate__c c : newRec){
            if(String.isBlank(c.Email__c)){
                continue;
            }

            checkEmails.add(c.Email__c.toLowerCase());
            if(c.Id != null){
            currentIds.add(c.Id);
            }

        }

        if(checkEmails.isEmpty()){
            return;
        }

        List<Candidate__c> ec = [SELECT Email__c FROM Candidate__c WHERE Email__c IN :checkEmails AND Id NOT IN :currentIds];

        Set<String> existingEmails = new Set<String>();

        for(Candidate__c c : ec){
            existingEmails.add(c.Email__c.toLowerCase());
        }

        Set<String> seenEmails = new Set<String>();

        for(Candidate__c c : newRec){
            if(String.isBlank(c.Email__c)){
                continue;
            }

            if(existingEmails.contains(c.Email__c.toLowerCase()) || seenEmails.contains(c.Email__c.toLowerCase())){
                c.Email__c.addError('Email already exists!');
            }

            seenEmails.add(c.Email__c.toLowerCase());

        }

    }
}