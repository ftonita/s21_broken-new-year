public class s21_Decoder {
    static {
        System.load("/app/libs21_hash.so");
    }
    
    private native String verifyHash(int hash, String name);
    
    public String s21_decode(int ones_count) {
        int s21_new_year = ones_count * 7;
        int s21_hash = s21_new_year ^ 0xCAFE;
        int final_hash = s21_hash * 2 + 42;
        String result = verifyHash(final_hash, null);
        return "S21_NewYear_" + result;
    }
}