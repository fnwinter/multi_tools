package com.google.zxing.qrcode.encoder;

final class MaskUtil {
  private static final int N1 = 3;
  
  private static final int N2 = 3;
  
  private static final int N3 = 40;
  
  private static final int N4 = 10;
  
  static int applyMaskPenaltyRule1(ByteMatrix paramByteMatrix) {
    return applyMaskPenaltyRule1Internal(paramByteMatrix, true) + applyMaskPenaltyRule1Internal(paramByteMatrix, false);
  }
  
  private static int applyMaskPenaltyRule1Internal(ByteMatrix paramByteMatrix, boolean paramBoolean) {
    int j;
    int k;
    if (paramBoolean) {
      j = paramByteMatrix.getHeight();
    } else {
      j = paramByteMatrix.getWidth();
    } 
    if (paramBoolean) {
      k = paramByteMatrix.getWidth();
    } else {
      k = paramByteMatrix.getHeight();
    } 
    byte[][] arrayOfByte = paramByteMatrix.getArray();
    byte b = 0;
    int i;
    for (i = 0; b < j; i = m) {
      int m = -1;
      byte b1 = 0;
      int n;
      for (n = 0; b1 < k; n = i1) {
        int i1;
        if (paramBoolean) {
          i1 = arrayOfByte[b][b1];
        } else {
          i1 = arrayOfByte[b1][b];
        } 
        if (i1 == m) {
          i1 = n + 1;
          n = m;
        } else {
          m = i;
          if (n >= 5)
            m = i + n - 2; 
          i = 1;
          n = i1;
          i1 = i;
          i = m;
        } 
        b1++;
        m = n;
      } 
      m = i;
      if (n >= 5)
        m = i + n - 2; 
      b++;
    } 
    return i;
  }
  
  static int applyMaskPenaltyRule2(ByteMatrix paramByteMatrix) {
    byte[][] arrayOfByte = paramByteMatrix.getArray();
    int k = paramByteMatrix.getWidth();
    int j = paramByteMatrix.getHeight();
    byte b = 0;
    int i = 0;
    while (b < j - 1) {
      byte[] arrayOfByte1 = arrayOfByte[b];
      int m = 0;
      while (m < k - 1) {
        byte b1 = arrayOfByte1[m];
        int i1 = m + 1;
        int n = i;
        if (b1 == arrayOfByte1[i1]) {
          byte[] arrayOfByte2 = arrayOfByte[b + 1];
          n = i;
          if (b1 == arrayOfByte2[m]) {
            n = i;
            if (b1 == arrayOfByte2[i1])
              n = i + 1; 
          } 
        } 
        m = i1;
        i = n;
      } 
      b++;
    } 
    return i * 3;
  }
  
  static int applyMaskPenaltyRule3(ByteMatrix paramByteMatrix) {
    byte[][] arrayOfByte = paramByteMatrix.getArray();
    int j = paramByteMatrix.getWidth();
    int i = paramByteMatrix.getHeight();
    byte b2 = 0;
    byte b1 = 0;
    while (b2 < i) {
      byte b = 0;
      while (true)
        b++; 
      continue;
      b2++;
    } 
    return b1 * 40;
  }
  
  static int applyMaskPenaltyRule4(ByteMatrix paramByteMatrix) {
    byte[][] arrayOfByte = paramByteMatrix.getArray();
    int m = paramByteMatrix.getWidth();
    int k = paramByteMatrix.getHeight();
    int i = 0;
    int j = 0;
    while (i < k) {
      byte[] arrayOfByte1 = arrayOfByte[i];
      byte b = 0;
      while (b < m) {
        int n = j;
        if (arrayOfByte1[b] == 1)
          n = j + 1; 
        b++;
        j = n;
      } 
      i++;
    } 
    i = paramByteMatrix.getHeight() * paramByteMatrix.getWidth();
    return Math.abs(j * 2 - i) * 10 / i * 10;
  }
  
  static boolean getDataMaskBit(int paramInt1, int paramInt2, int paramInt3) {
    boolean bool = true;
    int i = paramInt2;
    int k = paramInt3;
    int j = paramInt3;
    switch (paramInt1) {
      default:
        throw new IllegalArgumentException("Invalid mask pattern: " + paramInt1);
      case 7:
        paramInt1 = paramInt3 * paramInt2 % 3 + (paramInt3 + paramInt2 & 0x1);
        paramInt1 &= 0x1;
        break;
      case 6:
        paramInt1 = paramInt3 * paramInt2;
        paramInt1 = (paramInt1 & 0x1) + paramInt1 % 3;
        paramInt1 &= 0x1;
        break;
      case 5:
        paramInt1 = paramInt3 * paramInt2;
        paramInt1 = (paramInt1 & 0x1) + paramInt1 % 3;
        break;
      case 4:
        k = paramInt3 / 2;
        i = paramInt2 / 3;
      case 3:
        paramInt1 = (paramInt3 + paramInt2) % 3;
        break;
      case 2:
        paramInt1 = paramInt2 % 3;
        break;
      case 0:
        j = k + i;
      case 1:
        paramInt1 = j & 0x1;
        break;
    } 
    if (paramInt1 != 0)
      bool = false; 
    return bool;
  }
  
  private static boolean isWhiteHorizontal(byte[] paramArrayOfbyte, int paramInt1, int paramInt2) {
    if (paramInt1 < 0 || paramArrayOfbyte.length < paramInt2)
      return false; 
    while (paramInt1 < paramInt2) {
      if (paramArrayOfbyte[paramInt1] == 1)
        return false; 
      paramInt1++;
    } 
    return true;
  }
  
  private static boolean isWhiteVertical(byte[][] paramArrayOfbyte, int paramInt1, int paramInt2, int paramInt3) {
    if (paramInt2 < 0 || paramArrayOfbyte.length < paramInt3)
      return false; 
    while (paramInt2 < paramInt3) {
      if (paramArrayOfbyte[paramInt2][paramInt1] == 1)
        return false; 
      paramInt2++;
    } 
    return true;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\qrcode\encoder\MaskUtil.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */