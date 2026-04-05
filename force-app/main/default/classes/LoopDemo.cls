public class LoopDemo {
    public static Integer sum=0;
    public static void loopMethod(){
        for(integer i=0;i<=10;i++){
            system.debug(i);
        }}
    public  static void evenNumber(Integer n){
      
    for(integer i=0;i<=n;i++){
        if(math.mod(i,2) == 0){
            system.debug(i);
            
        }
       
    }
    }
    Public static void sumOfEven(Integer n){
        for(Integer i=0;i<=n;i++){
            sum =sum+i;
            
        }
        system.debug(sum);
    }
        
    
    
    public static void table(Integer n){
        for(Integer i=0 ; i<=12; i++){
            system.debug(n +  '*' + i + '=' + n*i);
        }
    }
    
    public static void forEachLoop(){
        List<Account> accList= new List<Account>();
        set<id> idSet=new set<id>();
        map<id,account> accMap= new map<id,account>();
        accList=[select Id, Name  from Account Limit 5];
        if(accList.size()>0){
            for(Account acc : accList){
                system.debug(acc.id + acc.name);
                idSet.add(acc.id);
                
            }
        }
        if(idset.size()>0){
            for(id accId : idSet){
                system.debug(accId);
            }
        }
        List<Account> acc2=[Select Id,Name,Rating,Industry FROM Account Where ID In: idset];
        system.debug(acc2);
        if(accList.size()>0){
            for(account acc1:accList){
                accMap.put(acc1.id,acc1);
            }
        }
        system.debug(accMap);
    
    if(accMap.size()>0){
        for(id mapId : accMap.keySet()){
            system.debug(mapId);
        }
    }
        if(accMap.size()>0){
        for(Account mapAcc : accMap.values()){
            system.debug(mapAcc);
        }
    }
        
    
    }   
}