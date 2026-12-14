@isTest
private class CandidateTriggerTest {

    @isTest
    static void testDuplicateBlocked(){

        List<Candidate__c> can = new List<Candidate__c>();

        Candidate__c c1 = new Candidate__c();
        c1.Name = 'Candidate 1';
        c1.Email__c = 'c1@xmail.com';

        Candidate__c c2 = new Candidate__c();
        c2.Name = 'Candidate 2';
        c2.Email__c = 'c1@xmail.com';

        can.add(c1);

        insert can;

        Test.startTest();
        Database.SaveResult result = Database.insert(c2,false);
        Test.stopTest();

        System.assert(!result.isSuccess() , 'Duplicate must be blocked!');

        System.assert(result.getErrors()[0].getMessage().contains('Email already exists!') , 'Wrong Message');

        }

     @isTest
static void testEditExistingAllowed(){

    Candidate__c c1 = new Candidate__c();
    c1.Name = 'Candidate 1';
    c1.Email__c = 'edit@xmail.com';
    insert c1;

    c1.Name = 'Candidate 1 Updated';

    Test.startTest();
    Database.SaveResult result = Database.update(c1, false);
    Test.stopTest();

    System.assert(result.isSuccess(), 'Editing an existing candidate should be allowed');
}

@isTest
static void testBlankEmailAllowed(){

    Candidate__c c1 = new Candidate__c();
    c1.Name = 'No Email Candidate';

    Test.startTest();
    Database.SaveResult result = Database.insert(c1, false);
    Test.stopTest();

    System.assert(result.isSuccess(), 'A candidate with a blank email should be allowed');
}   

    }
    