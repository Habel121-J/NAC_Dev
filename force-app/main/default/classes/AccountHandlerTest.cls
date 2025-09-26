@IsTest
public with sharing class AccountHandlerTest {


   @IsTest
   static void createAccountTestPositive(){
        AccountHandler handler = new AccountHandler();
        Account acc  = new Account(Name='Habel');
        Test.startTest();
        handler.createAccounts('Habel');
        Test.stopTest();
        Assert.areEqual('Habel', acc.Name);
   }

   @isTest
   static void createAccountTestNegative(){
        AccountHandler handler = new AccountHandler();       
        Account acc  = new Account(Name='');        
        try{
            Test.startTest();
            handler.createAccounts('');
            Test.stopTest();
        }catch(Exception ex){
            Assert.areEqual('Name Cannot Be Blank', ex.getMessage());

        }

   }
}