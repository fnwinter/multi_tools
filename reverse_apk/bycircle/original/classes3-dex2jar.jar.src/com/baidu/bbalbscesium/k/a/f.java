package com.baidu.bbalbscesium.k.a;

import java.security.InvalidKeyException;

abstract class f {
  final b a;
  
  final int b;
  
  byte[] c;
  
  f(b paramb) {
    this.a = paramb;
    this.b = paramb.a();
  }
  
  final int a() {
    return this.b;
  }
  
  abstract void a(boolean paramBoolean, String paramString, byte[] paramArrayOfbyte1, byte[] paramArrayOfbyte2) throws InvalidKeyException;
  
  abstract void a(byte[] paramArrayOfbyte1, int paramInt1, int paramInt2, byte[] paramArrayOfbyte2, int paramInt3);
  
  final b b() {
    return this.a;
  }
  
  void b(byte[] paramArrayOfbyte1, int paramInt1, int paramInt2, byte[] paramArrayOfbyte2, int paramInt3) {
    a(paramArrayOfbyte1, paramInt1, paramInt2, paramArrayOfbyte2, paramInt3);
  }
  
  abstract String c();
  
  abstract void c(byte[] paramArrayOfbyte1, int paramInt1, int paramInt2, byte[] paramArrayOfbyte2, int paramInt3);
  
  void d(byte[] paramArrayOfbyte1, int paramInt1, int paramInt2, byte[] paramArrayOfbyte2, int paramInt3) {
    c(paramArrayOfbyte1, paramInt1, paramInt2, paramArrayOfbyte2, paramInt3);
  }
  
  final byte[] d() {
    return this.c;
  }
  
  abstract void e();
  
  abstract void f();
  
  abstract void g();
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\bbalbscesium\k\a\f.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */