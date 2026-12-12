package com.baidu.bbalbscesium.k.a;

import java.security.InvalidAlgorithmParameterException;
import java.security.InvalidKeyException;
import java.security.Key;
import java.security.NoSuchAlgorithmException;
import java.security.SecureRandom;
import java.security.spec.AlgorithmParameterSpec;
import java.util.Locale;
import javax.crypto.BadPaddingException;
import javax.crypto.IllegalBlockSizeException;
import javax.crypto.ShortBufferException;
import javax.crypto.spec.IvParameterSpec;
import javax.crypto.spec.RC2ParameterSpec;
import javax.crypto.spec.SecretKeySpec;

public final class e {
  private static final int k = 0;
  
  private static final int l = 1;
  
  private static final int m = 2;
  
  private static final int n = 3;
  
  private static final int o = 4;
  
  private static final int p = 5;
  
  private static final int q = 6;
  
  private byte[] a = null;
  
  private int b;
  
  private int c;
  
  private int d = 0;
  
  private int e = 0;
  
  private int f;
  
  private i g = null;
  
  private f h = null;
  
  private int i = 1;
  
  private boolean j = false;
  
  public e(b paramb, int paramInt) {
    this.b = paramInt;
    this.c = paramInt;
    this.f = paramInt;
    this.a = new byte[paramInt * 2];
    this.h = new d(paramb);
    this.g = new h(this.b);
  }
  
  private int a(byte[] paramArrayOfbyte1, int paramInt1, byte[] paramArrayOfbyte2, int paramInt2, int paramInt3) throws IllegalBlockSizeException {
    if (paramArrayOfbyte1 == null || paramInt3 == 0)
      return 0; 
    int j = this.i;
    if (j != 2 && j != 3 && paramInt3 % this.c != 0 && j != 6) {
      if (this.g != null)
        throw new IllegalBlockSizeException("Input length (with padding) not multiple of " + this.c + " bytes"); 
      throw new IllegalBlockSizeException("Input length not multiple of " + this.c + " bytes");
    } 
    if (this.j) {
      this.h.b(paramArrayOfbyte1, paramInt1, paramInt3, paramArrayOfbyte2, paramInt2);
    } else {
      this.h.d(paramArrayOfbyte1, paramInt1, paramInt3, paramArrayOfbyte2, paramInt2);
    } 
    return paramInt3;
  }
  
  static byte[] a(Key paramKey) throws InvalidKeyException {
    if (paramKey != null) {
      if ("RAW".equalsIgnoreCase(paramKey.getFormat())) {
        byte[] arrayOfByte = paramKey.getEncoded();
        if (arrayOfByte != null)
          return arrayOfByte; 
        throw new InvalidKeyException("RAW key bytes missing");
      } 
      throw new InvalidKeyException("Wrong format: RAW bytes needed");
    } 
    throw new InvalidKeyException("No key given");
  }
  
  int a(int paramInt) {
    int j = this.d + paramInt;
    i i1 = this.g;
    if (i1 == null)
      return j; 
    if (this.j)
      return j; 
    int k = this.c;
    paramInt = this.b;
    if (k != paramInt) {
      k = this.f;
      return (j < k) ? k : (j + paramInt - (j - k) % paramInt);
    } 
    return j + i1.a(j);
  }
  
  int a(byte[] paramArrayOfbyte1, int paramInt1, int paramInt2, byte[] paramArrayOfbyte2, int paramInt3) throws IllegalBlockSizeException, ShortBufferException, BadPaddingException {
    int m = this.d + paramInt2;
    int k = this.c;
    int j = this.b;
    if (k != j) {
      k = this.f;
      if (m < k) {
        j = k - m;
      } else {
        j -= (m - k) % j;
      } 
    } else {
      i i1 = this.g;
      if (i1 != null) {
        j = i1.a(m);
      } else {
        j = 0;
      } 
    } 
    if (j <= 0 || j == this.b || this.g == null || !this.j) {
      boolean bool = this.j;
      if (!bool && this.g != null) {
        k = m + j;
      } else {
        k = m;
      } 
      if (paramArrayOfbyte2 != null) {
        int n = paramArrayOfbyte2.length - paramInt3;
        if (((bool && this.g != null) || n >= k) && (!bool || n >= k - this.b)) {
          i i1;
          int i2 = this.d;
          if (i2 != 0 || (!bool && this.g != null)) {
            byte[] arrayOfByte = new byte[k];
            if (i2 != 0)
              System.arraycopy(this.a, 0, arrayOfByte, 0, i2); 
            if (paramInt2 != 0)
              System.arraycopy(paramArrayOfbyte1, paramInt1, arrayOfByte, this.d, paramInt2); 
            if (!this.j) {
              i1 = this.g;
              if (i1 != null)
                i1.b(arrayOfByte, m, j); 
            } 
            paramArrayOfbyte1 = arrayOfByte;
            paramInt1 = 0;
          } 
          if (this.j) {
            if (n < k)
              this.h.g(); 
            byte[] arrayOfByte = new byte[m];
            paramInt2 = a(paramArrayOfbyte1, paramInt1, arrayOfByte, 0, m);
            i1 = this.g;
            paramInt1 = paramInt2;
            if (i1 != null) {
              paramInt1 = i1.a(arrayOfByte, 0, paramInt2);
              if (paramInt1 < 0)
                throw new BadPaddingException("Given final block not properly padded"); 
            } 
            if (paramArrayOfbyte2.length - paramInt3 >= paramInt1) {
              j = 0;
              while (true) {
                paramInt2 = paramInt1;
                if (j < paramInt1) {
                  paramArrayOfbyte2[paramInt3 + j] = arrayOfByte[j];
                  j++;
                  continue;
                } 
                break;
              } 
            } else {
              this.h.f();
              throw new ShortBufferException("Output buffer too short: " + (paramArrayOfbyte2.length - paramInt3) + " bytes given, " + paramInt1 + " bytes needed");
            } 
          } else {
            paramInt2 = a((byte[])i1, paramInt1, paramArrayOfbyte2, paramInt3, k);
          } 
          this.d = 0;
          this.f = this.b;
          if (this.i != 0)
            this.h.e(); 
          return paramInt2;
        } 
        throw new ShortBufferException("Output buffer too short: " + n + " bytes given, " + k + " bytes needed");
      } 
      throw new ShortBufferException("Output buffer is null");
    } 
    throw new IllegalBlockSizeException("Input length must be multiple of " + this.b + " when decrypting with padded cipher");
  }
  
