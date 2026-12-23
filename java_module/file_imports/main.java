package file_imports;
import file_imports.test.Point;


public class main {

    public static void main(String[] args){
        Point p1 = new Point(0, 0);
        Point p2 = new Point(0, 0);

        p2 = p1;
        
        System.out.println(p1.x + " " + p1.y);
        System.out.println(p2.x + " " + p2.y);
        System.out.println(p1.sameAs(p2));

        p1.translation(1, 5);
        System.out.println(p1.x + " " + p1.y);
        System.out.println(p1.sameAs(p2));
    }
}