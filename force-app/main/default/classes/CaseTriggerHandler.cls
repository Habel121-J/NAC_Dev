public class CaseTriggerHandler extends BaseTriggerHandler {
    public override void beforeUpdate(){
        this.updateContactOnCase();
    }    

    public void updateContactOnCase(){
        List<case> caseToUpdate = new List<Case>();
        List<Case> cases = (List<Case>)Trigger.new;
        Map<Id,Case> oldCases = (Map<Id,Case>)Trigger.oldMap;
        Set<Id> accIds = new Set<Id>();
        Map<Id,Id> mapOfCons = new Map<Id,Id>();
        
        for(Case cs: cases){
            if(String.isNotBlank(cs.AccountId) && String.isBlank(cs.ContactId) ||
              oldCases?.get(cs.Id)?.AccountId <> cs?.AccountId)
            {

                accIds.add(cs.AccountId);

            }
        }

        for(Account acc : [SELECT Id,(Select Id,AccountId FROM Contacts ORDER BY CreatedDate DESC LIMIT 1) FROM Account]){
           if(acc.contacts.size() > 0){
                mapOfCons.put(acc.Id,acc.contacts[0].Id);
           }

        }

        for(Case cs : cases){
            cs.ContactId = mapOfCons.get(cs.AccountId);
            
        }
        

    }






}