  Key a(byte[] paramArrayOfbyte, String paramString) throws InvalidKeyException {
    try {
      paramArrayOfbyte = a(paramArrayOfbyte, 0, paramArrayOfbyte.length);
      return new SecretKeySpec(paramArrayOfbyte, paramString);
    } catch (BadPaddingException badPaddingException) {
      throw new InvalidKeyException("The wrapped key is not padded correctly");
    } catch (IllegalBlockSizeException illegalBlockSizeException) {
      throw new InvalidKeyException("The wrapped key does not have the correct length");
    } 
  }
  
  public void a(int paramInt, Key paramKey, AlgorithmParameterSpec paramAlgorithmParameterSpec, SecureRandom paramSecureRandom) throws InvalidKeyException, InvalidAlgorithmParameterException {
    byte[] arrayOfByte1;
    boolean bool;
    if (paramInt == 2 || paramInt == 4) {
      bool = true;
    } else {
      bool = false;
    } 
    this.j = bool;
    byte[] arrayOfByte2 = a(paramKey);
    if (paramAlgorithmParameterSpec == null) {
      paramKey = null;
    } else if (paramAlgorithmParameterSpec instanceof IvParameterSpec) {
      arrayOfByte1 = ((IvParameterSpec)paramAlgorithmParameterSpec).getIV();
      if (arrayOfByte1 == null || arrayOfByte1.length != this.b)
        throw new InvalidAlgorithmParameterException("Wrong IV length: must be " + this.b + " bytes long"); 
    } else if (paramAlgorithmParameterSpec instanceof RC2ParameterSpec) {
      byte[] arrayOfByte = ((RC2ParameterSpec)paramAlgorithmParameterSpec).getIV();
      arrayOfByte1 = arrayOfByte;
      if (arrayOfByte != null)
        if (arrayOfByte.length == this.b) {
          arrayOfByte1 = arrayOfByte;
        } else {
          throw new InvalidAlgorithmParameterException("Wrong IV length: must be " + this.b + " bytes long");
        }  
    } else {
      throw new InvalidAlgorithmParameterException("Wrong parameter type: IV expected");
    } 
    a(paramInt, arrayOfByte2, arrayOfByte1, paramSecureRandom);
  }
  
  public void a(int paramInt, byte[] paramArrayOfbyte1, byte[] paramArrayOfbyte2, SecureRandom paramSecureRandom) throws InvalidKeyException, InvalidAlgorithmParameterException {
    boolean bool;
    byte[] arrayOfByte;
    if (paramInt == 2 || paramInt == 4) {
      bool = true;
    } else {
      bool = false;
    } 
    this.j = bool;
    if (this.i == 0) {
      if (paramArrayOfbyte2 == null) {
        arrayOfByte = paramArrayOfbyte2;
      } else {
        throw new InvalidAlgorithmParameterException("ECB mode cannot use IV");
      } 
    } else {
      arrayOfByte = paramArrayOfbyte2;
      if (paramArrayOfbyte2 == null)
        if (!bool) {
          SecureRandom secureRandom = paramSecureRandom;
          if (paramSecureRandom == null)
            secureRandom = c.b; 
          arrayOfByte = new byte[this.b];
          secureRandom.nextBytes(arrayOfByte);
        } else {
          throw new InvalidAlgorithmParameterException("Parameters missing");
        }  
    } 
    this.d = 0;
    this.f = this.b;
    this.h.a(this.j, "", paramArrayOfbyte1, arrayOfByte);
  }
  
