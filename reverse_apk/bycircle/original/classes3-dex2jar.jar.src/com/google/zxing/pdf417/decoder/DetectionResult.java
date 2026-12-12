package com.google.zxing.pdf417.decoder;

import java.util.Formatter;

final class DetectionResult {
  private static final int ADJUST_ROW_NUMBER_SKIP = 2;
  
  private final int barcodeColumnCount;
  
  private final BarcodeMetadata barcodeMetadata;
  
  private BoundingBox boundingBox;
  
  private final DetectionResultColumn[] detectionResultColumns;
  
  DetectionResult(BarcodeMetadata paramBarcodeMetadata, BoundingBox paramBoundingBox) {
    this.barcodeMetadata = paramBarcodeMetadata;
    int i = paramBarcodeMetadata.getColumnCount();
    this.barcodeColumnCount = i;
    this.boundingBox = paramBoundingBox;
    this.detectionResultColumns = new DetectionResultColumn[i + 2];
  }
  
  private void adjustIndicatorColumnRowNumbers(DetectionResultColumn paramDetectionResultColumn) {
    if (paramDetectionResultColumn != null)
      ((DetectionResultRowIndicatorColumn)paramDetectionResultColumn).adjustCompleteIndicatorColumnRowNumbers(this.barcodeMetadata); 
  }
  
  private static boolean adjustRowNumber(Codeword paramCodeword1, Codeword paramCodeword2) {
    if (paramCodeword2 == null)
      return false; 
    if (paramCodeword2.hasValidRowNumber() && paramCodeword2.getBucket() == paramCodeword1.getBucket()) {
      paramCodeword1.setRowNumber(paramCodeword2.getRowNumber());
      return true;
    } 
    return false;
  }
  
  private static int adjustRowNumberIfValid(int paramInt1, int paramInt2, Codeword paramCodeword) {
    if (paramCodeword == null)
      return paramInt2; 
    int i = paramInt2;
    if (!paramCodeword.hasValidRowNumber())
      if (paramCodeword.isValidRowNumber(paramInt1)) {
        paramCodeword.setRowNumber(paramInt1);
        i = 0;
      } else {
        i = paramInt2 + 1;
      }  
    return i;
  }
  
  private int adjustRowNumbers() {
    int i = adjustRowNumbersByRow();
    if (i == 0)
      return 0; 
    for (byte b = 1; b < this.barcodeColumnCount + 1; b++) {
      Codeword[] arrayOfCodeword = this.detectionResultColumns[b].getCodewords();
      for (byte b1 = 0; b1 < arrayOfCodeword.length; b1++) {
        Codeword codeword = arrayOfCodeword[b1];
        if (codeword != null && !codeword.hasValidRowNumber())
          adjustRowNumbers(b, b1, arrayOfCodeword); 
      } 
    } 
    return i;
  }
  
  private void adjustRowNumbers(int paramInt1, int paramInt2, Codeword[] paramArrayOfCodeword) {
    Codeword[] arrayOfCodeword1;
    Codeword codeword = paramArrayOfCodeword[paramInt2];
    Codeword[] arrayOfCodeword2 = this.detectionResultColumns[paramInt1 - 1].getCodewords();
    DetectionResultColumn detectionResultColumn = this.detectionResultColumns[paramInt1 + 1];
    if (detectionResultColumn != null) {
      arrayOfCodeword1 = detectionResultColumn.getCodewords();
    } else {
      arrayOfCodeword1 = arrayOfCodeword2;
    } 
    Codeword[] arrayOfCodeword3 = new Codeword[14];
    arrayOfCodeword3[2] = arrayOfCodeword2[paramInt2];
    arrayOfCodeword3[3] = arrayOfCodeword1[paramInt2];
    boolean bool = false;
    if (paramInt2 > 0) {
      paramInt1 = paramInt2 - 1;
      arrayOfCodeword3[0] = paramArrayOfCodeword[paramInt1];
      arrayOfCodeword3[4] = arrayOfCodeword2[paramInt1];
      arrayOfCodeword3[5] = arrayOfCodeword1[paramInt1];
    } 
    if (paramInt2 > 1) {
      paramInt1 = paramInt2 - 2;
      arrayOfCodeword3[8] = paramArrayOfCodeword[paramInt1];
      arrayOfCodeword3[10] = arrayOfCodeword2[paramInt1];
      arrayOfCodeword3[11] = arrayOfCodeword1[paramInt1];
    } 
    if (paramInt2 < paramArrayOfCodeword.length - 1) {
      paramInt1 = paramInt2 + 1;
      arrayOfCodeword3[1] = paramArrayOfCodeword[paramInt1];
      arrayOfCodeword3[6] = arrayOfCodeword2[paramInt1];
      arrayOfCodeword3[7] = arrayOfCodeword1[paramInt1];
    } 
    paramInt1 = bool;
    if (paramInt2 < paramArrayOfCodeword.length - 2) {
      paramInt1 = paramInt2 + 2;
      arrayOfCodeword3[9] = paramArrayOfCodeword[paramInt1];
      arrayOfCodeword3[12] = arrayOfCodeword2[paramInt1];
      arrayOfCodeword3[13] = arrayOfCodeword1[paramInt1];
      paramInt1 = bool;
    } 
    while (paramInt1 < 14) {
      if (adjustRowNumber(codeword, arrayOfCodeword3[paramInt1]))
        return; 
      paramInt1++;
    } 
  }
  
  private int adjustRowNumbersByRow() {
    adjustRowNumbersFromBothRI();
    return adjustRowNumbersFromLRI() + adjustRowNumbersFromRRI();
  }
  
  private void adjustRowNumbersFromBothRI() {
    DetectionResultColumn[] arrayOfDetectionResultColumn = this.detectionResultColumns;
    byte b = 0;
    DetectionResultColumn detectionResultColumn = arrayOfDetectionResultColumn[0];
    if (detectionResultColumn != null && arrayOfDetectionResultColumn[this.barcodeColumnCount + 1] != null) {
      Codeword[] arrayOfCodeword2 = detectionResultColumn.getCodewords();
      Codeword[] arrayOfCodeword1 = this.detectionResultColumns[this.barcodeColumnCount + 1].getCodewords();
      while (b < arrayOfCodeword2.length) {
        Codeword codeword = arrayOfCodeword2[b];
        if (codeword != null && arrayOfCodeword1[b] != null && codeword.getRowNumber() == arrayOfCodeword1[b].getRowNumber())
          for (byte b1 = 1; b1 <= this.barcodeColumnCount; b1++) {
            codeword = this.detectionResultColumns[b1].getCodewords()[b];
            if (codeword != null) {
              codeword.setRowNumber(arrayOfCodeword2[b].getRowNumber());
              if (!codeword.hasValidRowNumber())
                this.detectionResultColumns[b1].getCodewords()[b] = null; 
            } 
          }  
        b++;
      } 
    } 
  }
  
  private int adjustRowNumbersFromLRI() {
    DetectionResultColumn detectionResultColumn = this.detectionResultColumns[0];
    if (detectionResultColumn == null)
      return 0; 
    Codeword[] arrayOfCodeword = detectionResultColumn.getCodewords();
    byte b = 0;
    int i;
    for (i = 0; b < arrayOfCodeword.length; i = j) {
      int j;
      Codeword codeword = arrayOfCodeword[b];
      if (codeword == null) {
        j = i;
      } else {
        int m = codeword.getRowNumber();
        int k = 0;
        byte b1 = 1;
        while (true) {
          j = i;
          if (b1 < this.barcodeColumnCount + 1) {
            j = i;
            if (k < 2) {
              codeword = this.detectionResultColumns[b1].getCodewords()[b];
              int n = i;
              j = k;
              if (codeword != null) {
                k = adjustRowNumberIfValid(m, k, codeword);
                n = i;
                j = k;
                if (!codeword.hasValidRowNumber()) {
                  n = i + 1;
                  j = k;
                } 
              } 
              b1++;
              i = n;
              k = j;
              continue;
            } 
          } 
          break;
        } 
      } 
      b++;
    } 
    return i;
  }
  
  private int adjustRowNumbersFromRRI() {
    DetectionResultColumn[] arrayOfDetectionResultColumn = this.detectionResultColumns;
    int i = this.barcodeColumnCount;
    if (arrayOfDetectionResultColumn[i + 1] == null)
      return 0; 
    Codeword[] arrayOfCodeword = arrayOfDetectionResultColumn[i + 1].getCodewords();
    byte b = 0;
    for (i = 0; b < arrayOfCodeword.length; i = j) {
      int j;
      Codeword codeword = arrayOfCodeword[b];
      if (codeword == null) {
        j = i;
      } else {
        int n = codeword.getRowNumber();
        int k = this.barcodeColumnCount + 1;
        int m = 0;
        while (true) {
          j = i;
          if (k > 0) {
            j = i;
            if (m < 2) {
              codeword = this.detectionResultColumns[k].getCodewords()[b];
              int i1 = i;
              j = m;
              if (codeword != null) {
                m = adjustRowNumberIfValid(n, m, codeword);
                i1 = i;
                j = m;
                if (!codeword.hasValidRowNumber()) {
                  i1 = i + 1;
                  j = m;
                } 
              } 
              k--;
              i = i1;
              m = j;
              continue;
            } 
          } 
          break;
        } 
      } 
      b++;
    } 
    return i;
  }
  
  int getBarcodeColumnCount() {
    return this.barcodeColumnCount;
  }
  
  int getBarcodeECLevel() {
    return this.barcodeMetadata.getErrorCorrectionLevel();
  }
  
  int getBarcodeRowCount() {
    return this.barcodeMetadata.getRowCount();
  }
  
  BoundingBox getBoundingBox() {
    return this.boundingBox;
  }
  
  DetectionResultColumn getDetectionResultColumn(int paramInt) {
    return this.detectionResultColumns[paramInt];
  }
  
  DetectionResultColumn[] getDetectionResultColumns() {
    adjustIndicatorColumnRowNumbers(this.detectionResultColumns[0]);
    adjustIndicatorColumnRowNumbers(this.detectionResultColumns[this.barcodeColumnCount + 1]);
    for (int i = 928;; i = j) {
      int j = adjustRowNumbers();
      if (j <= 0 || j >= i)
        break; 
    } 
    return this.detectionResultColumns;
  }
  
  void setBoundingBox(BoundingBox paramBoundingBox) {
    this.boundingBox = paramBoundingBox;
  }
  
  void setDetectionResultColumn(int paramInt, DetectionResultColumn paramDetectionResultColumn) {
    this.detectionResultColumns[paramInt] = paramDetectionResultColumn;
  }
  
  public String toString() {
    DetectionResultColumn[] arrayOfDetectionResultColumn = this.detectionResultColumns;
    DetectionResultColumn detectionResultColumn2 = arrayOfDetectionResultColumn[0];
    DetectionResultColumn detectionResultColumn1 = detectionResultColumn2;
    if (detectionResultColumn2 == null)
      detectionResultColumn1 = arrayOfDetectionResultColumn[this.barcodeColumnCount + 1]; 
    Formatter formatter = new Formatter();
    byte b = 0;
    try {
      while (b < (detectionResultColumn1.getCodewords()).length) {
        formatter.format("CW %3d:", new Object[] { Integer.valueOf(b) });
        for (byte b1 = 0; b1 < this.barcodeColumnCount + 2; b1++) {
          DetectionResultColumn detectionResultColumn = this.detectionResultColumns[b1];
          if (detectionResultColumn == null) {
            formatter.format("    |   ", new Object[0]);
          } else {
            Codeword codeword = detectionResultColumn.getCodewords()[b];
            if (codeword == null) {
              formatter.format("    |   ", new Object[0]);
            } else {
              formatter.format(" %3d|%3d", new Object[] { Integer.valueOf(codeword.getRowNumber()), Integer.valueOf(codeword.getValue()) });
            } 
          } 
        } 
        formatter.format("%n", new Object[0]);
        b++;
      } 
      return formatter.toString();
    } finally {
      arrayOfDetectionResultColumn = null;
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\pdf417\decoder\DetectionResult.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */