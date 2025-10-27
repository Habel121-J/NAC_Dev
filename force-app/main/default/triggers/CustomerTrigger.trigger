trigger CustomerTrigger on Payment_Customers__e (after insert) {
    System.debug('inside CustomerTrigger');
        
    try {
        System.debug('inside try');
        Account acc  = new Account(Name='From PlatformTRigger');
        insert acc;
    } catch (Exception ex) {
            
        System.debug('Ex'+ex.getMessage());
        
    }
    
}