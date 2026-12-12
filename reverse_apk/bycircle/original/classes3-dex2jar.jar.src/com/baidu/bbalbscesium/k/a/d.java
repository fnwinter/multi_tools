package com.baidu.bbalbscesium.k.a;

import java.security.InvalidKeyException;

class d extends f {
  protected byte[] d;
  
  private byte[] e;
  
  private byte[] f = null;
  
  d(b paramb) {
    super(paramb);
    int i = this.b;
    this.e = new byte[i];
    this.d = new byte[i];
  }
  
  void a(boolean paramBoolean, String paramString, byte[] paramArrayOfbyte1, byte[] paramArrayOfbyte2) throws InvalidKeyException {
    if (paramArrayOfbyte1 != null && paramArrayOfbyte2 != null && paramArrayOfbyte2.length == this.b) {
      this.c = paramArrayOfbyte2;
      e();
      this.a.a(paramBoolean, paramString, paramArrayOfbyte1);
      return;
    } 
    throw new InvalidKeyException("Internal error");
  }
  
  void a(byte[] paramArrayOfbyte1, int paramInt1, int paramInt2, byte[] paramArrayOfbyte2, int paramInt3) {
    int i;
    Object object;
    if (paramArrayOfbyte1 == paramArrayOfbyte2 && paramInt1 >= paramInt3 && paramInt1 - paramInt3 < this.b) {
      object = paramArrayOfbyte1.clone();
      i = paramInt1;
    } else {
      object = null;
      i = paramInt1;
    } 
    while (true) {
      int j = i;
      if (j < paramInt2 + paramInt1) {
        this.a.a(paramArrayOfbyte1, j, this.e, 0);
        i = 0;
        while (true) {
          int m = this.b;
          if (i < m) {
            paramArrayOfbyte2[i + paramInt3] = (byte)(this.e[i] ^ this.d[i]);
            i++;
            continue;
          } 
          byte[] arrayOfByte = this.d;
          if (object == null) {
            System.arraycopy(paramArrayOfbyte1, j, arrayOfByte, 0, m);
            break;
          } 
          System.arraycopy(object, j, arrayOfByte, 0, m);
          m = this.b;
          i = j + m;
          paramInt3 += m;
        } 
      } else {
        break;
      } 
      int k = this.b;
      i = j + k;
      paramInt3 += k;
    } 
  }
  
  String c() {
    return "CBC";
  }
  
  void c(byte[] paramArrayOfbyte1, int paramInt1, int paramInt2, byte[] paramArrayOfbyte2, int paramInt3) {
    int i = paramInt3;
    paramInt3 = paramInt1;
    while (true) {
      int j = paramInt3;
      if (j < paramInt2 + paramInt1) {
        for (paramInt3 = 0; paramInt3 < this.b; paramInt3++)
          this.e[paramInt3] = (byte)(paramArrayOfbyte1[paramInt3 + j] ^ this.d[paramInt3]); 
        this.a.b(this.e, 0, paramArrayOfbyte2, i);
        System.arraycopy(paramArrayOfbyte2, i, this.d, 0, this.b);
        int k = this.b;
        paramInt3 = j + k;
        i += k;
        continue;
      } 
      break;
    } 
  }
  
  void e() {
    System.arraycopy(this.c, 0, this.d, 0, this.b);
  }
  
  void f() {
    System.arraycopy(this.f, 0, this.d, 0, this.b);
  }
  
  void g() {
    if (this.f == null)
      this.f = new byte[this.b]; 
    System.arraycopy(this.d, 0, this.f, 0, this.b);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\bbalbscesium\k\a\d.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */