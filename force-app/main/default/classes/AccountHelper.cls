public with sharing virtual class AccountHelper implements IAccount {

    public SObject getRecords(){

        return [SELECT Id,Name FROM Account];
    }


    public interface IAccount {
        // private String Name;

        // public IAccount(){

        // }
        SObject getRecords();
    }


    

}