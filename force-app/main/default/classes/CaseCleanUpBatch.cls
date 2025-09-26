public with sharing class CaseCleanUpBatch implements Database.Batchable<SObject>, Database.stateful {

    Integer recordsProcessed;
    Integer failedRecords;


    public Database.QueryLocator start(Database.BatchableContext bc){
        String query = 'SELECT Id,Name,LastModifiedDate FROM Case WHERE Status = \'Closed\'';

        return Database.getQueryLocator(query);

    }
    public void execute(Database.BatchableContext bc, List<SObject> records){

        for(Case cs : (List<Case>)records){
            system.debug('cs==>'+cs);
        }


    }    
    
    public void finish(Database.BatchableContext bc){

    }

}