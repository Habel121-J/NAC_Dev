@IsTest
private with sharing class AccountServiceTest {
    
@TestSetup
static void createTestData(){
    List<Account> accList = new List<Account>{new Account(Name='Test Company'),
                                              new Account(Name='Edge Communications')};
        insert accList;                                              
}
@IsTest
static void positiveTestCase(){

    Test.startTest();
    AccountService.updateAccounts('00101010101010101','12334567890');
    Test.stopTest();
    //Test ORG
}

}