public class StudentGradeCalculator {
    Public static List<String> StudentList;
    Public static List<Integer> GradeList ;
    Public static set<String> Subjectset;
    Public static Map<String, integer> StuGradeMap;
    public static Map<String, String> StuLetterGradeMap;
    Public Static void  initializeData()
    {
        StudentList = new List<String>();
        StudentList.add('Alice');
        StudentList.add( 'Bob');
        StudentList.add('Charlie');
        StudentList.add('Diana');
        StudentList.add('Eve');
        GradeList = new List<Integer>{95, 87, 76, 92, 68};
            Subjectset= new Set<String>{'Math', 'Science', 'English'};
                StuGradeMap= new map<String, integer>();
        StuGradeMap.put('Alice' ,95);
        StuGradeMap.put('Bob' ,87);
        StuGradeMap.put('Charlie',76);
        StuGradeMap.put('Diana',92);
        stuGradeMap.put('Eve',68);
        
        StuLetterGradeMap = new Map<String, String>();}
        public static String getLetterGrade(Integer numericGrade) {
    // Use if-else to convert number to letter:
    // A: 90-100, B: 80-89, C: 70-79, D: 60-69, F: below 60
    
    if(numericGrade >= 90) {

        return 'A';
    }
    else if(numericGrade >= 80) {
        
        return 'B';
    }
    else if(numericGrade >= 70) {
        
        return 'C';
    }
    else if(numericGrade >= 60) {
        
        return 'D';
    }
    else {
       
        return 'F';
    }
}
    public static String getPerformanceLevel(Integer grade) {
    
        if(grade>=90){
            return 'Excellent';
            
        }
        else if(grade >= 80){
            return 'Good';
            
        
        }
        else if(grade >= 70){
            return 'Average';
            
        }
        else{
            return 'Poor';
        }
        
}
    public static Boolean isPassingGrade(Integer grade) {
   
        if(grade >= 60){
            return true;
        }
        else{
            return false;
        }
}
    public static String compareGrades(Integer grade1, Integer grade2) {
    
        if(grade1 > grade2){
            return 'Higher';
        }
        else if(grade1 < grade2){
            return 'Lower';
        }
        else{
            return 'Equal';
        }
    
}
    public static void processFirstStudent() {
    
    
    String FirstStu=StudentList.get(0);
    Integer FirstGrade=StuGradeMap.get(FirstStu);
        
    String LetterGrade=getLetterGrade(FirstGrade) ;
        
    system.debug('the first student name is' + FirstStu);
        system.debug(' the first student scored' + FirstGrade);
        System.debug('Summary: ' + FirstStu + ' scored ' + FirstGrade + ' (Grade: ' + LetterGrade + ')');
    }
    public static void processLastStudent() {
    
    String LastStudentName=StudentList.get(StudentList.size()-1);
        Integer LastStudentGrade=StuGradeMap.get(LastStudentName);
        String LastStudentLatterGrade=getLetterGrade(LastStudentGrade);
        System.debug('Summary: ' + LastStudentName + 'Scored ' + LastStudentGrade + '( Grade: ' +LastStudentLatterGrade + ')');}
            
            public static void compareFirstAndLastStudent() {
                String FirststuName=StudentList.get(0);
                Integer  FirstGrade=StuGradeMap.get(FirststuName);
                String LastStuName=StudentList.get(StudentList.size()-1);
                Integer LastGrade=StuGradeMap.get(LastStuName);
    
                String compareGread=compareGrades(FirstGrade ,  LastGrade) ;
                System.debug(FirststuName + ' Scored ' + compareGread + ' Then ' + LastStuName  );
                
                
                
    
}
    public static Integer findHighestGrade() {
    // Compare all 5 grades using only if-else (no loops)
    // Return the highest grade
   Integer FirstGrade=StuGradeMap.get('Alice');
     Integer SecondGrade=StuGradeMap.get('Bob');
        Integer ThirdGrade=StuGradeMap.get('Charlie');
        Integer FourthGrade=StuGradeMap.get('Diana');
        Integer FifthGrade=StuGradeMap.get('Eve');
        Integer Temp = FirstGrade;
         
            if(SecondGrade > Temp){
                Temp=SecondGrade;
                
            }
           if(ThirdGrade > Temp){
                Temp =ThirdGrade;
               
            }
            if(FourthGrade > Temp){
                Temp =FourthGrade;
                
            }
            if(FifthGrade > Temp){
                Temp =FifthGrade;
                
            }
        System.debug(Temp);
            Return Temp;
        
       

}
    public static void createGradeMappings() {
    
    Integer FrstGrade=StuGradeMap.get('Alice');
        
        String FrstLGrade=getLetterGrade(FrstGrade);
       
     Integer SecondGrade=StuGradeMap.get('Bob');
        String SecLGrade=getLetterGrade(SecondGrade);
        
        Integer ThirdGrade=StuGradeMap.get('Charlie');
        String ThLGrade=getLetterGrade(ThirdGrade);
        Integer FourthGrade=StuGradeMap.get('Diana');
        String FrLGrade=getLetterGrade(FourthGrade);
        Integer FifthGrade=StuGradeMap.get('Eve');
        String FiGrade=getLetterGrade(FifthGrade);
        
        StuLetterGradeMap.put('Alice',FrstLGrade);
        StuLetterGradeMap.put('Bob',SecLGrade);
    StuLetterGradeMap.put('Charlie',ThLGrade);
        StuLetterGradeMap.put('Diana',FrLGrade);
        StuLetterGradeMap.put('Eve',FiGrade);
        System.debug(StuLetterGradeMap);
}
    public static String getStudentGrade(String studentName) {
  
    Integer StuGrade=StuGradeMap.get(studentName);
        if(StuGrade ==null){
            System.debug('Student doesnt exist');
            Return 'Student doesnt exist';
        }
        String letterGrade = getLetterGrade(StuGrade);
    
    System.debug('Student: ' + studentName + ', Grade: ' + letterGrade);
    return letterGrade;
}
    public static Boolean isTopPerformer(String studentName) {
    
    Integer Grade= StuGradeMap.get(studentName);
        if(grade !=null){
            if (grade >=90){
                System.debug('Yes ' + studentName + ' is a Top Performer');
            Return true;
            }
            else{
                System.debug('No ' + studentName + ' is not a Top Performer');
                
            }
        }
        System.debug('Student doesnt exist');
            Return False;
           
        
}
    public static void manageSubjects() {
    
    System.debug(Subjectset.size());
        Subjectset.add('Telugu');
        System.debug(Subjectset);
        System.debug(Subjectset.size());
        System.debug(Subjectset.Contains('Social'));
        Subjectset.add('Telugu');
        System.debug(Subjectset.size());
        
        
}
    
    public static Boolean isValidSubject(String subject) {
   
   Boolean Checksubject=SubjectSet.contains(subject);
        System.debug(subject + ' Existence is ' + Checksubject );
        Return Checksubject;
}
    public static void analyzeSubjects() {
    
    system.debug(SubjectSet);
                System.debug(Subjectset.size());
        set<string> NewSubjectSet= new set<string>{'physics','Hindi','Urdu'};
            SubjectSet.addAll(NewSubjectSet);
            system.debug(NewSubjectSet);
        system.debug(SubjectSet);
        
    
}
            
            
            
           
            
       
    
}