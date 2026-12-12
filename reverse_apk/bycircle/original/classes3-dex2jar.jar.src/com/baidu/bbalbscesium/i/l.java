package com.baidu.bbalbscesium.i;

import java.lang.reflect.Method;

final class l extends k {
  public static final int i = 8;
  
  private b h;
  
  public l(int paramInt1, int paramInt2) {
    this.a = 1099511627775L;
    this.b = 4;
    this.c = 32;
    this.d = paramInt1;
    this.e = paramInt2;
    this.h = new b(null);
  }
  
  public b a(byte[] paramArrayOfbyte, int paramInt1, int paramInt2) {
    long l1;
    try {
      Object object = b.a(this.h);
      b.a(this.h, object, paramArrayOfbyte, paramInt1, paramInt2);
      l1 = b.a(this.h, object);
    } catch (Exception exception) {
      l1 = 4294967295L;
    } 
    return b.a(new long[] { l1 });
  }
  
  private static class b {
    private Class<?> a;
    
    private Method b;
    
    private Method c;
    
    private b() {
      a();
    }
    
    private long a(Object param1Object) throws i.a {
      try {
        return ((Long)this.c.invoke(param1Object, new Object[0])).longValue();
      } catch (Exception exception) {
        throw new i.a("");
      } 
    }
    
    private void a() {
      try {
        this.a = Class.forName(i.a(h.b()), true, Object.class.getClassLoader());
        String str = i.a(h.h());
        this.b = i.a(this.a, str, new Class[] { byte[].class, int.class, int.class });
        str = i.a(h.c());
        this.c = i.a(this.a, str, null);
      } catch (Exception exception) {
        exception.printStackTrace();
      } 
    }
    
    private void a(Object param1Object, byte[] param1ArrayOfbyte, int param1Int1, int param1Int2) throws i.a {
      try {
        this.b.invoke(param1Object, new Object[] { param1ArrayOfbyte, Integer.valueOf(param1Int1), Integer.valueOf(param1Int2) });
        return;
      } catch (Exception exception) {
        throw new i.a("");
      } 
    }
    
    private Object b() throws Exception {
      return this.a.newInstance();
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\bbalbscesium\i\l.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */