package com.baidu.bbalbscesium.o;

public class b {
  private long a;
  
  public b() {
    this(0L);
  }
  
  public b(long paramLong) {
    this.a = paramLong;
  }
  
  public long a() {
    return this.a;
  }
  
  public long a(long paramLong) {
    return paramLong & this.a;
  }
  
  public boolean a(long paramLong1, long paramLong2) {
    boolean bool;
    long l = this.a;
    paramLong1 = paramLong1 & paramLong2 | (paramLong2 ^ 0xFFFFFFFFFFFFFFFFL) & l;
    this.a = paramLong1;
    if ((paramLong1 ^ l) != 0L) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public void b(long paramLong) {
    this.a = paramLong;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\bbalbscesium\o\b.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */