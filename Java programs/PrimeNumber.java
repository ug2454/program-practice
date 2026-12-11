import java.util.*;
public class PrimeNumber{
    public static void main(String[] args){
        int num=13;
        boolean isPrime=true;

        if(num<=1){
            isPrime=false;
        }
        else{
            for(int i=2;i<Math.sqrt(num);i++){
                if(num%i==0){
                    isPrime=false;
                    break;
                }
            }
        }
        if(isPrime){
            System.out.println("Number is prime");
        }
        else{
            System.out.println("Number is not prime");
        }
    }
}