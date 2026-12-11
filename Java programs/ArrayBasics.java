public class ArrayBasics {
    public static void main(String[] args){
        int[] arr={-10,-20,-30};
        int max=arr[0];
        int min=arr[0];
        int sum=0;
        System.out.println("Length of array is "+arr.length);
        for(int i=1; i<arr.length;i++){
            if(arr[i]>max){
                max=arr[i];
            }
            if(arr[i]<min){
                min=arr[i];
            }
            sum=sum+arr[i];
        }
        System.out.println("Total sum of arr elements is "+sum);
        System.out.println("Maximum arr element is "+max);
        System.out.println("Minimum arr element is "+min);
        
    }


}
