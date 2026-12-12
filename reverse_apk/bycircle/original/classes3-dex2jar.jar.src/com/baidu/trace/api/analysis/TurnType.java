package com.baidu.trace.api.analysis;

public enum TurnType {
  left, right, unknown;
  
  private static final TurnType[] a;
  
  static {
    TurnType turnType3 = new TurnType("unknown", 0);
    unknown = turnType3;
    TurnType turnType1 = new TurnType("left", 1);
    left = turnType1;
    TurnType turnType2 = new TurnType("right", 2);
    right = turnType2;
    a = new TurnType[] { turnType3, turnType1, turnType2 };
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\api\analysis\TurnType.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */