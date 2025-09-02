trigger OpportunityTrigger  on Opportunity (after insert,after update,before insert, after delete, after undelete) {

    new BaseTriggerHandler().execute();
    

    }
    

