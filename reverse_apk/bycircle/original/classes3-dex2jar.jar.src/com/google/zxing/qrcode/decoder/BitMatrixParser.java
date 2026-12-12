package com.google.zxing.qrcode.decoder;

import com.google.zxing.FormatException;
import com.google.zxing.common.BitMatrix;

final class BitMatrixParser {
  private final BitMatrix bitMatrix;
  
  private boolean mirror;
  
  private FormatInformation parsedFormatInfo;
  
  private Version parsedVersion;
  
  BitMatrixParser(BitMatrix paramBitMatrix) throws FormatException {
    int i = paramBitMatrix.getHeight();
    if (i >= 21 && (i & 0x3) == 1) {
      this.bitMatrix = paramBitMatrix;
      return;
    } 
    throw FormatException.getFormatInstance();
  }
  
  private int copyBit(int paramInt1, int paramInt2, int paramInt3) {
    boolean bool;
    if (this.mirror) {
      bool = this.bitMatrix.get(paramInt2, paramInt1);
    } else {
      bool = this.bitMatrix.get(paramInt1, paramInt2);
    } 
    if (bool) {
      paramInt1 = paramInt3 << 1 | 0x1;
    } else {
      paramInt1 = paramInt3 << 1;
    } 
    return paramInt1;
  }
  
  void mirror() {
    for (int i = 0; i < this.bitMatrix.getWidth(); i = j) {
      int j = i + 1;
      for (int k = j; k < this.bitMatrix.getHeight(); k++) {
        if (this.bitMatrix.get(i, k) != this.bitMatrix.get(k, i)) {
          this.bitMatrix.flip(k, i);
          this.bitMatrix.flip(i, k);
        } 
      } 
    } 
  }
  
  byte[] readCodewords() throws FormatException {
    FormatInformation formatInformation = readFormatInformation();
    Version version = readVersion();
    DataMask dataMask = DataMask.values()[formatInformation.getDataMask()];
    int i2 = this.bitMatrix.getHeight();
    dataMask.unmaskBitMatrix(this.bitMatrix, i2);
    BitMatrix bitMatrix = version.buildFunctionPattern();
    byte[] arrayOfByte = new byte[version.getTotalCodewords()];
    int i1 = i2 - 1;
    int m = 1;
    int i = i1;
    int n = 0;
    int j = 0;
    int k = 0;
    while (i > 0) {
      int i3 = i;
      if (i == 6)
        i3 = i - 1; 
      i = 0;
      while (i < i2) {
        int i4;
        if (m) {
          i4 = i1 - i;
        } else {
          i4 = i;
        } 
        byte b = 0;
        int i5 = j;
        while (b < 2) {
          int i8 = i3 - b;
          int i7 = n;
          int i6 = i5;
          j = k;
          if (!bitMatrix.get(i8, i4)) {
            i5++;
            j = k << 1;
            k = j;
            if (this.bitMatrix.get(i8, i4))
              k = j | 0x1; 
            i7 = n;
            i6 = i5;
            j = k;
            if (i5 == 8) {
              arrayOfByte[n] = (byte)k;
              i7 = n + 1;
              i6 = 0;
              j = 0;
            } 
          } 
          b++;
          n = i7;
          i5 = i6;
          k = j;
        } 
        i++;
        j = i5;
      } 
      m ^= 0x1;
      i = i3 - 2;
    } 
    if (n == version.getTotalCodewords())
      return arrayOfByte; 
    throw FormatException.getFormatInstance();
  }
  
  FormatInformation readFormatInformation() throws FormatException {
    FormatInformation formatInformation = this.parsedFormatInfo;
    if (formatInformation != null)
      return formatInformation; 
    boolean bool = false;
    int j = 0;
    int i = 0;
    while (j < 6) {
      i = copyBit(j, 8, i);
      j++;
    } 
    j = copyBit(8, 7, copyBit(8, 8, copyBit(7, 8, i)));
    for (i = 5; i >= 0; i--)
      j = copyBit(8, i, j); 
    int m = this.bitMatrix.getHeight();
    int k = m - 1;
    i = bool;
    while (k >= m - 7) {
      i = copyBit(8, k, i);
      k--;
    } 
    for (k = m - 8; k < m; k++)
      i = copyBit(k, 8, i); 
    formatInformation = FormatInformation.decodeFormatInformation(j, i);
    this.parsedFormatInfo = formatInformation;
    if (formatInformation != null)
      return formatInformation; 
    throw FormatException.getFormatInstance();
  }
  
  Version readVersion() throws FormatException {
    Version version = this.parsedVersion;
    if (version != null)
      return version; 
    int m = this.bitMatrix.getHeight();
    int i = (m - 17) / 4;
    if (i <= 6)
      return Version.getVersionForNumber(i); 
    int n = m - 11;
    byte b1 = 5;
    byte b2 = 0;
    i = 5;
    int k = 0;
    while (i >= 0) {
      for (int i1 = m - 9; i1 >= n; i1--)
        k = copyBit(i1, i, k); 
      i--;
    } 
    version = Version.decodeVersionInformation(k);
    i = b1;
    int j = b2;
    if (version != null) {
      i = b1;
      j = b2;
      if (version.getDimensionForVersion() == m) {
        this.parsedVersion = version;
        return version;
      } 
    } 
    while (i >= 0) {
      for (k = m - 9; k >= n; k--)
        j = copyBit(i, k, j); 
      i--;
    } 
    version = Version.decodeVersionInformation(j);
    if (version != null && version.getDimensionForVersion() == m) {
      this.parsedVersion = version;
      return version;
    } 
    throw FormatException.getFormatInstance();
  }
  
  void remask() {
    if (this.parsedFormatInfo == null)
      return; 
    DataMask dataMask = DataMask.values()[this.parsedFormatInfo.getDataMask()];
    int i = this.bitMatrix.getHeight();
    dataMask.unmaskBitMatrix(this.bitMatrix, i);
  }
  
  void setMirror(boolean paramBoolean) {
    this.parsedVersion = null;
    this.parsedFormatInfo = null;
    this.mirror = paramBoolean;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\qrcode\decoder\BitMatrixParser.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */