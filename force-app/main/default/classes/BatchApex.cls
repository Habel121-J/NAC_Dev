public class BatchApex implements Database.Batchable<SObject>,Database.stateful{

    Set<accIds> accIdsToProcess = new Set<Id>();

    public static  Database.QueryLocator start(Database.BatchableContext bc){

        return Database.getQueryLocator('SELECT Id from Account');


    }
            //2 bathces 1 bathc 2 --> 1 record 
    public void execute(Database.BatchableContext bc, List<Account> accList){

        for(Account acc : accList){

           
        }

        try {
                insert accList;
        } catch (DmlException ex) {
             
        }


    }

    public void finish(Database.BatchableContext bc){

    }
}   
