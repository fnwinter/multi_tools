package com.baidu.trace.model;

public enum SortType {
  asc, desc;
  
  private static final SortType[] a;
  
  static {
    SortType sortType1 = new SortType("asc", 0);
    asc = sortType1;
    SortType sortType2 = new SortType("desc", 1);
    desc = sortType2;
    a = new SortType[] { sortType1, sortType2 };
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\model\SortType.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */