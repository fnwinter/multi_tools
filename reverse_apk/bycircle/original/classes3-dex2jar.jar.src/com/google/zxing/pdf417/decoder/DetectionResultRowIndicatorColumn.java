package com.google.zxing.pdf417.decoder;

import com.google.zxing.ResultPoint;

final class DetectionResultRowIndicatorColumn extends DetectionResultColumn {
  private final boolean isLeft;
  
  DetectionResultRowIndicatorColumn(BoundingBox paramBoundingBox, boolean paramBoolean) {
    super(paramBoundingBox);
    this.isLeft = paramBoolean;
  }
  
  private void adjustIncompleteIndicatorColumnRowNumbers(BarcodeMetadata paramBarcodeMetadata) {
    ResultPoint resultPoint1;
    ResultPoint resultPoint2;
    BoundingBox boundingBox = getBoundingBox();
    if (this.isLeft) {
      resultPoint1 = boundingBox.getTopLeft();
    } else {
      resultPoint1 = boundingBox.getTopRight();
    } 
    if (this.isLeft) {
      resultPoint2 = boundingBox.getBottomLeft();
    } else {
      resultPoint2 = resultPoint2.getBottomRight();
    } 
    int k = imageRowToCodewordIndex((int)resultPoint1.getY());
    int n = imageRowToCodewordIndex((int)resultPoint2.getY());
    Codeword[] arrayOfCodeword = getCodewords();
    int m = -1;
    int j = 0;
    int i = 1;
    while (true) {
      if (k < n) {
        Codeword codeword = arrayOfCodeword[k];
        if (codeword != null) {
          codeword.setRowNumberAsRowIndicatorColumn();
          int i1 = codeword.getRowNumber() - m;
          if (i1 == 0) {
            j++;
          } else {
            if (i1 == 1) {
              i = Math.max(i, j);
              j = codeword.getRowNumber();
            } else {
              if (codeword.getRowNumber() >= paramBarcodeMetadata.getRowCount()) {
                arrayOfCodeword[k] = null;
              } else {
                j = codeword.getRowNumber();
                i1 = 1;
                m = j;
                j = i1;
              } 
              k++;
            } 
            i1 = 1;
            m = j;
            j = i1;
          } 
        } 
      } else {
        break;
      } 
      k++;
    } 
  }
  
  private void removeIncorrectCodewords(Codeword[] paramArrayOfCodeword, BarcodeMetadata paramBarcodeMetadata) {
    for (byte b = 0; b < paramArrayOfCodeword.length; b++) {
      Codeword codeword = paramArrayOfCodeword[b];
      if (codeword != null) {
        int j = codeword.getValue() % 30;
        int i = codeword.getRowNumber();
        if (i > paramBarcodeMetadata.getRowCount()) {
          paramArrayOfCodeword[b] = null;
        } else {
          int k = i;
          if (!this.isLeft)
            k = i + 2; 
          k %= 3;
          if (k != 0) {
            if (k != 1) {
              if (k == 2 && j + 1 != paramBarcodeMetadata.getColumnCount())
                paramArrayOfCodeword[b] = null; 
            } else if (j / 3 != paramBarcodeMetadata.getErrorCorrectionLevel() || j % 3 != paramBarcodeMetadata.getRowCountLowerPart()) {
              paramArrayOfCodeword[b] = null;
            } 
          } else if (j * 3 + 1 != paramBarcodeMetadata.getRowCountUpperPart()) {
            paramArrayOfCodeword[b] = null;
          } 
        } 
      } 
    } 
  }
  
  private void setRowNumbers() {
    for (Codeword codeword : getCodewords()) {
      if (codeword != null)
        codeword.setRowNumberAsRowIndicatorColumn(); 
    } 
  }
  
