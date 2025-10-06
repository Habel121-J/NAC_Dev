public with sharing class AccountTableHelper {


    @AuraEnabled
    public static List<ColumnsWrapper>  fetchColumns(){
      List<ColumnsWrapper> columnsToReturn = new List<ColumnsWrapper>();
        try {
            for(AccounTable_Config__mdt accMdt : [SELECT label__c,type__c,fieldName__c from AccounTable_Config__mdt]){
                ColumnsWrapper cols = new ColumnsWrapper();
                cols.label  = accMdt.label__c;
                cols.type = accMdt.type__c;
                cols.fieldName = accMdt.fieldName__c;
                columnsToReturn.add(cols);
            }
            System.debug('columnswrap'+columnsToReturn);
            return columnsToReturn;
        } catch (Exception e) {
            throw new AuraHandledException(e.getMessage());
        }
    }

    @AuraEnabled
    public static List<Account> getAccountRecords(List<String> fieldNames){
        List<Account> accList;
        String query =  buildQuery(fieldNames);
        try{
            accList = Database.query(query);      
        }catch(QueryException ex){
            System.debug('queryException'+ex.getMessage());
        }

        if(!accList.isEmpty()) return accList;
        else return new List<Account>();
    }

    @AuraEnabled
    public static String buildQuery(List<String> fieldNames){
        System.debug('fieldnames====>'+fieldNames);
        String query = 'SELECT ' + String.join(fieldNames, ',')  + ' FROM  Account';
        System.debug('query====>'+query);
        return query;
    }



    public class ColumnsWrapper {
        @AuraEnabled
        public String label;

        @AuraEnabled
        public String type;
        
        @AuraEnabled 
        public String fieldName;
    }

  
       
}