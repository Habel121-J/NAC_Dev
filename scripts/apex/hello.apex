///


Payment_Customers__e pg = new Payment_Customers__e();
pg.Name__c  = 'Habel';

Database.SaveResult res = EventBus.publish(pg);


if(res.isSuccess()){
    System.debug(res.id);
}