  void adjustCompleteIndicatorColumnRowNumbers(BarcodeMetadata paramBarcodeMetadata) {
    ResultPoint resultPoint1;
    ResultPoint resultPoint2;
    Codeword[] arrayOfCodeword = getCodewords();
    setRowNumbers();
    removeIncorrectCodewords(arrayOfCodeword, paramBarcodeMetadata);
    BoundingBox boundingBox = getBoundingBox();
    if (this.isLeft) {
      resultPoint1 = boundingBox.getTopLeft();
    } else {
      resultPoint1 = boundingBox.getTopRight();
    } 
    if (this.isLeft) {
      resultPoint2 = boundingBox.getBottomLeft();
    } else {
      resultPoint2 = resultPoint2.getBottomRight();
    } 
    int j = imageRowToCodewordIndex((int)resultPoint1.getY());
    int n = imageRowToCodewordIndex((int)resultPoint2.getY());
    int k = -1;
    int m = 0;
    int i = 1;
    while (true) {
      int i1;
      if (j < n) {
        Codeword codeword = arrayOfCodeword[j];
        if (codeword == null) {
          i1 = m;
        } else {
          i1 = codeword.getRowNumber() - k;
          if (i1 == 0) {
            i1 = m + 1;
          } else {
            if (i1 == 1) {
              i = Math.max(i, m);
              i1 = codeword.getRowNumber();
            } else {
              if (i1 < 0 || codeword.getRowNumber() >= paramBarcodeMetadata.getRowCount() || i1 > j) {
                arrayOfCodeword[j] = null;
                i1 = m;
              } else {
                int i2 = i1;
                if (i > 2)
                  i2 = i1 * (i - 2); 
                if (i2 >= j) {
                  i1 = 1;
                } else {
                  i1 = 0;
                } 
                for (byte b = 1; b <= i2 && i1 == 0; b++) {
                  if (arrayOfCodeword[j - b] != null) {
                    i1 = 1;
                  } else {
                    i1 = 0;
                  } 
                } 
                if (i1 != 0) {
                  arrayOfCodeword[j] = null;
                  i1 = m;
                } else {
                  i1 = codeword.getRowNumber();
                  m = 1;
                  k = i1;
                  i1 = m;
                } 
              } 
              j++;
              m = i1;
            } 
            m = 1;
            k = i1;
            i1 = m;
          } 
        } 
      } else {
        break;
      } 
      j++;
      m = i1;
    } 
  }
  
  BarcodeMetadata getBarcodeMetadata() {
    Codeword[] arrayOfCodeword = getCodewords();
    BarcodeValue barcodeValue2 = new BarcodeValue();
    BarcodeValue barcodeValue4 = new BarcodeValue();
    BarcodeValue barcodeValue3 = new BarcodeValue();
    BarcodeValue barcodeValue1 = new BarcodeValue();
    int i = arrayOfCodeword.length;
    for (byte b = 0; b < i; b++) {
      Codeword codeword = arrayOfCodeword[b];
      if (codeword != null) {
        codeword.setRowNumberAsRowIndicatorColumn();
        int m = codeword.getValue() % 30;
        int k = codeword.getRowNumber();
        int j = k;
        if (!this.isLeft)
          j = k + 2; 
        j %= 3;
        if (j != 0) {
          if (j != 1) {
            if (j == 2)
              barcodeValue2.setValue(m + 1); 
          } else {
            barcodeValue1.setValue(m / 3);
            barcodeValue3.setValue(m % 3);
          } 
        } else {
          barcodeValue4.setValue(m * 3 + 1);
        } 
      } 
    } 
    if ((barcodeValue2.getValue()).length == 0 || (barcodeValue4.getValue()).length == 0 || (barcodeValue3.getValue()).length == 0 || (barcodeValue1.getValue()).length == 0 || barcodeValue2.getValue()[0] < 1 || barcodeValue4.getValue()[0] + barcodeValue3.getValue()[0] < 3 || barcodeValue4.getValue()[0] + barcodeValue3.getValue()[0] > 90)
      return null; 
    BarcodeMetadata barcodeMetadata = new BarcodeMetadata(barcodeValue2.getValue()[0], barcodeValue4.getValue()[0], barcodeValue3.getValue()[0], barcodeValue1.getValue()[0]);
    removeIncorrectCodewords(arrayOfCodeword, barcodeMetadata);
    return barcodeMetadata;
  }
  
  int[] getRowHeights() {
    BarcodeMetadata barcodeMetadata = getBarcodeMetadata();
    if (barcodeMetadata == null)
      return null; 
    adjustIncompleteIndicatorColumnRowNumbers(barcodeMetadata);
    int i = barcodeMetadata.getRowCount();
    int[] arrayOfInt = new int[i];
    for (Codeword codeword : getCodewords()) {
      if (codeword != null) {
        int j = codeword.getRowNumber();
        if (j < i)
          arrayOfInt[j] = arrayOfInt[j] + 1; 
      } 
    } 
    return arrayOfInt;
  }
  
  boolean isLeft() {
    return this.isLeft;
  }
  
  public String toString() {
    return "IsLeft: " + this.isLeft + '\n' + super.toString();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\pdf417\decoder\DetectionResultRowIndicatorColumn.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */