package com.baidu.bbalbscesium.k.a;

import java.security.InvalidKeyException;

public final class b implements a {
  private static int[] h;
  
  private static int[] i = new int[256];
  
  private static final byte[] j = new byte[256];
  
  private static final byte[] k = new byte[256];
  
  private static final int[] l = new int[256];
  
  private static final int[] m = new int[256];
  
  private static final int[] n = new int[256];
  
  private static final int[] o = new int[256];
  
  private static final int[] p = new int[256];
  
  private static final int[] q = new int[256];
  
  private static final int[] r = new int[256];
  
  private static final int[] s = new int[256];
  
  private static final int[] t = new int[256];
  
  private static final int[] u = new int[256];
  
  private static final int[] v = new int[256];
  
  private static final int[] w = new int[256];
  
  private static final byte[] x = new byte[30];
  
  private boolean c = false;
  
  private boolean d = false;
  
  private Object[] e = null;
  
  private int[] f = null;
  
  private int g = 0;
  
  static {
    boolean bool = true;
    arrayOfInt[0] = 1;
    byte b1;
    for (b1 = 1; b1 < 'Ā'; b1++) {
      arrayOfInt = h;
      int j = arrayOfInt[b1 - 1];
      int k = j ^ j << 1;
      j = k;
      if ((k & 0x100) != 0)
        j = k ^ 0x11B; 
      arrayOfInt[b1] = j;
    } 
    for (b1 = 1; b1 < 'ÿ'; b1++)
      i[h[b1]] = b1; 
    byte[][] arrayOfByte3 = new byte[256][8];
    arrayOfByte3[1][7] = 1;
    for (b1 = 2; b1 < 'Ā'; b1++) {
      int j = h[255 - i[b1]];
      for (byte b2 = 0; b2 < 8; b2++)
        arrayOfByte3[b1][b2] = (byte)(j >>> 7 - b2 & 0x1); 
    } 
    byte[][] arrayOfByte1 = new byte[256][8];
    for (b1 = 0; b1 < 'Ā'; b1++) {
      for (byte b2 = 0; b2 < 8; b2++) {
        (new byte[8])[0] = 0;
        (new byte[8])[1] = 1;
        (new byte[8])[2] = 1;
        (new byte[8])[3] = 0;
        (new byte[8])[4] = 0;
        (new byte[8])[5] = 0;
        (new byte[8])[6] = 1;
        (new byte[8])[7] = 1;
        arrayOfByte1[b1][b2] = (new byte[8])[b2];
        for (byte b3 = 0; b3 < 8; b3++) {
          byte[] arrayOfByte = arrayOfByte1[b1];
          (new byte[8])[0] = 1;
          (new byte[8])[1] = 1;
          (new byte[8])[2] = 1;
          (new byte[8])[3] = 1;
          (new byte[8])[4] = 1;
          (new byte[8])[5] = 0;
          (new byte[8])[6] = 0;
          (new byte[8])[7] = 0;
          (new byte[8][])[0] = new byte[8];
          (new byte[8])[0] = 0;
          (new byte[8])[1] = 1;
          (new byte[8])[2] = 1;
          (new byte[8])[3] = 1;
          (new byte[8])[4] = 1;
          (new byte[8])[5] = 1;
          (new byte[8])[6] = 0;
          (new byte[8])[7] = 0;
          (new byte[8][])[1] = new byte[8];
          (new byte[8])[0] = 0;
          (new byte[8])[1] = 0;
          (new byte[8])[2] = 1;
          (new byte[8])[3] = 1;
          (new byte[8])[4] = 1;
          (new byte[8])[5] = 1;
          (new byte[8])[6] = 1;
          (new byte[8])[7] = 0;
          (new byte[8][])[2] = new byte[8];
          (new byte[8])[0] = 0;
          (new byte[8])[1] = 0;
          (new byte[8])[2] = 0;
          (new byte[8])[3] = 1;
          (new byte[8])[4] = 1;
          (new byte[8])[5] = 1;
          (new byte[8])[6] = 1;
          (new byte[8])[7] = 1;
          (new byte[8][])[3] = new byte[8];
          (new byte[8])[0] = 1;
          (new byte[8])[1] = 0;
          (new byte[8])[2] = 0;
          (new byte[8])[3] = 0;
          (new byte[8])[4] = 1;
          (new byte[8])[5] = 1;
          (new byte[8])[6] = 1;
          (new byte[8])[7] = 1;
          (new byte[8][])[4] = new byte[8];
          (new byte[8])[0] = 1;
          (new byte[8])[1] = 1;
          (new byte[8])[2] = 0;
          (new byte[8])[3] = 0;
          (new byte[8])[4] = 0;
          (new byte[8])[5] = 1;
          (new byte[8])[6] = 1;
          (new byte[8])[7] = 1;
          (new byte[8][])[5] = new byte[8];
          (new byte[8])[0] = 1;
          (new byte[8])[1] = 1;
          (new byte[8])[2] = 1;
          (new byte[8])[3] = 0;
          (new byte[8])[4] = 0;
          (new byte[8])[5] = 0;
          (new byte[8])[6] = 1;
          (new byte[8])[7] = 1;
          (new byte[8][])[6] = new byte[8];
          (new byte[8])[0] = 1;
          (new byte[8])[1] = 1;
          (new byte[8])[2] = 1;
          (new byte[8])[3] = 1;
          (new byte[8])[4] = 0;
          (new byte[8])[5] = 0;
          (new byte[8])[6] = 0;
          (new byte[8])[7] = 1;
          (new byte[8][])[7] = new byte[8];
          arrayOfByte[b2] = (byte)(arrayOfByte[b2] ^ (new byte[8][])[b2][b3] * arrayOfByte3[b1][b3]);
        } 
      } 
    } 
    for (b1 = 0; b1 < 'Ā'; b1++) {
      j[b1] = (byte)(arrayOfByte1[b1][0] << 7);
      for (byte b2 = 1; b2 < 8; b2++) {
        byte[] arrayOfByte = j;
        arrayOfByte[b1] = (byte)(arrayOfByte[b1] ^ arrayOfByte1[b1][b2] << 7 - b2);
      } 
      k[j[b1] & 0xFF] = (byte)b1;
    } 
    arrayOfByte3 = new byte[4][];
    (new byte[4])[0] = 2;
    (new byte[4])[1] = 1;
    (new byte[4])[2] = 1;
    (new byte[4])[3] = 3;
    arrayOfByte3[0] = new byte[4];
    (new byte[4])[0] = 3;
    (new byte[4])[1] = 2;
    (new byte[4])[2] = 1;
    (new byte[4])[3] = 1;
    arrayOfByte3[1] = new byte[4];
    (new byte[4])[0] = 1;
    (new byte[4])[1] = 3;
    (new byte[4])[2] = 2;
    (new byte[4])[3] = 1;
    arrayOfByte3[2] = new byte[4];
    (new byte[4])[0] = 1;
    (new byte[4])[1] = 1;
    (new byte[4])[2] = 3;
    (new byte[4])[3] = 2;
    arrayOfByte3[3] = new byte[4];
    byte[][] arrayOfByte2 = new byte[4][8];
    for (b1 = 0; b1 < 4; b1++) {
      for (byte b2 = 0; b2 < 4; b2++)
        arrayOfByte2[b1][b2] = arrayOfByte3[b1][b2]; 
      arrayOfByte2[b1][b1 + 4] = 1;
    } 
    arrayOfByte1 = new byte[4][4];
    for (b1 = 0; b1 < 4; b1++) {
      byte b2 = arrayOfByte2[b1][b1];
      int j = b2;
      if (b2 == 0) {
        for (j = b1 + 1; arrayOfByte2[j][b1] == 0 && j < 4; j++);
        if (j != 4) {
          for (b2 = 0; b2 < 8; b2++) {
            byte[] arrayOfByte5 = arrayOfByte2[b1];
            byte b3 = arrayOfByte5[b2];
            byte[] arrayOfByte4 = arrayOfByte2[j];
            arrayOfByte5[b2] = arrayOfByte4[b2];
            arrayOfByte4[b2] = b3;
          } 
          j = arrayOfByte2[b1][b1];
        } else {
          throw new RuntimeException("G matrix is not invertible");
        } 
      } 
      for (b2 = 0; b2 < 8; b2++) {
        byte[] arrayOfByte = arrayOfByte2[b1];
        byte b3 = arrayOfByte[b2];
        if (b3 != 0) {
          int[] arrayOfInt2 = h;
          int[] arrayOfInt1 = i;
          arrayOfByte[b2] = (byte)arrayOfInt2[(arrayOfInt1[b3 & 0xFF] + 255 - arrayOfInt1[j & 0xFF]) % 255];
        } 
      } 
      for (j = 0; j < 4; j++) {
        if (b1 != j) {
          for (int k = b1 + 1; k < 8; k++) {
            byte[] arrayOfByte = arrayOfByte2[j];
            arrayOfByte[k] = (byte)(arrayOfByte[k] ^ a(arrayOfByte2[b1][k], arrayOfByte[b1]));
          } 
          arrayOfByte2[j][b1] = 0;
        } 
      } 
    } 
    for (b1 = 0; b1 < 4; b1++) {
      for (byte b2 = 0; b2 < 4; b2++)
        arrayOfByte1[b1][b2] = arrayOfByte2[b1][b2 + 4]; 
    } 
    for (b1 = 0; b1 < 'Ā'; b1++) {
      byte b2 = j[b1];
      l[b1] = a(b2, arrayOfByte3[0]);
      m[b1] = a(b2, arrayOfByte3[1]);
      n[b1] = a(b2, arrayOfByte3[2]);
      o[b1] = a(b2, arrayOfByte3[3]);
      b2 = k[b1];
      p[b1] = a(b2, arrayOfByte1[0]);
      q[b1] = a(b2, arrayOfByte1[1]);
      r[b1] = a(b2, arrayOfByte1[2]);
      s[b1] = a(b2, arrayOfByte1[3]);
      t[b1] = a(b1, arrayOfByte1[0]);
      u[b1] = a(b1, arrayOfByte1[1]);
      v[b1] = a(b1, arrayOfByte1[2]);
      w[b1] = a(b1, arrayOfByte1[3]);
    } 
    x[0] = 1;
    int i = 1;
    for (b1 = bool; b1 < 30; b1++) {
      i = a(2, i);
      x[b1] = (byte)i;
    } 
    i = null;
    h = null;
  }
  
