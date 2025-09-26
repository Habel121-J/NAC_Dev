public class CaseTriggerHandler extends BaseTriggerHandler {
    public override void afterInsertOrUpdate(){
        this.accountsWithOpenCases(Trigger.New);
    }    

    
    private  List<Id> accountsWithOpenCase(List<Case> case){
        if(case.isEmpty() || case == null){
            return new List<Id>();
        }

        Set<Id> accIds = new Set<Id>();
        Map<Id,Integer> mapOfCases = new Map<Id,Integer>();
        for(Case cs : case){
            if(cs.AccountId <> null){
                accIds.add(cs.AccountId);
            }
        }

        for(AggregateResult ag : [SELECT COUNT(Id)cnt,AccountId FROM Case WHERE Status <> 'Closed']){            
            mapOfCases.put((Id)ag.get('AccountId'), (Integer)ag.get('cnt'));          
        }
        
        List<Id> accIdsToReturn = new List<Id>();

        for(Id accIds : mapOfCases.keySet()){
            if(mapOfCases.get(accIds) >=5 ){
                accIdsToReturn.add(accIds);
            }

        }
        return accIdsToReturn;

    } 





}