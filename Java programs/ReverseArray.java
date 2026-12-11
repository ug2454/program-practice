public class ReverseArray {
    public static void main(String[] args){
        int[] arr={-10,-20,-30};
        
        for(int i=arr.length-1; i>=0;i--){
         System.out.print(arr[i]);
         if(i!=0){
            System.out.print(",");
         }
        
        }
        
        
    }


}