  private static int a(int paramInt) {
    return (paramInt >> 2) + 6;
  }
  
  private static final int a(int paramInt1, int paramInt2) {
    if (paramInt1 != 0 && paramInt2 != 0) {
      int[] arrayOfInt1 = h;
      int[] arrayOfInt2 = i;
      paramInt1 = arrayOfInt1[(arrayOfInt2[paramInt1 & 0xFF] + arrayOfInt2[paramInt2 & 0xFF]) % 255];
    } else {
      paramInt1 = 0;
    } 
    return paramInt1;
  }
  
  private static final int a(int paramInt, byte[] paramArrayOfbyte) {
    int i = 0;
    if (paramInt == 0)
      return 0; 
    int[] arrayOfInt = i;
    int j = arrayOfInt[paramInt & 0xFF];
    paramInt = paramArrayOfbyte[0];
    if (paramInt != 0) {
      paramInt = h[(arrayOfInt[paramInt & 0xFF] + j) % 255] & 0xFF;
    } else {
      paramInt = 0;
    } 
    byte b1 = paramArrayOfbyte[1];
    if (b1 != 0) {
      int k = h[(arrayOfInt[b1 & 0xFF] + j) % 255] & 0xFF;
    } else {
      b1 = 0;
    } 
    byte b2 = paramArrayOfbyte[2];
    if (b2 != 0) {
      int k = h[(arrayOfInt[b2 & 0xFF] + j) % 255] & 0xFF;
    } else {
      b2 = 0;
    } 
    byte b3 = paramArrayOfbyte[3];
    if (b3 != 0)
      i = h[(j + arrayOfInt[b3 & 0xFF]) % 255] & 0xFF; 
    return paramInt << 24 | b1 << 16 | b2 << 8 | i;
  }
  
