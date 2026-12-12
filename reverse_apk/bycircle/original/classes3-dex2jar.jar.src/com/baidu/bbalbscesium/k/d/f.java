package com.baidu.bbalbscesium.k.d;

import java.security.DigestException;
import java.security.InvalidAlgorithmParameterException;
import java.security.InvalidKeyException;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.security.SecureRandom;
import java.security.spec.MGF1ParameterSpec;
import java.util.Collections;
import java.util.HashMap;
import java.util.Map;
import javax.crypto.BadPaddingException;
import javax.crypto.spec.OAEPParameterSpec;
import javax.crypto.spec.PSource;

public final class f {
  public static final int h = 1;
  
  public static final int i = 2;
  
  public static final int j = 3;
  
  public static final int k = 4;
  
  private static final Map<String, byte[]> l = (Map)Collections.synchronizedMap(new HashMap<>());
  
  private final int a;
  
  private final int b;
  
  private SecureRandom c;
  
  private final int d;
  
  private MessageDigest e;
  
  private MessageDigest f;
  
  private byte[] g;
  
  private f(int paramInt1, int paramInt2, SecureRandom paramSecureRandom, OAEPParameterSpec paramOAEPParameterSpec) throws InvalidKeyException, InvalidAlgorithmParameterException {
    this.a = paramInt1;
    this.b = paramInt2;
    this.c = paramSecureRandom;
    if (paramInt2 >= 64) {
      int i;
      if (paramInt1 != 1 && paramInt1 != 2) {
        i = paramInt2;
        if (paramInt1 != 3) {
          if (paramInt1 == 4) {
            String str1;
            byte[] arrayOfByte1;
            byte[] arrayOfByte2;
            String str2 = "SHA-1";
            if (paramOAEPParameterSpec != null) {
              str1 = str2;
              try {
                InvalidAlgorithmParameterException invalidAlgorithmParameterException;
                str2 = paramOAEPParameterSpec.getDigestAlgorithm();
                str1 = str2;
                String str = paramOAEPParameterSpec.getMGFAlgorithm();
                str1 = str2;
                if (str.equalsIgnoreCase("MGF1")) {
                  str1 = str2;
                  str = ((MGF1ParameterSpec)paramOAEPParameterSpec.getMGFParameters()).getDigestAlgorithm();
                  str1 = str2;
                  PSource pSource = paramOAEPParameterSpec.getPSource();
                  str1 = str2;
                  String str3 = pSource.getAlgorithm();
                  str1 = str2;
                  if (str3.equalsIgnoreCase("PSpecified")) {
                    str1 = str2;
                    byte[] arrayOfByte = ((PSource.PSpecified)pSource).getValue();
                    str1 = str2;
                    str3 = str;
                    arrayOfByte2 = arrayOfByte;
                  } else {
                    byte[] arrayOfByte = arrayOfByte2;
                    invalidAlgorithmParameterException = new InvalidAlgorithmParameterException();
                    arrayOfByte = arrayOfByte2;
                    StringBuilder stringBuilder = new StringBuilder();
                    arrayOfByte = arrayOfByte2;
                    this("Unsupported pSource algo: ");
                    arrayOfByte = arrayOfByte2;
                    this(stringBuilder.append(str3).toString());
                    arrayOfByte = arrayOfByte2;
                    throw invalidAlgorithmParameterException;
                  } 
                } else {
                  byte[] arrayOfByte = arrayOfByte2;
                  InvalidAlgorithmParameterException invalidAlgorithmParameterException1 = new InvalidAlgorithmParameterException();
                  arrayOfByte = arrayOfByte2;
                  StringBuilder stringBuilder = new StringBuilder();
                  arrayOfByte = arrayOfByte2;
                  this("Unsupported MGF algo: ");
                  arrayOfByte = arrayOfByte2;
                  this(stringBuilder.append((String)invalidAlgorithmParameterException).toString());
                  arrayOfByte = arrayOfByte2;
                  throw invalidAlgorithmParameterException1;
                } 
              } catch (NoSuchAlgorithmException noSuchAlgorithmException) {}
            } else {
              byte[] arrayOfByte = null;
              str1 = "SHA-1";
              arrayOfByte1 = arrayOfByte2;
              arrayOfByte2 = arrayOfByte;
            } 
            try {
              this.e = MessageDigest.getInstance(str1);
              this.f = MessageDigest.getInstance((String)arrayOfByte1);
              arrayOfByte2 = a(this.e, arrayOfByte2);
              this.g = arrayOfByte2;
              paramInt1 = paramInt2 - 2 - arrayOfByte2.length * 2;
              this.d = paramInt1;
              if (paramInt1 <= 0)
                throw new InvalidKeyException("Key is too short for encryption using OAEPPadding with " + str1 + " and MGF1" + arrayOfByte1); 
            } catch (NoSuchAlgorithmException noSuchAlgorithmException) {
              throw new InvalidKeyException("Digest " + str1 + " not available", noSuchAlgorithmException);
            } 
          } else {
            throw new InvalidKeyException("Invalid padding: " + paramInt1);
          } 
          return;
        } 
      } else {
        i = paramInt2 - 11;
      } 
      this.d = i;
      return;
    } 
    throw new InvalidKeyException("Padded size must be at least 64");
  }
  
  public static f a(int paramInt1, int paramInt2) throws InvalidKeyException, InvalidAlgorithmParameterException {
    return new f(paramInt1, paramInt2, null, null);
  }
  
  public static f a(int paramInt1, int paramInt2, SecureRandom paramSecureRandom) throws InvalidKeyException, InvalidAlgorithmParameterException {
    return new f(paramInt1, paramInt2, paramSecureRandom, null);
  }
  
  public static f a(int paramInt1, int paramInt2, SecureRandom paramSecureRandom, OAEPParameterSpec paramOAEPParameterSpec) throws InvalidKeyException, InvalidAlgorithmParameterException {
    return new f(paramInt1, paramInt2, paramSecureRandom, paramOAEPParameterSpec);
  }
  
  private void a(byte[] paramArrayOfbyte1, int paramInt1, int paramInt2, byte[] paramArrayOfbyte2, int paramInt3, int paramInt4) throws BadPaddingException {
    byte[] arrayOfByte2 = new byte[4];
    byte[] arrayOfByte1 = new byte[20];
    int i = paramInt4;
    int j = paramInt3;
    label26: while (i > 0) {
      this.f.update(paramArrayOfbyte1, paramInt1, paramInt2);
      this.f.update(arrayOfByte2);
      try {
        MessageDigest messageDigest = this.f;
        byte b = 0;
        messageDigest.digest(arrayOfByte1, 0, 20);
        paramInt4 = i;
        paramInt3 = j;
        for (i = b; i < 20 && paramInt4 > 0; i++) {
          j = paramArrayOfbyte2[paramInt3];
          paramArrayOfbyte2[paramInt3] = (byte)(arrayOfByte1[i] ^ j);
          paramInt4--;
          paramInt3++;
        } 
        j = paramInt3;
        i = paramInt4;
        if (paramInt4 > 0) {
          b = 3;
          while (true) {
            byte b1 = (byte)(arrayOfByte2[b] + 1);
            arrayOfByte2[b] = b1;
            j = paramInt3;
            i = paramInt4;
            if (b1 == 0) {
              j = paramInt3;
              i = paramInt4;
              if (b > 0) {
                b--;
                continue;
              } 
              continue label26;
            } 
            continue label26;
          } 
        } 
      } catch (DigestException digestException) {
        throw new BadPaddingException(digestException.toString());
      } 
    } 
  }
  
  private static byte[] a(MessageDigest paramMessageDigest, byte[] paramArrayOfbyte) {
    if (paramArrayOfbyte == null || paramArrayOfbyte.length == 0) {
      String str = paramMessageDigest.getAlgorithm();
      Map<String, byte[]> map = l;
      paramArrayOfbyte = map.get(str);
      if (paramArrayOfbyte == null) {
        null = paramMessageDigest.digest();
        map.put(str, null);
      } else {
        null = paramArrayOfbyte;
      } 
      return null;
    } 
    return null.digest(paramArrayOfbyte);
  }
  
  private byte[] b(byte[] paramArrayOfbyte) throws BadPaddingException {
    if (this.c == null)
      this.c = b.a; 
    int j = this.g.length;
    byte[] arrayOfByte1 = new byte[j];
    this.c.nextBytes(arrayOfByte1);
    int k = this.b;
    byte[] arrayOfByte2 = new byte[k];
    System.arraycopy(arrayOfByte1, 0, arrayOfByte2, 1, j);
    int i = j + 1;
    k -= i;
    int m = this.b - paramArrayOfbyte.length;
    System.arraycopy(this.g, 0, arrayOfByte2, i, j);
    arrayOfByte2[m - 1] = 1;
    System.arraycopy(paramArrayOfbyte, 0, arrayOfByte2, m, paramArrayOfbyte.length);
    a(arrayOfByte2, 1, j, arrayOfByte2, i, k);
    a(arrayOfByte2, i, k, arrayOfByte2, 1, j);
    return arrayOfByte2;
  }
  
