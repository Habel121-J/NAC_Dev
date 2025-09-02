public with sharing class DataHelper {

    @AuraEnabled(cacheable=true)
    public static List<Contact> getContacts(){
        return [SELECT Name,Email,Phone from Contact];
    }

}