  private void a(boolean paramBoolean) {
    int[][] arrayOfInt = (int[][])this.e[paramBoolean];
    int j = arrayOfInt.length;
    this.f = new int[j * 4];
    boolean bool2 = false;
    int i;
    for (i = 0; i < j; i++) {
      for (byte b1 = 0; b1 < 4; b1++)
        this.f[i * 4 + b1] = arrayOfInt[i][b1]; 
    } 
    if (paramBoolean) {
      int[] arrayOfInt1 = this.f;
      int i1 = arrayOfInt1[arrayOfInt1.length - 4];
      int n = arrayOfInt1[arrayOfInt1.length - 3];
      int m = arrayOfInt1[arrayOfInt1.length - 2];
      i = arrayOfInt1[arrayOfInt1.length - 1];
      for (int k = arrayOfInt1.length - 1; k > 3; k--) {
        arrayOfInt1 = this.f;
        arrayOfInt1[k] = arrayOfInt1[k - 4];
      } 
      arrayOfInt1 = this.f;
      arrayOfInt1[0] = i1;
      arrayOfInt1[1] = n;
      arrayOfInt1[2] = m;
      arrayOfInt1[3] = i;
    } 
    if (j >= 13) {
      bool1 = true;
    } else {
      bool1 = false;
    } 
    this.c = bool1;
    boolean bool1 = bool2;
    if (j == 15)
      bool1 = true; 
    this.d = bool1;
    this.g = (j - 1) * 4;
  }
  
  private static Object[] a(byte[] paramArrayOfbyte) throws InvalidKeyException {
    if (paramArrayOfbyte != null) {
      int[] arrayOfInt;
      if (b(paramArrayOfbyte.length)) {
        int n = a(paramArrayOfbyte.length);
        int i = n + 1;
        int i1 = i * 4;
        int m = 1;
        int[][] arrayOfInt1 = new int[i][4];
        int[][] arrayOfInt2 = new int[i][4];
        int i2 = paramArrayOfbyte.length / 4;
        int[] arrayOfInt3 = new int[i2];
        int j = 0;
        for (i = 0; j < i2; i += 4) {
          byte b1 = paramArrayOfbyte[i];
          byte b2 = paramArrayOfbyte[i + 1];
          arrayOfInt3[j] = (paramArrayOfbyte[i + 2] & 0xFF) << 8 | b1 << 24 | (b2 & 0xFF) << 16 | paramArrayOfbyte[i + 3] & 0xFF;
          j++;
        } 
        j = 0;
        for (i = 0; j < i2 && i < i1; i++) {
          int i3 = i / 4;
          arrayOfInt = arrayOfInt1[i3];
          int i4 = i % 4;
          arrayOfInt[i4] = arrayOfInt3[j];
          arrayOfInt2[n - i3][i4] = arrayOfInt3[j];
          j++;
        } 
        int k = 0;
        j = i;
        i = k;
        while (true) {
          k = m;
          if (j < i1) {
            int i4 = arrayOfInt3[i2 - 1];
            int i3 = arrayOfInt3[0];
            paramArrayOfbyte = j;
            byte b1 = paramArrayOfbyte[i4 >>> 16 & 0xFF];
            byte b2 = paramArrayOfbyte[i4 >>> 8 & 0xFF];
            k = paramArrayOfbyte[i4 & 0xFF];
            i4 = paramArrayOfbyte[i4 >>> 24];
            arrayOfInt3[0] = x[i] << 24 ^ (b2 & 0xFF) << 16 ^ b1 << 24 ^ (k & 0xFF) << 8 ^ i4 & 0xFF ^ i3;
            k = 1;
            b1 = 1;
            i3 = 0;
            b2 = 0;
            if (i2 != 8) {
              k = b2;
              i3 = b1;
              while (i3 < i2) {
                arrayOfInt3[i3] = arrayOfInt3[i3] ^ arrayOfInt3[k];
                i3++;
                k++;
              } 
              break label48;
            } 
            while (true) {
              int i5 = i2 / 2;
              if (k < i5) {
                arrayOfInt3[k] = arrayOfInt3[k] ^ arrayOfInt3[i3];
                k++;
                i3++;
                continue;
              } 
              i3 = arrayOfInt3[i5 - 1];
              k = arrayOfInt3[i5];
              paramArrayOfbyte = j;
              b2 = paramArrayOfbyte[i3 & 0xFF];
              byte b3 = paramArrayOfbyte[i3 >>> 8 & 0xFF];
              i4 = paramArrayOfbyte[i3 >>> 16 & 0xFF];
              arrayOfInt3[i5] = paramArrayOfbyte[i3 >>> 24] << 24 ^ (b3 & 0xFF) << 8 ^ b2 & 0xFF ^ (i4 & 0xFF) << 16 ^ k;
              i3 = i5 + 1;
              label48: for (k = i5; i3 < i2; k++) {
                arrayOfInt3[i3] = arrayOfInt3[i3] ^ arrayOfInt3[k];
                i3++;
              } 
              k = 0;
              while (k < i2 && j < i1) {
                i3 = j / 4;
                arrayOfInt = arrayOfInt1[i3];
                i5 = j % 4;
                arrayOfInt[i5] = arrayOfInt3[k];
                arrayOfInt2[n - i3][i5] = arrayOfInt3[k];
                k++;
                j++;
              } 
              break;
            } 
            i++;
            continue;
          } 
          break;
        } 
        while (k < n) {
          for (i = 0; i < 4; i++) {
            arrayOfInt = arrayOfInt2[k];
            j = arrayOfInt[i];
            m = t[j >>> 24 & 0xFF];
            int i4 = u[j >>> 16 & 0xFF];
            int i3 = v[j >>> 8 & 0xFF];
            arrayOfInt[i] = w[j & 0xFF] ^ m ^ i4 ^ i3;
          } 
          k++;
        } 
        return new Object[] { arrayOfInt1, arrayOfInt2 };
      } 
      throw new InvalidKeyException("Invalid AES key length: " + arrayOfInt.length + " bytes");
    } 
    throw new InvalidKeyException("Empty key");
  }
  
  static final boolean b(int paramInt) {
    byte b1 = 0;
    while (true) {
      int[] arrayOfInt = a.b;
      if (b1 < arrayOfInt.length) {
        if (paramInt == arrayOfInt[b1])
          return true; 
        b1++;
        continue;
      } 
      return false;
    } 
  }
  
  int a() {
    return 16;
  }
  
  void a(boolean paramBoolean, String paramString, byte[] paramArrayOfbyte) throws InvalidKeyException {
    if (b(paramArrayOfbyte.length)) {
      this.e = a(paramArrayOfbyte);
      a(paramBoolean);
      return;
    } 
    throw new InvalidKeyException("Invalid AES key length: " + paramArrayOfbyte.length + " bytes");
  }
  
  void a(byte[] paramArrayOfbyte1, int paramInt1, byte[] paramArrayOfbyte2, int paramInt2) {
    byte b1 = paramArrayOfbyte1[paramInt1];
    byte b3 = paramArrayOfbyte1[paramInt1 + 1];
    byte b2 = paramArrayOfbyte1[paramInt1 + 2];
    byte b4 = paramArrayOfbyte1[paramInt1 + 3];
    int[] arrayOfInt2 = this.f;
    int i = ((b3 & 0xFF) << 16 | b1 << 24 | (b2 & 0xFF) << 8 | b4 & 0xFF) ^ arrayOfInt2[4];
    int j = (paramArrayOfbyte1[paramInt1 + 4] << 24 | (paramArrayOfbyte1[paramInt1 + 5] & 0xFF) << 16 | (paramArrayOfbyte1[paramInt1 + 6] & 0xFF) << 8 | paramArrayOfbyte1[paramInt1 + 7] & 0xFF) ^ arrayOfInt2[5];
    b3 = paramArrayOfbyte1[paramInt1 + 8];
    int k = ((paramArrayOfbyte1[paramInt1 + 9] & 0xFF) << 16 | b3 << 24 | (paramArrayOfbyte1[paramInt1 + 10] & 0xFF) << 8 | paramArrayOfbyte1[paramInt1 + 11] & 0xFF) ^ arrayOfInt2[6];
    b4 = paramArrayOfbyte1[paramInt1 + 12];
    int m = ((paramArrayOfbyte1[paramInt1 + 13] & 0xFF) << 16 | b4 << 24 | (paramArrayOfbyte1[paramInt1 + 14] & 0xFF) << 8 | paramArrayOfbyte1[paramInt1 + 15] & 0xFF) ^ arrayOfInt2[7];
    if (this.c) {
      int[] arrayOfInt9 = p;
      int i4 = arrayOfInt9[i >>> 24];
      int[] arrayOfInt7 = q;
      paramInt1 = arrayOfInt7[m >>> 16 & 0xFF];
      int[] arrayOfInt8 = r;
      int i5 = arrayOfInt8[k >>> 8 & 0xFF];
      int[] arrayOfInt6 = s;
      paramInt1 = i4 ^ paramInt1 ^ i5 ^ arrayOfInt6[j & 0xFF] ^ arrayOfInt2[8];
      i4 = arrayOfInt9[j >>> 24];
      i4 = arrayOfInt7[i >>> 16 & 0xFF] ^ i4 ^ arrayOfInt8[m >>> 8 & 0xFF] ^ arrayOfInt6[k & 0xFF] ^ arrayOfInt2[9];
      i5 = arrayOfInt9[k >>> 24];
      i5 = arrayOfInt7[j >>> 16 & 0xFF] ^ i5 ^ arrayOfInt8[i >>> 8 & 0xFF] ^ arrayOfInt6[m & 0xFF] ^ arrayOfInt2[10];
      m = arrayOfInt9[m >>> 24];
      k = arrayOfInt7[k >>> 16 & 0xFF];
      j = arrayOfInt8[j >>> 8 & 0xFF];
      m = arrayOfInt6[i & 0xFF] ^ j ^ k ^ m ^ arrayOfInt2[11];
      k = arrayOfInt9[paramInt1 >>> 24] ^ arrayOfInt7[m >>> 16 & 0xFF] ^ arrayOfInt8[i5 >>> 8 & 0xFF] ^ arrayOfInt6[i4 & 0xFF] ^ arrayOfInt2[12];
      j = arrayOfInt9[i4 >>> 24] ^ arrayOfInt7[paramInt1 >>> 16 & 0xFF] ^ arrayOfInt8[m >>> 8 & 0xFF] ^ arrayOfInt6[i5 & 0xFF] ^ arrayOfInt2[13];
      i = arrayOfInt9[i5 >>> 24] ^ arrayOfInt7[i4 >>> 16 & 0xFF] ^ arrayOfInt8[paramInt1 >>> 8 & 0xFF] ^ arrayOfInt6[m & 0xFF] ^ arrayOfInt2[14];
      m = arrayOfInt9[m >>> 24] ^ arrayOfInt7[i5 >>> 16 & 0xFF] ^ arrayOfInt8[i4 >>> 8 & 0xFF] ^ arrayOfInt6[paramInt1 & 0xFF] ^ arrayOfInt2[15];
      if (this.d) {
        i5 = arrayOfInt9[k >>> 24] ^ arrayOfInt7[m >>> 16 & 0xFF] ^ arrayOfInt8[i >>> 8 & 0xFF] ^ arrayOfInt6[j & 0xFF] ^ arrayOfInt2[16];
        i4 = arrayOfInt9[j >>> 24] ^ arrayOfInt7[k >>> 16 & 0xFF] ^ arrayOfInt8[m >>> 8 & 0xFF] ^ arrayOfInt6[i & 0xFF] ^ arrayOfInt2[17];
        paramInt1 = arrayOfInt9[i >>> 24] ^ arrayOfInt7[j >>> 16 & 0xFF] ^ arrayOfInt8[k >>> 8 & 0xFF] ^ arrayOfInt6[m & 0xFF] ^ arrayOfInt2[18];
        m = arrayOfInt9[m >>> 24] ^ arrayOfInt7[i >>> 16 & 0xFF] ^ arrayOfInt8[j >>> 8 & 0xFF] ^ arrayOfInt6[k & 0xFF] ^ arrayOfInt2[19];
        k = arrayOfInt9[i5 >>> 24] ^ arrayOfInt7[m >>> 16 & 0xFF] ^ arrayOfInt8[paramInt1 >>> 8 & 0xFF] ^ arrayOfInt6[i4 & 0xFF] ^ arrayOfInt2[20];
        j = arrayOfInt9[i4 >>> 24] ^ arrayOfInt7[i5 >>> 16 & 0xFF] ^ arrayOfInt8[m >>> 8 & 0xFF] ^ arrayOfInt6[paramInt1 & 0xFF] ^ arrayOfInt2[21];
        i = arrayOfInt9[paramInt1 >>> 24] ^ arrayOfInt7[i4 >>> 16 & 0xFF] ^ arrayOfInt8[i5 >>> 8 & 0xFF] ^ arrayOfInt6[m & 0xFF] ^ arrayOfInt2[22];
        m = arrayOfInt9[m >>> 24] ^ arrayOfInt7[paramInt1 >>> 16 & 0xFF] ^ arrayOfInt8[i4 >>> 8 & 0xFF] ^ arrayOfInt6[i5 & 0xFF] ^ arrayOfInt2[23];
        paramInt1 = 24;
      } else {
        paramInt1 = 16;
      } 
      i4 = k;
      k = i;
      i = i4;
    } else {
      paramInt1 = 8;
    } 
    int[] arrayOfInt5 = p;
    int n = arrayOfInt5[i >>> 24];
    int[] arrayOfInt3 = q;
    int i2 = arrayOfInt3[m >>> 16 & 0xFF];
    int[] arrayOfInt4 = r;
    int i1 = arrayOfInt4[k >>> 8 & 0xFF];
    int[] arrayOfInt1 = s;
    n = n ^ i2 ^ i1 ^ arrayOfInt1[j & 0xFF] ^ arrayOfInt2[paramInt1];
    i1 = arrayOfInt5[j >>> 24];
    i1 = arrayOfInt3[i >>> 16 & 0xFF] ^ i1 ^ arrayOfInt4[m >>> 8 & 0xFF] ^ arrayOfInt1[k & 0xFF] ^ arrayOfInt2[paramInt1 + 1];
    i2 = arrayOfInt5[k >>> 24];
    i2 = arrayOfInt3[j >>> 16 & 0xFF] ^ i2 ^ arrayOfInt4[i >>> 8 & 0xFF] ^ arrayOfInt1[m & 0xFF] ^ arrayOfInt2[paramInt1 + 2];
    m = arrayOfInt5[m >>> 24];
    k = arrayOfInt3[k >>> 16 & 0xFF];
    j = arrayOfInt4[j >>> 8 & 0xFF];
    j = arrayOfInt1[i & 0xFF] ^ j ^ k ^ m ^ arrayOfInt2[paramInt1 + 3];
    i = arrayOfInt5[n >>> 24];
    int i3 = arrayOfInt3[j >>> 16 & 0xFF];
    k = arrayOfInt4[i2 >>> 8 & 0xFF];
    m = arrayOfInt1[i1 & 0xFF];
    i = arrayOfInt2[paramInt1 + 4] ^ i ^ i3 ^ k ^ m;
    k = arrayOfInt5[i1 >>> 24] ^ arrayOfInt3[n >>> 16 & 0xFF] ^ arrayOfInt4[j >>> 8 & 0xFF] ^ arrayOfInt1[i2 & 0xFF] ^ arrayOfInt2[paramInt1 + 5];
    i3 = arrayOfInt5[i2 >>> 24] ^ arrayOfInt3[i1 >>> 16 & 0xFF] ^ arrayOfInt4[n >>> 8 & 0xFF] ^ arrayOfInt1[j & 0xFF] ^ arrayOfInt2[paramInt1 + 6];
    i1 = arrayOfInt5[j >>> 24] ^ arrayOfInt3[i2 >>> 16 & 0xFF] ^ arrayOfInt4[i1 >>> 8 & 0xFF] ^ arrayOfInt1[n & 0xFF] ^ arrayOfInt2[paramInt1 + 7];
    n = arrayOfInt5[i >>> 24];
    j = arrayOfInt3[i1 >>> 16 & 0xFF];
    i2 = arrayOfInt4[i3 >>> 8 & 0xFF];
    m = arrayOfInt1[k & 0xFF];
    n = arrayOfInt2[paramInt1 + 8] ^ n ^ j ^ i2 ^ m;
    j = arrayOfInt5[k >>> 24] ^ arrayOfInt3[i >>> 16 & 0xFF] ^ arrayOfInt4[i1 >>> 8 & 0xFF] ^ arrayOfInt1[i3 & 0xFF] ^ arrayOfInt2[paramInt1 + 9];
    m = arrayOfInt5[i3 >>> 24] ^ arrayOfInt3[k >>> 16 & 0xFF] ^ arrayOfInt4[i >>> 8 & 0xFF] ^ arrayOfInt1[i1 & 0xFF] ^ arrayOfInt2[paramInt1 + 10];
    k = arrayOfInt5[i1 >>> 24] ^ arrayOfInt3[i3 >>> 16 & 0xFF] ^ arrayOfInt4[k >>> 8 & 0xFF] ^ arrayOfInt1[i & 0xFF] ^ arrayOfInt2[paramInt1 + 11];
    i1 = arrayOfInt5[n >>> 24];
    i = arrayOfInt3[k >>> 16 & 0xFF];
    i3 = arrayOfInt4[m >>> 8 & 0xFF];
    i2 = arrayOfInt1[j & 0xFF];
    i2 = arrayOfInt2[paramInt1 + 12] ^ i1 ^ i ^ i3 ^ i2;
    i = arrayOfInt5[j >>> 24] ^ arrayOfInt3[n >>> 16 & 0xFF] ^ arrayOfInt4[k >>> 8 & 0xFF] ^ arrayOfInt1[m & 0xFF] ^ arrayOfInt2[paramInt1 + 13];
    i1 = arrayOfInt5[m >>> 24] ^ arrayOfInt3[j >>> 16 & 0xFF] ^ arrayOfInt4[n >>> 8 & 0xFF] ^ arrayOfInt1[k & 0xFF] ^ arrayOfInt2[paramInt1 + 14];
    m = arrayOfInt5[k >>> 24] ^ arrayOfInt3[m >>> 16 & 0xFF] ^ arrayOfInt4[j >>> 8 & 0xFF] ^ arrayOfInt1[n & 0xFF] ^ arrayOfInt2[paramInt1 + 15];
    i3 = arrayOfInt5[i2 >>> 24];
    k = arrayOfInt3[m >>> 16 & 0xFF];
    j = arrayOfInt4[i1 >>> 8 & 0xFF];
    n = arrayOfInt1[i & 0xFF];
    k = arrayOfInt2[paramInt1 + 16] ^ i3 ^ k ^ j ^ n;
    i3 = arrayOfInt5[i >>> 24] ^ arrayOfInt3[i2 >>> 16 & 0xFF] ^ arrayOfInt4[m >>> 8 & 0xFF] ^ arrayOfInt1[i1 & 0xFF] ^ arrayOfInt2[paramInt1 + 17];
    j = arrayOfInt5[i1 >>> 24] ^ arrayOfInt3[i >>> 16 & 0xFF] ^ arrayOfInt4[i2 >>> 8 & 0xFF] ^ arrayOfInt1[m & 0xFF] ^ arrayOfInt2[paramInt1 + 18];
    i1 = arrayOfInt5[m >>> 24] ^ arrayOfInt3[i1 >>> 16 & 0xFF] ^ arrayOfInt4[i >>> 8 & 0xFF] ^ arrayOfInt1[i2 & 0xFF] ^ arrayOfInt2[paramInt1 + 19];
    i = arrayOfInt5[k >>> 24];
    m = arrayOfInt3[i1 >>> 16 & 0xFF];
    i2 = arrayOfInt4[j >>> 8 & 0xFF];
    n = arrayOfInt1[i3 & 0xFF];
    m = arrayOfInt2[paramInt1 + 20] ^ i ^ m ^ i2 ^ n;
    n = arrayOfInt5[i3 >>> 24] ^ arrayOfInt3[k >>> 16 & 0xFF] ^ arrayOfInt4[i1 >>> 8 & 0xFF] ^ arrayOfInt1[j & 0xFF] ^ arrayOfInt2[paramInt1 + 21];
    i = arrayOfInt5[j >>> 24] ^ arrayOfInt3[i3 >>> 16 & 0xFF] ^ arrayOfInt4[k >>> 8 & 0xFF] ^ arrayOfInt1[i1 & 0xFF] ^ arrayOfInt2[paramInt1 + 22];
    i2 = arrayOfInt5[i1 >>> 24] ^ arrayOfInt3[j >>> 16 & 0xFF] ^ arrayOfInt4[i3 >>> 8 & 0xFF] ^ arrayOfInt1[k & 0xFF] ^ arrayOfInt2[paramInt1 + 23];
    i1 = arrayOfInt5[m >>> 24];
    k = arrayOfInt3[i2 >>> 16 & 0xFF];
    i3 = arrayOfInt4[i >>> 8 & 0xFF];
    j = arrayOfInt1[n & 0xFF];
    k = arrayOfInt2[paramInt1 + 24] ^ i1 ^ k ^ i3 ^ j;
    i1 = arrayOfInt5[n >>> 24] ^ arrayOfInt3[m >>> 16 & 0xFF] ^ arrayOfInt4[i2 >>> 8 & 0xFF] ^ arrayOfInt1[i & 0xFF] ^ arrayOfInt2[paramInt1 + 25];
    j = arrayOfInt5[i >>> 24] ^ arrayOfInt3[n >>> 16 & 0xFF] ^ arrayOfInt4[m >>> 8 & 0xFF] ^ arrayOfInt1[i2 & 0xFF] ^ arrayOfInt2[paramInt1 + 26];
    i2 = arrayOfInt5[i2 >>> 24] ^ arrayOfInt3[i >>> 16 & 0xFF] ^ arrayOfInt4[n >>> 8 & 0xFF] ^ arrayOfInt1[m & 0xFF] ^ arrayOfInt2[paramInt1 + 27];
    i3 = arrayOfInt5[k >>> 24];
    n = arrayOfInt3[i2 >>> 16 & 0xFF];
    i = arrayOfInt4[j >>> 8 & 0xFF];
    m = arrayOfInt1[i1 & 0xFF];
    m = arrayOfInt2[paramInt1 + 28] ^ i3 ^ n ^ i ^ m;
    n = arrayOfInt5[i1 >>> 24] ^ arrayOfInt3[k >>> 16 & 0xFF] ^ arrayOfInt4[i2 >>> 8 & 0xFF] ^ arrayOfInt1[j & 0xFF] ^ arrayOfInt2[paramInt1 + 29];
    i = arrayOfInt5[j >>> 24] ^ arrayOfInt3[i1 >>> 16 & 0xFF] ^ arrayOfInt4[k >>> 8 & 0xFF] ^ arrayOfInt1[i2 & 0xFF] ^ arrayOfInt2[paramInt1 + 30];
    i2 = arrayOfInt5[i2 >>> 24] ^ arrayOfInt3[j >>> 16 & 0xFF] ^ arrayOfInt4[i1 >>> 8 & 0xFF] ^ arrayOfInt1[k & 0xFF] ^ arrayOfInt2[paramInt1 + 31];
    k = arrayOfInt5[m >>> 24];
    i1 = arrayOfInt3[i2 >>> 16 & 0xFF];
    i3 = arrayOfInt4[i >>> 8 & 0xFF];
    j = arrayOfInt1[n & 0xFF];
    i1 = arrayOfInt2[paramInt1 + 32] ^ k ^ i1 ^ i3 ^ j;
    k = arrayOfInt5[n >>> 24] ^ arrayOfInt3[m >>> 16 & 0xFF] ^ arrayOfInt4[i2 >>> 8 & 0xFF] ^ arrayOfInt1[i & 0xFF] ^ arrayOfInt2[paramInt1 + 33];
    j = arrayOfInt5[i >>> 24] ^ arrayOfInt3[n >>> 16 & 0xFF] ^ arrayOfInt4[m >>> 8 & 0xFF] ^ arrayOfInt1[i2 & 0xFF] ^ arrayOfInt2[paramInt1 + 34];
    paramInt1 = arrayOfInt5[i2 >>> 24] ^ arrayOfInt3[i >>> 16 & 0xFF] ^ arrayOfInt4[n >>> 8 & 0xFF] ^ arrayOfInt1[m & 0xFF] ^ arrayOfInt2[paramInt1 + 35];
    i = arrayOfInt2[0];
    byte[] arrayOfByte = k;
    paramArrayOfbyte2[paramInt2] = (byte)(arrayOfByte[i1 >>> 24] ^ i >>> 24);
    paramArrayOfbyte2[paramInt2 + 1] = (byte)(arrayOfByte[paramInt1 >>> 16 & 0xFF] ^ i >>> 16);
    paramArrayOfbyte2[paramInt2 + 2] = (byte)(arrayOfByte[j >>> 8 & 0xFF] ^ i >>> 8);
    paramArrayOfbyte2[paramInt2 + 3] = (byte)(i ^ arrayOfByte[k & 0xFF]);
    i = arrayOfInt2[1];
    paramArrayOfbyte2[paramInt2 + 4] = (byte)(arrayOfByte[k >>> 24] ^ i >>> 24);
    paramArrayOfbyte2[paramInt2 + 5] = (byte)(arrayOfByte[i1 >>> 16 & 0xFF] ^ i >>> 16);
    paramArrayOfbyte2[paramInt2 + 6] = (byte)(arrayOfByte[paramInt1 >>> 8 & 0xFF] ^ i >>> 8);
    paramArrayOfbyte2[paramInt2 + 7] = (byte)(i ^ arrayOfByte[j & 0xFF]);
    i = arrayOfInt2[2];
    paramArrayOfbyte2[paramInt2 + 8] = (byte)(arrayOfByte[j >>> 24] ^ i >>> 24);
    paramArrayOfbyte2[paramInt2 + 9] = (byte)(arrayOfByte[k >>> 16 & 0xFF] ^ i >>> 16);
    paramArrayOfbyte2[paramInt2 + 10] = (byte)(arrayOfByte[i1 >>> 8 & 0xFF] ^ i >>> 8);
    paramArrayOfbyte2[paramInt2 + 11] = (byte)(i ^ arrayOfByte[paramInt1 & 0xFF]);
    i = arrayOfInt2[3];
    paramArrayOfbyte2[paramInt2 + 12] = (byte)(arrayOfByte[paramInt1 >>> 24] ^ i >>> 24);
    paramArrayOfbyte2[paramInt2 + 13] = (byte)(arrayOfByte[j >>> 16 & 0xFF] ^ i >>> 16);
    paramArrayOfbyte2[paramInt2 + 14] = (byte)(arrayOfByte[k >>> 8 & 0xFF] ^ i >>> 8);
    paramArrayOfbyte2[paramInt2 + 15] = (byte)(arrayOfByte[i1 & 0xFF] ^ i);
  }
  
  void b(byte[] paramArrayOfbyte1, int paramInt1, byte[] paramArrayOfbyte2, int paramInt2) {
    byte b1 = paramArrayOfbyte1[paramInt1];
    byte b3 = paramArrayOfbyte1[paramInt1 + 1];
    byte b4 = paramArrayOfbyte1[paramInt1 + 2];
    byte b2 = paramArrayOfbyte1[paramInt1 + 3];
    int[] arrayOfInt = this.f;
    int k = ((b3 & 0xFF) << 16 | b1 << 24 | (b4 & 0xFF) << 8 | b2 & 0xFF) ^ arrayOfInt[0];
    int j = (paramArrayOfbyte1[paramInt1 + 4] << 24 | (paramArrayOfbyte1[paramInt1 + 5] & 0xFF) << 16 | (paramArrayOfbyte1[paramInt1 + 6] & 0xFF) << 8 | paramArrayOfbyte1[paramInt1 + 7] & 0xFF) ^ arrayOfInt[1];
    b1 = paramArrayOfbyte1[paramInt1 + 8];
    int i = ((paramArrayOfbyte1[paramInt1 + 9] & 0xFF) << 16 | b1 << 24 | (paramArrayOfbyte1[paramInt1 + 10] & 0xFF) << 8 | paramArrayOfbyte1[paramInt1 + 11] & 0xFF) ^ arrayOfInt[2];
    byte b5 = paramArrayOfbyte1[paramInt1 + 12];
    b4 = paramArrayOfbyte1[paramInt1 + 13];
    byte b6 = paramArrayOfbyte1[paramInt1 + 14];
    paramInt1 = paramArrayOfbyte1[paramInt1 + 15];
    int m = arrayOfInt[3] ^ ((b4 & 0xFF) << 16 | b5 << 24 | (b6 & 0xFF) << 8 | paramInt1 & 0xFF);
    paramInt1 = 4;
    while (true) {
      int n = paramInt1;
      if (n < this.g) {
        arrayOfInt = l;
        int i6 = arrayOfInt[k >>> 24];
        int[] arrayOfInt4 = m;
        int i8 = arrayOfInt4[j >>> 16 & 0xFF];
        int[] arrayOfInt3 = n;
        int i7 = arrayOfInt3[i >>> 8 & 0xFF];
        int[] arrayOfInt2 = o;
        int i10 = arrayOfInt2[m & 0xFF];
        int[] arrayOfInt1 = this.f;
        int i9 = arrayOfInt1[n];
        int i1 = arrayOfInt[j >>> 24];
        int i3 = arrayOfInt4[i >>> 16 & 0xFF];
        int i2 = arrayOfInt3[m >>> 8 & 0xFF];
        int i5 = arrayOfInt2[k & 0xFF];
        int i4 = arrayOfInt1[n + 1];
        int i12 = arrayOfInt[i >>> 24];
        int i13 = arrayOfInt4[m >>> 16 & 0xFF];
        int i15 = arrayOfInt3[k >>> 8 & 0xFF];
        int i14 = arrayOfInt2[j & 0xFF];
        int i11 = arrayOfInt1[n + 2];
        m = arrayOfInt[m >>> 24];
        k = arrayOfInt4[k >>> 16 & 0xFF];
        j = arrayOfInt3[j >>> 8 & 0xFF];
        i = arrayOfInt2[i & 0xFF];
        paramInt1 = n + 4;
        m = arrayOfInt1[n + 3] ^ k ^ m ^ j ^ i;
        i = i13 ^ i12 ^ i15 ^ i14 ^ i11;
        k = i6 ^ i8 ^ i7 ^ i10 ^ i9;
        j = i4 ^ i1 ^ i3 ^ i2 ^ i5;
        continue;
      } 
      arrayOfInt = this.f;
      paramInt1 = arrayOfInt[n];
      paramArrayOfbyte1 = j;
      paramArrayOfbyte2[paramInt2] = (byte)(paramArrayOfbyte1[k >>> 24] ^ paramInt1 >>> 24);
      paramArrayOfbyte2[paramInt2 + 1] = (byte)(paramArrayOfbyte1[j >>> 16 & 0xFF] ^ paramInt1 >>> 16);
      paramArrayOfbyte2[paramInt2 + 2] = (byte)(paramArrayOfbyte1[i >>> 8 & 0xFF] ^ paramInt1 >>> 8);
      paramArrayOfbyte2[paramInt2 + 3] = (byte)(paramInt1 ^ paramArrayOfbyte1[m & 0xFF]);
      paramInt1 = arrayOfInt[n + 1];
      paramArrayOfbyte2[paramInt2 + 4] = (byte)(paramArrayOfbyte1[j >>> 24] ^ paramInt1 >>> 24);
      paramArrayOfbyte2[paramInt2 + 5] = (byte)(paramArrayOfbyte1[i >>> 16 & 0xFF] ^ paramInt1 >>> 16);
      paramArrayOfbyte2[paramInt2 + 6] = (byte)(paramArrayOfbyte1[m >>> 8 & 0xFF] ^ paramInt1 >>> 8);
      paramArrayOfbyte2[paramInt2 + 7] = (byte)(paramInt1 ^ paramArrayOfbyte1[k & 0xFF]);
      paramInt1 = arrayOfInt[n + 2];
      paramArrayOfbyte2[paramInt2 + 8] = (byte)(paramArrayOfbyte1[i >>> 24] ^ paramInt1 >>> 24);
      paramArrayOfbyte2[paramInt2 + 9] = (byte)(paramArrayOfbyte1[m >>> 16 & 0xFF] ^ paramInt1 >>> 16);
      paramArrayOfbyte2[paramInt2 + 10] = (byte)(paramArrayOfbyte1[k >>> 8 & 0xFF] ^ paramInt1 >>> 8);
      paramArrayOfbyte2[paramInt2 + 11] = (byte)(paramInt1 ^ paramArrayOfbyte1[j & 0xFF]);
      paramInt1 = arrayOfInt[n + 3];
      paramArrayOfbyte2[paramInt2 + 12] = (byte)(paramArrayOfbyte1[m >>> 24] ^ paramInt1 >>> 24);
      paramArrayOfbyte2[paramInt2 + 13] = (byte)(paramArrayOfbyte1[k >>> 16 & 0xFF] ^ paramInt1 >>> 16);
      paramArrayOfbyte2[paramInt2 + 14] = (byte)(paramArrayOfbyte1[j >>> 8 & 0xFF] ^ paramInt1 >>> 8);
      paramArrayOfbyte2[paramInt2 + 15] = (byte)(paramArrayOfbyte1[i & 0xFF] ^ paramInt1);
      return;
    } 
  }
  
  static {
    int[] arrayOfInt = new int[256];
    h = arrayOfInt;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\bbalbscesium\k\a\b.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */