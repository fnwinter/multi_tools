package com.baidu.bbalbscesium.i;

class j {
  protected static final boolean b = false;
  
  private static final boolean c = false;
  
  public static final long d = 1099511627775L;
  
  public static int e = 5;
  
  public static int f = 40;
  
  private b a;
  
  public j() {
    b b1 = new b(f);
    this.a = b1;
    b1.a(0, f, true);
  }
  
  public b a() {
    return this.a;
  }
  
  public void a(b paramb, int paramInt1, int paramInt2, int paramInt3) {
    b b1 = this.a.d(paramInt1, paramInt1 + paramInt2);
    if (paramInt3 != 0) {
      if (paramInt3 != 2) {
        if (paramInt3 != 3) {
          b1.e(paramb);
        } else {
          b1.d(paramb);
        } 
      } else {
        b1.b(paramb);
      } 
    } else {
      b1.a(paramb);
    } 
    for (paramInt3 = 0; paramInt3 < paramInt2; paramInt3++)
      this.a.a(paramInt1 + paramInt3, b1.e(paramInt3)); 
  }
  
  public byte[] b() {
    return this.a.h();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\bbalbscesium\i\j.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */