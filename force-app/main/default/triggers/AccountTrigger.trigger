trigger AccountTrigger on Account(after update, after insert,  before update,before insert) {

    
        new BaseTriggerHandler().execute();

}