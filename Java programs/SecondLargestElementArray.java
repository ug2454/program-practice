public class SecondLargestElementArray{
    public static void main(String[] args){
        int[] arr = {20,20,10};
        int max=arr[0];
        int secondmax=Integer.MIN_VALUE;
        for(int i=1;i<arr.length;i++){
            if(arr[i]>max){
                secondmax=max;
                max=arr[i];
            }
            else if(arr[i]>secondmax && arr[i]!=max){
                secondmax=arr[i];
            }
        }
        System.out.println("Max number is "+max);
        System.out.println("Second max number is "+secondmax);
    }
}