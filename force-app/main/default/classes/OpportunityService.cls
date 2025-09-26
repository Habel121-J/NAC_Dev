public with sharing class OpportunityService {
    
    public Map<Id,Integer> countOfOpportunities(List<Opportunity> oppList){
        if(oppList?.isEmpty() ?? true){
            new Map<Id,Account>();
        }
        Map<Id,Integer> mapOfOpportunties = new Map<Id,Integer>();
        for(Opportunity opp : oppList){
            if(opp.AccountId == null && opp.StageName != 'Closed Won'){
                continue;
            }
            if(!mapOfOpportunties.containsKey(opp.AccountId)){
                mapOfOpportunties.put(opp.AccountId, 0);
            } 
            mapOfOpportunties.put(opp.AccountId, mapOfOpportunties.get(opp.AccountId) + 1);
        }        
        return mapOfOpportunties;
    }
}