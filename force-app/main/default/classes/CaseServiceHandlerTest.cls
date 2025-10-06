@IsTest
private with sharing class CaseServiceHandlerTest {
   

    @IsTest
    private static void setRatingTest(){

        List<Account> accList = new List<Account>{new Account(Name='Edge Comms',Rating='Hot'),new Account(Name='SLA Point')};
        insert accList;

        List<Case> caseList = new List<Case>{new Case(AccountId=accList[0].Id,Origin='Web',Status='New'),
                                            new Case(AccountId=accList[0].Id,Origin='WPhoneeb',Status='New')};
        insert caseList;


        Test.startTest();
        new CaseServiceHandler().setCaseRating(caseList);
        Test.stopTest();
        Assert.areEqual('Hot',caseList[0].Priority);




        

    }
}