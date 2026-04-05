/*Write an Apex code that:

Creates a List of Account names
Adds 5 account names to the list
Prints the total number of accounts
Prints the first and last account name
Checks if a specific account name exists in the list*/

public class PracticeDatatypeAndCond {
    
    public static void Listpract(){
        List<String> acclist= new List<String>();
        acclist.add('Salesforce');
        acclist.add('Sales');
        acclist.add('Service');
        acclist.add('Agentforce');
        acclist.add('Force');
        
        System.debug('the total number of account in ACClist ' + acclist.size());
        System.debug('First account name  ' + acclist.get(0));
        System.debug('Last account name ' + acclist.get(4));
        System.debug('check if Account list contains Force ' + acclist.contains('Force'));
        
    }
    
    
}