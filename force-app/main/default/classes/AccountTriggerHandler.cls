public  class  AccountTriggerHandler extends BaseTriggerHandler {

    public override void afterUpdate(){

        
    }




    protected override void afterInsert(){

g        // // sendAccountToExternal(Trigger.New);
        // if(Trigger.isInsert || Trigger.isUpdate){

        //     for(Contact con : Trigger.New){
        //         if(con.AccountId <> null || con.AccountId <> oldRecords?.get(con.AccountId)){
        //             accIds.add(con.AccountId);
        //         }
        //         if(oldRecords.get(con.Id).AccountId <> null){
        //             accIds.add(con.AccountId);
        //         }

        //     }
        // }
    }


    private void sendAccountToExternal(List<Account> accList){       
        for(Account acc :  accList){

        }
        
    }

    private void updateAmountOnRelatedOpportunites(){
        Set<Id> accIds = new Set<Id>();
        Map<String, Integer> countOfOpportunities = new Map<String,Integer>();
        Map<String,Decimal> mapOfAmount = new Map<String, Decimal>();        
        // if(acc.amount <> oldRecords.get(acc.Id) && String.isNotBlank(acc.amount)){  
        //     mapOfAmount.put(acc.Id, acc.amount);
        // }

         for(AggregateResult ag : [SELECT COUNT(Id)cnt,AccountId from Opportunity  WHERE AccountId IN : mapOfAmount.keySet() GROUP BY AccountId]){
            countOfOpportunities.put((String)ag.get('AccountId'),(Integer) ag.get('cnt'));
        }

        for(Opportunity opp : [SELECT Id,AccountId FROM Opportunity WHERE Id IN :mapOfAmount.keySet()]){

            if(mapOfAmount.containsKey(opp.AccountId)){
                 Decimal amount =  mapOfAmount.get(opp.AccountId)/ countOfOpportunities.get(opp.AccountId);
                 opp.Amount = amount;

            } 
        }
    }

    
    
   
  

    public static void createRelatedRecords(List<Account> accList){
        List<sObject> records = new List<sObject>();

    
        for(Account acc : accList){

            if(acc.Contact__c ==true && acc.Opportunity__c == true && acc.Status__c =='Active'){

                records.add(new Contact(LastName = acc.Name, AccountId = acc.Id));
                records.add(new Opportunity(StageName = 'Closed Won', Name= acc.Name, AccountId = acc.Id));

            }if(acc.Contact__c ==true){

                records.add(new Contact(LastName = acc.Name,AccountId = acc.Id));


            }if(acc.Opportunity__C == true){

                records.add(new Opportunity(StageName = 'Closed Won', CloseDate = System.today(), Name=acc.Name, AccountId = acc.Id));
            }
        }    
        insert records;
    }
   
    
}