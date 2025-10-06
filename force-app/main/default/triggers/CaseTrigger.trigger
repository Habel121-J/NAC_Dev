trigger CaseTrigger on Case (before insert,before update,after insert,after update) {

   if(Trigger.isBefore && Trigger.isInsert){

      new CaseServiceHandler().setCaseRating(Trigger.New);
   }

   if(Trigger.isAfter && Trigger.isInsert){

       new CaseServiceHandler().setAccountRating(Trigger.New);

   }


}