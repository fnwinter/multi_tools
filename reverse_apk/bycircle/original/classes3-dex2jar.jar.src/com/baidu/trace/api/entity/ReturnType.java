package com.baidu.trace.api.entity;

public enum ReturnType {
  all, simple;
  
  private static final ReturnType[] a;
  
  static {
    ReturnType returnType2 = new ReturnType("simple", 0);
    simple = returnType2;
    ReturnType returnType1 = new ReturnType("all", 1);
    all = returnType1;
    a = new ReturnType[] { returnType2, returnType1 };
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\api\entity\ReturnType.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */