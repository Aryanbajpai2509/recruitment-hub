import { LightningElement } from 'lwc';
import searchCandidates from '@salesforce/apex/CandidateSearchController.searchCandidates';
export default class CandidateSearch extends LightningElement {

    candidates = [];
    columns = [{label:'Name' , fieldName:'Name'},
               {label:'Skills' , fieldName:'Skills__c'},
               {label:'Email' , fieldName:'Email__c'},
               {label:'ApplicationStatus' , fieldName:'Current_Application_Status__c'}
              ];

    async handleSearchChange(event){
        const searchkey = event.target.value;

        try{

        this.candidates = await searchCandidates({searchkey:searchkey});
        }
        catch(error){
            this.candidates = [];
            console.error(error);
        }

    }

}