@RestResource(urlMapping='/Account/*')
global with sharing class RestResourceApex {
    
    @HttpGet
    global static Account fetchAccount(){
        
        	return [SELECT Id,Name FROM Account LIMIT 1];
        
    }
    @HttpPost
    global static void createAccount(){
      
        
        
    }

}