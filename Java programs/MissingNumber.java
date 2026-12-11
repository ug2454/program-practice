public class MissingNumber{
    public static void main(String[] args){
        int[] arr={1,2,3,5,6};
        int n=arr.length+1;
        int actualSum=0;
        int expectedSum=0;
        for(int i=0;i<arr.length;i++){
            actualSum+=arr[i];
        }
        expectedSum= n*(n+1)/2;
        System.out.println(actualSum+""+expectedSum);
        int missing_number = expectedSum-actualSum;
        System.out.println("Missing number is "+Integer.toString(expectedSum-actualSum));
    }
}