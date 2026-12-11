public class DiamondStarPattern{
    public static void main(String[] args){
        int rows=6;
        for(int i=1;i<=rows;i++){
            for(int j=0;j<rows-i;j++){
                System.out.print(" ");
            }
            for(int j=0;j<(i*2-1);j++){
               System.out.print("*");
            }
            
            System.out.println();
        }

        for(int i=rows-1;i>0;i--){
            for(int j=rows-i;j>0;j--){
                System.out.print(" ");
            }
            for(int j=i*2-1;j>0;j--){
                System.out.print("*");
            }
            System.out.println();
        }

    }
}