trigger AccountTrigger on Account(after update, after insert, after delete,  before update,before insert) {    
        new AccountTriggerHandler().execute();
        //sdsd

}