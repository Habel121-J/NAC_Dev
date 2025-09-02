@RestResource(urlMapping='/AccountData/*')
global with sharing class AccountDataApi { 
    @HttpGet
    global static void getAccounts(){
        RestRequest req = RestContext.request;
        RestResponse response = RestContext.response;
        
        String Id = req.requestURI.substring(req.requestURI.lastIndexOf('/') + 1);
        if(String.isBlank(Id)){
            
            response.statusCode = 400;
            response.responseBody = Blob.valueOf(JSON.serialize(new Map<String,Object>{'message' => 'Id cannot be blank'}));
            return;
        }
        List<Account> acc = [SELECT Id,Name,Phone FROM Account];
        
        if(acc==null){
            
        }
    }

    @HttpPost
    global static void createAccounts(){
        RestRequest req = RestContext.request;
        RestResponse res = RestContext.response;
        Map<String,Object> resBody = (Map<String,Object>)JSON.deserializeUntyped(req.requestBody.toString());

        if(!resBody.keySet().contains('Name')){
            res.statusCode = 400;
            res.responseBody = Blob.valueOf(JSON.serialize(new Map<String,Object>{'Status' => 'Error RequiredField Missing', 'Required Fields' => new String[]{'Name'}}));
        }
        try {
                Account acc = new Account(Name= (String)resBody.get('Name'));
                insert acc;
                 res.responseBody = Blob.valueOf(JSON.serialize(new Map<String,Object>{'Id' => acc.Id, 'Status' => 'Success' }));
        
        } catch (Exception ex) {
            res.responseBody = Blob.valueOf(JSON.serialize(new Map<String,Object>{'Status' => 'Error RequiredField Missing','Error' => ex.getMessage() ,'Required Fields' => new String[]{'Name'}}));
       
         

        }

       

        
        
        
    }

    public class reqBody{
        public String name;
        public Integer  regNo;

    }


}