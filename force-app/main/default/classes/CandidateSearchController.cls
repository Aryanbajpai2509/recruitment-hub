public with sharing class CandidateSearchController {
   
    @AuraEnabled(cacheable=true)
    public static List<Candidate__c> searchCandidates(String searchkey){

        if(String.isBlank(searchkey)){
            return new List<Candidate__c>();
        }

        String key = '%' + searchkey + '%';

        return [SELECT Id , Name , Skills__c , Email__c , Current_Application_Status__c
                FROM Candidate__c
                WHERE Name LIKE :key OR Skills__c LIKE :key
                LIMIT 50];
        
    }
}