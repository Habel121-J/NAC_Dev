@IsTest
private class OpportunityServiceTest {
    
    @IsTest
    static void countOfOpportunityTest(){        
        List<Opportunity> oppList = new List<Opportunity>{new Opportunity(Name= 'Edge SLA',StageName='Closed Won',AccountId = '0015i000005DuAkAAK', CloseDate = System.today() + 5),
                                                         new Opportunity(Name= 'Edge CUst',StageName='Closed Won',AccountId = '0015i000005DuAkAAK', CloseDate = System.today() + 5),
                                                        new Opportunity(Name= 'Edge SLA',StageName='Closed Lost',AccountId = '0015i000005DuAkAAK', CloseDate = System.today() + 5)};

        Test.startTest();
        OpportunityService oppService = new OpportunityService();
        Map<Id,Integer> countOfOpportunties=  oppService.countOfOpportunities(oppList);
        Test.stopTest();
        Assert.areEqual(expected, actual);
    }

    @IsTest
    static void countOfOpportunityEmptyTest(){        
        List<Opportunity> oppList = new List<Opportunity>();
        Test.startTest();
        OpportunityService oppService = new OpportunityService();
        Map<Id,Integer> countOfOpportunties=  oppService.countOfOpportunities(oppList);
        Test.stopTest();
       Assert.areEqual(expected, actual);
    }

}