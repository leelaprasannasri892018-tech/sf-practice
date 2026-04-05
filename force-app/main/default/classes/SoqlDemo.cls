public class SoqlDemo {
    public static void aggregateSoql(){
        aggregateResult[] groupResult = [Select Account.Name ,sum(Amount) amt from opportunity Group By Account.Name];
        system.debug(groupResult);
        for(aggregateResult ar : groupResult ){
            system.debug('Account name' + ar.get('Name'));
            system.debug('Amount' + ar.get('amt'));
        }}
        public static void parentTOChildDemo(){
            List<Account> accList=[SELECT id, Name,(Select FirstName,LastName from contacts) from Account where Rating ='Hot'];
            for(Account acc:accList){
                system.debug(acc);
                for(Contact cont :acc.contacts){
                    system.debug(cont.FirstName + cont.LastName);
                }
            }
        }
            
    }