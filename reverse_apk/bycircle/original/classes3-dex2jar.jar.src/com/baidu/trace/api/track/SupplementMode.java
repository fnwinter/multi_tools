package com.baidu.trace.api.track;

public enum SupplementMode {
  driving, no_supplement, riding, straight, walking;
  
  private static final SupplementMode[] a;
  
  static {
    SupplementMode supplementMode2 = new SupplementMode("no_supplement", 0);
    no_supplement = supplementMode2;
    SupplementMode supplementMode1 = new SupplementMode("straight", 1);
    straight = supplementMode1;
    SupplementMode supplementMode3 = new SupplementMode("driving", 2);
    driving = supplementMode3;
    SupplementMode supplementMode5 = new SupplementMode("riding", 3);
    riding = supplementMode5;
    SupplementMode supplementMode4 = new SupplementMode("walking", 4);
    walking = supplementMode4;
    a = new SupplementMode[] { supplementMode2, supplementMode1, supplementMode3, supplementMode5, supplementMode4 };
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\api\track\SupplementMode.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */