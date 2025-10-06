public with sharing class AccountHandler {

    public class AccountException Extends Exception{

    }

    public void createAccounts(String Name){
        if(String.isBlank(Name)){
            throw new AccountException('Name Cannot Be Blank');
        }
        Account acc = new Account();
        acc.Name = Name;
        insert acc;
    }

    
}