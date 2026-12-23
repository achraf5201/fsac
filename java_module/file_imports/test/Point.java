package file_imports.test;
import java.security.cert.PolicyNode;

public class Point{
    public int x;
    public int y;

    public Point(int x, int y){
        this.x = x;
        this.y = y;
    }

    public void translation(int dx, int dy){
        this.x += dx;
        this.y += dy;
    }

    public boolean sameAs(Point p){
        return this.x == p.x && this.y == p.y;
    }
}
