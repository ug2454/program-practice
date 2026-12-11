public class InvertedPyramidStarPattern{
    public static void main(String[] args){
        int rows=6;

        for(int i=rows;i>0;i--){
            for(int j=0;j<rows-i;j++){
                System.out.print(" ");
            }
            for(int j=i*2-1;j>0;j--){
                System.out.print("*");
            }
            System.out.println();
        }
    }
}