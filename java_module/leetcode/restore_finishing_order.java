import java.util.ArrayList;
import java.util.List;

class Solution {
    public int[] recoverOrder(int[] order, int[] friends) {
        List<Integer> result = new ArrayList<>();

        for (int number : order) {
            for (int friend : friends) {
                if (number == friend) {
                    result.add(number);
                    break;
                }
            }
        }

        int[] recovered = new int[result.size()];
        for (int i = 0; i < result.size(); i++) {
            recovered[i] = result.get(i);
        }

        return recovered;
    }
}

public class restore_finishing_order {
    public static void main(String[] args) {
        Solution s = new Solution();

        int[] order = {3, 1, 2, 5, 4};
        int[] friends = {1, 3, 4};

        int[] result = s.recoverOrder(order, friends);
        System.out.println(java.util.Arrays.toString(result)); // [3, 1, 4]
    }
}