  private byte[] c(byte[] paramArrayOfbyte) throws BadPaddingException {
    int i = this.b;
    byte[] arrayOfByte = new byte[i];
    System.arraycopy(paramArrayOfbyte, 0, arrayOfByte, i - paramArrayOfbyte.length, paramArrayOfbyte.length);
    int j = this.b - 3 - paramArrayOfbyte.length;
    arrayOfByte[0] = 0;
    int k = this.a;
    arrayOfByte[1] = (byte)k;
    i = -1;
    byte b = 2;
    if (k == 1) {
      while (j > 0) {
        arrayOfByte[b] = -1;
        b++;
        j--;
      } 
    } else {
      if (this.c == null)
        this.c = b.a; 
      paramArrayOfbyte = new byte[64];
      while (j > 0) {
        while (true) {
          k = i;
          if (i < 0) {
            this.c.nextBytes(paramArrayOfbyte);
            k = 63;
          } 
          i = k - 1;
          k = paramArrayOfbyte[k] & 0xFF;
          if (k != 0) {
            arrayOfByte[b] = (byte)k;
            j--;
            b++;
          } 
        } 
      } 
    } 
    return arrayOfByte;
  }
  
  private byte[] e(byte[] paramArrayOfbyte) throws BadPaddingException {
    int i = this.g.length;
    if (paramArrayOfbyte[0] == 0) {
      int k = i + 1;
      int j = paramArrayOfbyte.length - k;
      a(paramArrayOfbyte, k, j, paramArrayOfbyte, 1, i);
      a(paramArrayOfbyte, 1, i, paramArrayOfbyte, k, j);
      j = 0;
      while (j < i) {
        if (this.g[j] == paramArrayOfbyte[k + j]) {
          j++;
          continue;
        } 
        throw new BadPaddingException("lHash mismatch");
      } 
      j = k + i;
      while (true) {
        i = paramArrayOfbyte[j];
        if (i == 0) {
          if (++j < paramArrayOfbyte.length)
            continue; 
          throw new BadPaddingException("Padding string not terminated");
        } 
        j++;
        if (i == 1) {
          i = paramArrayOfbyte.length - j;
          byte[] arrayOfByte = new byte[i];
          System.arraycopy(paramArrayOfbyte, j, arrayOfByte, 0, i);
          return arrayOfByte;
        } 
        throw new BadPaddingException("Padding string not terminated by 0x01 byte");
      } 
    } 
    throw new BadPaddingException("Data must start with zero");
  }
  
  private byte[] f(byte[] paramArrayOfbyte) throws BadPaddingException {
    if (paramArrayOfbyte[0] == 0) {
      if (paramArrayOfbyte[1] == this.a) {
        int i = 2;
        while (true) {
          int j = i + 1;
          i = paramArrayOfbyte[i] & 0xFF;
          if (i == 0) {
            i = paramArrayOfbyte.length - j;
            if (i <= this.d) {
              byte[] arrayOfByte = new byte[i];
              System.arraycopy(paramArrayOfbyte, paramArrayOfbyte.length - i, arrayOfByte, 0, i);
              return arrayOfByte;
            } 
            throw new BadPaddingException("Padding string too short");
          } 
          if (j != paramArrayOfbyte.length) {
            if (this.a != 1 || i == 255) {
              i = j;
              continue;
            } 
            throw new BadPaddingException("Padding byte not 0xff: " + i);
          } 
          throw new BadPaddingException("Padding string not terminated");
        } 
      } 
      throw new BadPaddingException("Blocktype mismatch: " + paramArrayOfbyte[1]);
    } 
    throw new BadPaddingException("Data must start with zero");
  }
  
  public int a() {
    return this.d;
  }
  
  public byte[] a(byte[] paramArrayOfbyte) throws BadPaddingException {
    if (paramArrayOfbyte.length <= this.d) {
      int i = this.a;
      if (i != 1 && i != 2) {
        if (i != 3) {
          if (i == 4)
            return b(paramArrayOfbyte); 
          throw new AssertionError();
        } 
        return paramArrayOfbyte;
      } 
      return c(paramArrayOfbyte);
    } 
    throw new BadPaddingException("Data must be shorter than " + (this.d + 1) + " bytes");
  }
  
  public byte[] a(byte[] paramArrayOfbyte, int paramInt1, int paramInt2) throws BadPaddingException {
    return a(b.a(paramArrayOfbyte, paramInt1, paramInt2));
  }
  
  public byte[] b(byte[] paramArrayOfbyte, int paramInt1, int paramInt2) throws BadPaddingException {
    return d(b.a(paramArrayOfbyte, paramInt1, paramInt2));
  }
  
  public byte[] d(byte[] paramArrayOfbyte) throws BadPaddingException {
    if (paramArrayOfbyte.length == this.b) {
      int i = this.a;
      if (i != 1 && i != 2) {
        if (i != 3) {
          if (i == 4)
            return e(paramArrayOfbyte); 
          throw new AssertionError();
        } 
        return paramArrayOfbyte;
      } 
      return f(paramArrayOfbyte);
    } 
    throw new BadPaddingException("Padded length must be " + this.b);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\bbalbscesium\k\d\f.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */