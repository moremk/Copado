public class delloite {
    
    @AuraEnabled(cacheable=true)
    public static List<Account> getAccount()
    {
        return [Select id, name from Account LIMIT 5];
    }
    
    @AuraEnabled
    public static void updateAccount(List<Account> acc)
    {
        update acc;
    }
    @AuraEnabled(cacheable=true)
    public static List<Contact> getContact(Id accountId)
    {
        return [select id, Name,Email FROM Contact where AccountId = :accountId];  //= user for single value input, IN use for multiple value 
    }
    @AuraEnabled(cacheable=true)
    public static List<Account> searchAccount(String searchKey)
    {
        if(String.isBlank(searchKey))
        {
            return [select id, Name, Industry, Phone  from Account LIMIT 10];
        }
        return [select id, Name, Industry, Phone  from Account where Name like :('%'+ searchKey + '%')];
    }

}