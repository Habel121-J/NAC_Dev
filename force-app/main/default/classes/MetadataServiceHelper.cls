public with sharing class MetadataServiceHelper {
    @AuraEnabled(cacheable=true)
    public static List<MetadataSobjectTypes> fetchMetadataNames(){
        List<MetadataSobjectTypes> mdtObjects = new List<MetadataSobjectTypes>();    
        Map<String,Schema.SObjectType> gd = Schema.getGlobalDescribe();
        for(String sObjType : gd.keySet()){
            if(sObjType.endsWith('_mdt')){
                Schema.DescribeSObjectResult sObj = gd.get(sObjType).getDescribe();
                System.debug('sObj'+sObj.getName());
                if(sObj.isAccessible()){
                    MetadataSobjectTypes mdtRecords = new MetadataSobjectTypes();            
                    mdtRecords.sObjectLabel = sObj.getLabel();
                    mdtRecords.sObjectName = sObj.getName();
                    mdtObjects.add(mdtRecords);
                }
            }            
        }
        if(!mdtObjects.isEmpty()){
            return mdtObjects;
        }else {
            return new List<MetadataSobjectTypes>();
        }
    }
    public class MetaDataException extends Exception{}

    @AuraEnabled
    public static List<TableDefinition> fetchTableColumns(String mdtObj){
        List<TableDefinition> tableCols = new List<TableDefinition>();        
        Schema.SObjectType mdtObject = Schema.getGlobalDescribe().get(mdtObj);
        Schema.DescribeSObjectResult result = mdtObject.getDescribe();
        Map<String,Schema.SObjectField>  FsMap = result.fields.getMap();
        for(String s :FsMap.keySet()){
            Schema.DescribeFieldResult fResult = FsMap.get(s).getDescribe();
            TableDefinition tDef = new TableDefinition();
            tDef.type = fResult.getType().toString();
            tDef.label =  fResult.getLabel();
            tDef.fieldName = fResult.getName();
            // tDef.isRequired = fResult.isNillable();
           
            
            tableCols.add(tDef);
        }

        return tableCols;
    }

   @AuraEnabled 
   public static List<SObject> fetchMetadataRecords(List<String> fields, String metadataType){  
        if(fields == null || fields.isEmpty()){
            throw new MetaDataException('fields cannot be empty');
        }
        List<SObject> mdtRecords;
        String query = 'SELECT ' + String.join(fields, ',') + ' FROM ' + metadataType;
        System.debug('queryyyy-->'+query);
        try {
            mdtRecords =  Database.query(query);    
            System.debug('mdtRecords-->'+mdtRecords);
           
        } catch(QueryException ex) {
            System.debug('query Exception '+ex.getMessage());
        }

        mdtRecords = !mdtRecords.isEmpty() ? mdtRecords : new List<SObject>();

        return mdtRecords;
    }


    public class TableDefinition{

        @AuraEnabled
        public String type;

        @AuraEnabled 
        public String label;

        @AuraEnabled
        public String fieldName;

        @AuraEnabled
        public Boolean isEditable;
        
       
    }
    
    public class MetadataSobjectTypes{

    @AuraEnabled
    public String sObjectName;

    @AuraEnabled
    public String sObjectLabel;

}
}

