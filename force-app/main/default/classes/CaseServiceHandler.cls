public with sharing class CaseServiceHandler {
    public CaseServiceHandler() {

    }

    public void setAccountRating(List<Case> caseList){
        Set<Id> accIds = new Set<Id>();
        List<SObject> recordsToUpdate = new List<SObject>();
        for(Case cs : caseList){
            if(cs.AccountId <> null){
                accIds.add(cs.AccountId);
            }
        }

        Map<Id,Integer>  mapOfCaseRating = new Map<Id,Integer>();
        
        for(AggregateResult ag : [SELECT COUNT(Id)cnt,AccountId FROM Case WHERE AccountId IN : accIds AND status!='Closed' GROUP BY AccountId]){
            mapOfCaseRating.put((Id)ag.get('AccountId'), (Integer)ag.get('cnt'));
        }

        for(Account acc : [SELECT Id,Rating,owner.email from Account WHERE Id IN :accIds]){               
            if(mapOfCaseRating.get(acc.Id) > 5){
                acc.Rating = 'Hot';
            }            
            if(mapOfCaseRating.get(acc.Id) < 5){
                acc.Rating = 'Cold';
            }            
            if(mapOfCaseRating.get(acc.Id) < 3){
                acc.Rating = 'Warm';
            }
            recordsToUpdate.add(acc);
        }

        try {
            if(!recordsToUpdate.isEmpty()){
                update recordsToUpdate;
            }
        } catch (DmlException ex) {          
            System.debug('dmlexception'+ex.getMessage());
        }

        Messaging.SingleEmailMessage[] messages = new List<Messaging.SingleEmailMessage>();

      


    }

    public void setCaseRating(List<Case> caseList){
        Set<Id> accIds = new Set<Id>();
        for(Case cs : caseList){

            if(cs.AccountId <> null){
                accIds.add(cs.AccountId);
            }
        }

        Map<Id,Integer> accountRating = new Map<Id,Integer>();
        for(AggregateResult ag : [SELECT Count(Id)cnt,AccountId FROM Case WHERE AccountId  IN :accIds GROUP BY AccountId]){
            accountRating.put((Id)ag.get('AccountId'),(Integer)ag.get('cnt'));
        }


        for(Case cs : caseList){  
            if(cs.AccountId <> null && accountRating.get(cs.AccountId) > 5){
                cs.Priority = 'High';
            }  
             if(cs.AccountId <> null && accountRating.get(cs.AccountId) < 5){
                cs.Priority = 'Medium';
            } 
             if(cs.AccountId <> null && accountRating.get(cs.AccountId) > 2){
                cs.Priority = 'Low';
            }   
        }
    }
}