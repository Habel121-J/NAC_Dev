public with sharing class CaseService {
    public CaseService() {

    }

    public void createTaskWhenMoreThanThreeCases(List<Case> case){
        Set<Id> caseIds = new Set<Id>();
        List<Task> tasksToInsert= new List<Task>();

        if(case== null || case.isEmpty()){
            return;
        }
        for(Case cs : case){
            if(AccountId!=null){
            }   caseIds.add(cs.AccountId);
        }
        Set<Id> accIdsToReturn = new Set<Id>();
        for(AggregateResult ag : [SELECT COUNT(Id),AccountId FROM case WHERE AccountId IN :accIds AND status!='Closed' AND CretaedDate = today GROUP BY AccountId  HAVING COUNT(Id) >=3]){

            accIdsToReturn.add((Id)ag.get('AccountId'));

        }
        return accIdsToReturn;

        
        for(Id accId : accIdsToReturn){
            Task ts = new Task();
            ts.Status= 'New';
            ts.Priority = 'High';
            ts.whatId = accId;
            tasksToInsert.add(ts);
        }
        if(!tasksToInsert.isEmpty()){
            insert tasksToInsert;
        }
    }

    public  List<Id> accountsWithMoreThanFiveCases(List<Case> caseList){
        Set<Id> accIds = new Set<Id>();
        Map<Id,Integer> countOfCases = new Map<Id,Integer>();

        if(caseList.isEmpty() || caseList == null){

            return new List<Id>();
        }
        for(Case cs : caseList){
            if(cs.AccountId!=null){
                accIds.add(cs.AccountId);
            }
        }
        for(AggregateResult ag : [SELECT COUNT(Id)cnt,AccountId from Case WHERE AccountId IN :accIds and staus!='Closed']){
            countOfCases.put((Id)ag.get('AccountId'), (Integer)ag.get('cnt'));
        }

        for(Id  accId :countOfCases.keySet()){
            if(countOfCases.get(accId) > =5 ){
                accIdsWithFiveorMore.add(accId);
            }
        }
        return accIdsWithFiveorMore;
    }
}