public class UserAndAccountService {
    
    public static void createUserAndAccount() {
        // First, create the non-setup objects (Account, Contact, etc.)
        Account acc = new Account(Name = 'Test Account');
        insert acc;
        
        // Now, use runAs to isolate setup object operations
        User runAsUser = [SELECT Id FROM User WHERE Profile.Name = 'System Administrator' LIMIT 1];
        
        // System.runAs(runAsUser) {
            // Setup object DML happens in a different context
            createNewUser();
        // }
    }
    
    private static void createNewUser() {
        // Create user, group, etc. here
        Profile p = [SELECT Id FROM Profile WHERE Name = 'Standard User'];
        User newUser = new User(
            Alias = 'newuser',
            Email = 'newuser@test.com',
            EmailEncodingKey = 'UTF-8',
            LastName = 'Testing',
            LanguageLocaleKey = 'en_US',
            LocaleSidKey = 'en_US',
            ProfileId = p.Id,
            TimeZoneSidKey = 'America/Los_Angeles',
            UserName = 'newuser@test.com.uniquedomain'
        );
        insert newUser;
    }
}