public class ersBatchApex implements Database.batchable<sObject> {
    
    public static Database.queryLocator start(Database.BatchableContext bc){
     	
        return Database.getQueryLocator('SELECT Id FROM Account');
    }
    
    public static void execute(Database.BatchableContext bc, List<sObject> recordList){
        
        
    }
    
    public static void finish(Database.BatchableContext bc){
        
        
    }

}