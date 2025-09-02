public class BatchApex implements Database.Batchable<SObject>{

    public static  Database.QueryLocator start(Database.BatchableContext bc){

        return Database.getQueryLocator('SELECT Id from Account');


    }

    public void execute(Database.BatchableContext bc, List<Account> accList){

        for(Account acc : accList){

            System.debug(acc);
        }


    }

    public void finish(Database.BatchableContext bc){

    }
}