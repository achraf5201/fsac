class mercedec {

    String brand_name = "mercedes";

    public void brand(){
        System.out.println(brand_name);
    }
}

class GClass extends mercedec {

    String model = "G-Class";

    public void model() {
        System.out.println(model);
    }
}


public class main {

    public static void main (String[] args) {

        GClass car = new GClass();

        car.brand();
        car.model();
    }
}