  void a(String paramString) throws NoSuchAlgorithmException {
    if (paramString != null) {
      String str = paramString.toUpperCase(Locale.ENGLISH);
      b b = this.h.b();
      if (str.equals("CBC")) {
        this.i = 1;
        this.h = new d(b);
        return;
      } 
      throw new NoSuchAlgorithmException("Cipher mode: " + paramString + " not found");
    } 
    throw new NoSuchAlgorithmException("null mode");
  }
  
  public byte[] a(byte[] paramArrayOfbyte, int paramInt1, int paramInt2) throws IllegalBlockSizeException, BadPaddingException {
    try {
      int j = a(paramInt2);
      byte[] arrayOfByte = new byte[j];
      paramInt1 = a(paramArrayOfbyte, paramInt1, paramInt2, arrayOfByte, 0);
      paramArrayOfbyte = arrayOfByte;
      if (paramInt1 < j) {
        paramArrayOfbyte = new byte[paramInt1];
        if (paramInt1 != 0)
          try {
            System.arraycopy(arrayOfByte, 0, paramArrayOfbyte, 0, paramInt1);
          } catch (ShortBufferException shortBufferException1) {} 
      } 
    } catch (ShortBufferException shortBufferException) {
      shortBufferException = null;
    } 
    return (byte[])shortBufferException;
  }
  
  int b(byte[] paramArrayOfbyte1, int paramInt1, int paramInt2, byte[] paramArrayOfbyte2, int paramInt3) throws ShortBufferException {
    int k = paramInt1;
    int n = this.d;
    int m = n + paramInt2 - this.e;
    int j = m;
    if (this.g != null) {
      j = m;
      if (this.j)
        j = m - this.b; 
    } 
    if (j > 0) {
      j -= j % this.c;
    } else {
      j = 0;
    } 
    if (paramArrayOfbyte2 != null && paramArrayOfbyte2.length - paramInt3 >= j) {
      if (j != 0) {
        byte[] arrayOfByte = new byte[j];
        int i1 = j - n;
        if (i1 < 0) {
          i1 = 0;
          m = j;
        } else {
          m = n;
        } 
        if (n != 0)
          System.arraycopy(this.a, 0, arrayOfByte, 0, m); 
        if (i1 > 0)
          System.arraycopy(paramArrayOfbyte1, paramInt1, arrayOfByte, m, i1); 
        if (this.j) {
          this.h.a(arrayOfByte, 0, j, paramArrayOfbyte2, paramInt3);
        } else {
          this.h.c(arrayOfByte, 0, j, paramArrayOfbyte2, paramInt3);
        } 
        paramInt3 = this.c;
        paramInt1 = this.b;
        if (paramInt3 != paramInt1) {
          paramInt3 = this.f;
          if (j < paramInt3) {
            this.f = paramInt3 - j;
          } else {
            this.f = paramInt1 - (j - paramInt3) % paramInt1;
          } 
        } 
        paramInt2 -= i1;
        paramInt3 = k + i1;
        i1 = this.d - m;
        this.d = i1;
        k = paramInt3;
        paramInt1 = paramInt2;
        if (i1 > 0) {
          paramArrayOfbyte2 = this.a;
          System.arraycopy(paramArrayOfbyte2, m, paramArrayOfbyte2, 0, i1);
          k = paramInt3;
          paramInt1 = paramInt2;
        } 
      } else {
        paramInt1 = paramInt2;
      } 
      if (paramInt1 > 0)
        System.arraycopy(paramArrayOfbyte1, k, this.a, this.d, paramInt1); 
      this.d += paramInt1;
      return j;
    } 
    throw new ShortBufferException("Output buffer must be (at least) " + j + " bytes long");
  }
  
  byte[] b(Key paramKey) throws IllegalBlockSizeException, InvalidKeyException {
    try {
      byte[] arrayOfByte = paramKey.getEncoded();
      if (arrayOfByte != null && arrayOfByte.length != 0) {
        arrayOfByte = a(arrayOfByte, 0, arrayOfByte.length);
      } else {
        InvalidKeyException invalidKeyException = new InvalidKeyException();
        this("Cannot get an encoding of the key to be wrapped");
        throw invalidKeyException;
      } 
    } catch (BadPaddingException badPaddingException) {
      badPaddingException = null;
    } 
    return (byte[])badPaddingException;
  }
  
  public byte[] b(byte[] paramArrayOfbyte, int paramInt1, int paramInt2) {
    try {
      int j = a(paramInt2);
      byte[] arrayOfByte = new byte[j];
      paramInt1 = b(paramArrayOfbyte, paramInt1, paramInt2, arrayOfByte, 0);
      if (paramInt1 == j) {
        paramArrayOfbyte = arrayOfByte;
      } else {
        paramArrayOfbyte = new byte[paramInt1];
        try {
          System.arraycopy(arrayOfByte, 0, paramArrayOfbyte, 0, paramInt1);
        } catch (ShortBufferException shortBufferException1) {}
      } 
    } catch (ShortBufferException shortBufferException) {
      shortBufferException = null;
    } 
    return (byte[])shortBufferException;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\bbalbscesium\k\a\e.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */