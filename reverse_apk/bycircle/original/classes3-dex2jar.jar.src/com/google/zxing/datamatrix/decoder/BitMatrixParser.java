package com.google.zxing.datamatrix.decoder;

import com.google.zxing.FormatException;
import com.google.zxing.common.BitMatrix;

final class BitMatrixParser {
  private final BitMatrix mappingBitMatrix;
  
  private final BitMatrix readMappingMatrix;
  
  private final Version version;
  
  BitMatrixParser(BitMatrix paramBitMatrix) throws FormatException {
    int i = paramBitMatrix.getHeight();
    if (i >= 8 && i <= 144 && (i & 0x1) == 0) {
      this.version = readVersion(paramBitMatrix);
      paramBitMatrix = extractDataRegion(paramBitMatrix);
      this.mappingBitMatrix = paramBitMatrix;
      this.readMappingMatrix = new BitMatrix(paramBitMatrix.getWidth(), paramBitMatrix.getHeight());
      return;
    } 
    throw FormatException.getFormatInstance();
  }
  
  private BitMatrix extractDataRegion(BitMatrix paramBitMatrix) {
    int j = this.version.getSymbolSizeRows();
    int i = this.version.getSymbolSizeColumns();
    if (paramBitMatrix.getHeight() == j) {
      int m = this.version.getDataRegionSizeRows();
      int k = this.version.getDataRegionSizeColumns();
      int n = j / m;
      int i1 = i / k;
      BitMatrix bitMatrix = new BitMatrix(i1 * k, n * m);
      for (i = 0; i < n; i++) {
        for (j = 0; j < i1; j++) {
          for (byte b = 0; b < m; b++) {
            for (byte b1 = 0; b1 < k; b1++) {
              if (paramBitMatrix.get((k + 2) * j + 1 + b1, (m + 2) * i + 1 + b))
                bitMatrix.set(j * k + b1, i * m + b); 
            } 
          } 
        } 
      } 
      return bitMatrix;
    } 
    throw new IllegalArgumentException("Dimension of bitMatrix must match the version size");
  }
  
  private int readCorner1(int paramInt1, int paramInt2) {
    int k = paramInt1 - 1;
    int j = readModule(k, 0, paramInt1, paramInt2) << 1;
    int i = j;
    if (readModule(k, 1, paramInt1, paramInt2))
      i = j | 0x1; 
    j = i << 1;
    i = j;
    if (readModule(k, 2, paramInt1, paramInt2))
      i = j | 0x1; 
    j = i << 1;
    i = j;
    if (readModule(0, paramInt2 - 2, paramInt1, paramInt2))
      i = j | 0x1; 
    j = i << 1;
    k = paramInt2 - 1;
    i = j;
    if (readModule(0, k, paramInt1, paramInt2))
      i = j | 0x1; 
    j = i << 1;
    i = j;
    if (readModule(1, k, paramInt1, paramInt2))
      i = j | 0x1; 
    j = i << 1;
    i = j;
    if (readModule(2, k, paramInt1, paramInt2))
      i = j | 0x1; 
    j = i << 1;
    i = j;
    if (readModule(3, k, paramInt1, paramInt2))
      i = j | 0x1; 
    return i;
  }
  
  private int readCorner2(int paramInt1, int paramInt2) {
    int j = readModule(paramInt1 - 3, 0, paramInt1, paramInt2) << 1;
    int i = j;
    if (readModule(paramInt1 - 2, 0, paramInt1, paramInt2))
      i = j | 0x1; 
    j = i << 1;
    i = j;
    if (readModule(paramInt1 - 1, 0, paramInt1, paramInt2))
      i = j | 0x1; 
    j = i << 1;
    i = j;
    if (readModule(0, paramInt2 - 4, paramInt1, paramInt2))
      i = j | 0x1; 
    j = i << 1;
    i = j;
    if (readModule(0, paramInt2 - 3, paramInt1, paramInt2))
      i = j | 0x1; 
    j = i << 1;
    i = j;
    if (readModule(0, paramInt2 - 2, paramInt1, paramInt2))
      i = j | 0x1; 
    j = i << 1;
    int k = paramInt2 - 1;
    i = j;
    if (readModule(0, k, paramInt1, paramInt2))
      i = j | 0x1; 
    j = i << 1;
    i = j;
    if (readModule(1, k, paramInt1, paramInt2))
      i = j | 0x1; 
    return i;
  }
  
  private int readCorner3(int paramInt1, int paramInt2) {
    int m = paramInt1 - 1;
    int j = readModule(m, 0, paramInt1, paramInt2) << 1;
    int k = paramInt2 - 1;
    int i = j;
    if (readModule(m, k, paramInt1, paramInt2))
      i = j | 0x1; 
    j = i << 1;
    m = paramInt2 - 3;
    i = j;
    if (readModule(0, m, paramInt1, paramInt2))
      i = j | 0x1; 
    j = i << 1;
    int n = paramInt2 - 2;
    i = j;
    if (readModule(0, n, paramInt1, paramInt2))
      i = j | 0x1; 
    j = i << 1;
    i = j;
    if (readModule(0, k, paramInt1, paramInt2))
      i = j | 0x1; 
    j = i << 1;
    i = j;
    if (readModule(1, m, paramInt1, paramInt2))
      i = j | 0x1; 
    j = i << 1;
    i = j;
    if (readModule(1, n, paramInt1, paramInt2))
      i = j | 0x1; 
    j = i << 1;
    i = j;
    if (readModule(1, k, paramInt1, paramInt2))
      i = j | 0x1; 
    return i;
  }
  
  private int readCorner4(int paramInt1, int paramInt2) {
    int j = readModule(paramInt1 - 3, 0, paramInt1, paramInt2) << 1;
    int i = j;
    if (readModule(paramInt1 - 2, 0, paramInt1, paramInt2))
      i = j | 0x1; 
    j = i << 1;
    i = j;
    if (readModule(paramInt1 - 1, 0, paramInt1, paramInt2))
      i = j | 0x1; 
    j = i << 1;
    i = j;
    if (readModule(0, paramInt2 - 2, paramInt1, paramInt2))
      i = j | 0x1; 
    j = i << 1;
    int k = paramInt2 - 1;
    i = j;
    if (readModule(0, k, paramInt1, paramInt2))
      i = j | 0x1; 
    j = i << 1;
    i = j;
    if (readModule(1, k, paramInt1, paramInt2))
      i = j | 0x1; 
    j = i << 1;
    i = j;
    if (readModule(2, k, paramInt1, paramInt2))
      i = j | 0x1; 
    j = i << 1;
    i = j;
    if (readModule(3, k, paramInt1, paramInt2))
      i = j | 0x1; 
    return i;
  }
  
  private boolean readModule(int paramInt1, int paramInt2, int paramInt3, int paramInt4) {
    int j = paramInt1;
    int i = paramInt2;
    if (paramInt1 < 0) {
      j = paramInt1 + paramInt3;
      i = paramInt2 + 4 - (paramInt3 + 4 & 0x7);
    } 
    paramInt1 = j;
    paramInt2 = i;
    if (i < 0) {
      paramInt2 = i + paramInt4;
      paramInt1 = j + 4 - (paramInt4 + 4 & 0x7);
    } 
    paramInt4 = paramInt1;
    if (paramInt1 >= paramInt3)
      paramInt4 = paramInt1 - paramInt3; 
    this.readMappingMatrix.set(paramInt2, paramInt4);
    return this.mappingBitMatrix.get(paramInt2, paramInt4);
  }
  
  private int readUtah(int paramInt1, int paramInt2, int paramInt3, int paramInt4) {
    int n = paramInt1 - 2;
    int m = paramInt2 - 2;
    int j = readModule(n, m, paramInt3, paramInt4) << 1;
    int k = paramInt2 - 1;
    int i = j;
    if (readModule(n, k, paramInt3, paramInt4))
      i = j | 0x1; 
    j = i << 1;
    n = paramInt1 - 1;
    i = j;
    if (readModule(n, m, paramInt3, paramInt4))
      i = j | 0x1; 
    j = i << 1;
    i = j;
    if (readModule(n, k, paramInt3, paramInt4))
      i = j | 0x1; 
    j = i << 1;
    i = j;
    if (readModule(n, paramInt2, paramInt3, paramInt4))
      i = j | 0x1; 
    j = i << 1;
    i = j;
    if (readModule(paramInt1, m, paramInt3, paramInt4))
      i = j | 0x1; 
    j = i << 1;
    i = j;
    if (readModule(paramInt1, k, paramInt3, paramInt4))
      i = j | 0x1; 
    j = i << 1;
    i = j;
    if (readModule(paramInt1, paramInt2, paramInt3, paramInt4))
      i = j | 0x1; 
    return i;
  }
  
  private static Version readVersion(BitMatrix paramBitMatrix) throws FormatException {
    return Version.getVersionForDimensions(paramBitMatrix.getHeight(), paramBitMatrix.getWidth());
  }
  
  Version getVersion() {
    return this.version;
  }
  
  byte[] readCodewords() throws FormatException {
    Object object1;
    Object object2;
    Object object3;
    Object object4;
    Object object5;
    byte[] arrayOfByte = new byte[this.version.getTotalCodewords()];
    int i4 = this.mappingBitMatrix.getHeight();
    int i3 = this.mappingBitMatrix.getWidth();
    int m = 0;
    boolean bool = false;
    int k = 0;
    int i = k;
    int j = i;
    int n = j;
    byte b = 4;
    int i1 = j;
    int i2 = i;
    while (true) {
      int i6;
      if (object1 == i4 && m == 0 && object5 == null) {
        arrayOfByte[k] = (byte)readCorner1(i4, i3);
        i6 = object1 - 2;
        i = m + 2;
        j = k + 1;
        boolean bool1 = true;
        Object object11 = object4;
        Object object12 = object3;
        Object object13 = object2;
        continue;
      } 
      i = i4 - 2;
      if (object1 == i && m == 0 && (i3 & 0x3) != 0 && object4 == null) {
        arrayOfByte[k] = (byte)readCorner2(i4, i3);
        i6 = object1 - 2;
        i = m + 2;
        j = k + 1;
        boolean bool1 = true;
        object7 = object5;
        Object object11 = object3;
        Object object12 = object2;
        continue;
      } 
      if (object1 == i4 + 4 && m == 2 && (i3 & 0x7) == 0 && object3 == null) {
        arrayOfByte[k] = (byte)readCorner3(i4, i3);
        i6 = object1 - 2;
        i = m + 2;
        j = k + 1;
        boolean bool1 = true;
        object7 = object5;
        Object object11 = object4;
        Object object12 = object2;
        continue;
      } 
      j = m;
      int i7 = k;
      Object object6 = object1;
      if (object1 == i) {
        j = m;
        i7 = k;
        object6 = object1;
        if (m == 0) {
          j = m;
          i7 = k;
          object6 = object1;
          if ((i3 & 0x7) == 4) {
            j = m;
            i7 = k;
            object6 = object1;
            if (object2 == null) {
              arrayOfByte[k] = (byte)readCorner4(i4, i3);
              i6 = object1 - 2;
              i = m + 2;
              j = k + 1;
              boolean bool1 = true;
              object7 = object5;
              Object object11 = object4;
              Object object12 = object3;
              continue;
            } 
          } 
        } 
      } 
      while (true) {
        Object object = object7;
        if (i6 < i4) {
          object = object7;
          if (j >= 0) {
            object = object7;
            if (!this.readMappingMatrix.get(j, i6)) {
              arrayOfByte[object7] = (byte)readUtah(i6, j, i4, i3);
              i5 = object7 + 1;
            } 
          } 
        } 
        int i8 = i6 - 2;
        k = j + 2;
        if (i8 < 0 || k >= i3)
          break; 
        i6 = i8;
        j = k;
        int i9 = i5;
      } 
      i6--;
      j += 5;
      k = i5;
      int i5 = j;
      while (true) {
        j = k;
        if (i6 >= 0) {
          j = k;
          if (i5 < i3) {
            j = k;
            if (!this.readMappingMatrix.get(i5, i6)) {
              arrayOfByte[k] = (byte)readUtah(i6, i5, i4, i3);
              j = k + 1;
            } 
          } 
        } 
        int i8 = i6 + 2;
        k = i5 - 2;
        if (i8 >= i4 || k < 0)
          break; 
        i6 = i8;
        i5 = k;
        k = j;
      } 
      i6 += 5;
      i5--;
      Object object10 = object2;
      Object object9 = object3;
      Object object8 = object4;
      Object object7 = object5;
      continue;
      m = i;
      object5 = SYNTHETIC_LOCAL_VARIABLE_11;
      k = j;
      object4 = SYNTHETIC_LOCAL_VARIABLE_12;
      object3 = SYNTHETIC_LOCAL_VARIABLE_13;
      object2 = SYNTHETIC_LOCAL_VARIABLE_14;
      object1 = SYNTHETIC_LOCAL_VARIABLE_3;
      if (SYNTHETIC_LOCAL_VARIABLE_3 >= i4) {
        m = i;
        object5 = SYNTHETIC_LOCAL_VARIABLE_11;
        k = j;
        object4 = SYNTHETIC_LOCAL_VARIABLE_12;
        object3 = SYNTHETIC_LOCAL_VARIABLE_13;
        object2 = SYNTHETIC_LOCAL_VARIABLE_14;
        object1 = SYNTHETIC_LOCAL_VARIABLE_3;
        if (i >= i3) {
          if (j == this.version.getTotalCodewords())
            return arrayOfByte; 
          throw FormatException.getFormatInstance();
        } 
      } 
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\datamatrix\decoder\BitMatrixParser.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */