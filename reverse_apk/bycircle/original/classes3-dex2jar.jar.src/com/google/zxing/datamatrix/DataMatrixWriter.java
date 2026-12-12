package com.google.zxing.datamatrix;

import com.google.zxing.BarcodeFormat;
import com.google.zxing.Dimension;
import com.google.zxing.EncodeHintType;
import com.google.zxing.Writer;
import com.google.zxing.common.BitMatrix;
import com.google.zxing.datamatrix.encoder.DefaultPlacement;
import com.google.zxing.datamatrix.encoder.ErrorCorrection;
import com.google.zxing.datamatrix.encoder.HighLevelEncoder;
import com.google.zxing.datamatrix.encoder.MinimalEncoder;
import com.google.zxing.datamatrix.encoder.SymbolInfo;
import com.google.zxing.datamatrix.encoder.SymbolShapeHint;
import com.google.zxing.qrcode.encoder.ByteMatrix;
import java.nio.charset.Charset;
import java.util.Map;

public final class DataMatrixWriter implements Writer {
  private static BitMatrix convertByteMatrixToBitMatrix(ByteMatrix paramByteMatrix, int paramInt1, int paramInt2) {
    BitMatrix bitMatrix;
    int m = paramByteMatrix.getWidth();
    int k = paramByteMatrix.getHeight();
    int j = Math.max(paramInt1, m);
    int i = Math.max(paramInt2, k);
    int n = Math.min(j / m, i / k);
    j = (j - m * n) / 2;
    i = (i - k * n) / 2;
    if (paramInt2 < k || paramInt1 < m) {
      bitMatrix = new BitMatrix(m, k);
      paramInt1 = 0;
      paramInt2 = 0;
    } else {
      bitMatrix = new BitMatrix(paramInt1, paramInt2);
      paramInt1 = j;
      paramInt2 = i;
    } 
    bitMatrix.clear();
    i = 0;
    while (i < k) {
      j = paramInt1;
      byte b = 0;
      while (b < m) {
        if (paramByteMatrix.get(b, i) == 1)
          bitMatrix.setRegion(j, paramInt2, n, n); 
        b++;
        j += n;
      } 
      i++;
      paramInt2 += n;
    } 
    return bitMatrix;
  }
  
  private static BitMatrix encodeLowLevel(DefaultPlacement paramDefaultPlacement, SymbolInfo paramSymbolInfo, int paramInt1, int paramInt2) {
    int j = paramSymbolInfo.getSymbolDataWidth();
    int k = paramSymbolInfo.getSymbolDataHeight();
    ByteMatrix byteMatrix = new ByteMatrix(paramSymbolInfo.getSymbolWidth(), paramSymbolInfo.getSymbolHeight());
    byte b = 0;
    int i = 0;
    while (b < k) {
      int m = i;
      if (b % paramSymbolInfo.matrixHeight == 0) {
        m = 0;
        byte b2 = 0;
        while (m < paramSymbolInfo.getSymbolWidth()) {
          boolean bool;
          if (m % 2 == 0) {
            bool = true;
          } else {
            bool = false;
          } 
          byteMatrix.set(b2, i, bool);
          b2++;
          m++;
        } 
        m = i + 1;
      } 
      byte b1 = 0;
      i = 0;
      while (b1 < j) {
        int i1 = i;
        if (b1 % paramSymbolInfo.matrixWidth == 0) {
          byteMatrix.set(i, m, true);
          i1 = i + 1;
        } 
        byteMatrix.set(i1, m, paramDefaultPlacement.getBit(b1, b));
        i = i1 + 1;
        if (b1 % paramSymbolInfo.matrixWidth == paramSymbolInfo.matrixWidth - 1) {
          boolean bool;
          if (b % 2 == 0) {
            bool = true;
          } else {
            bool = false;
          } 
          byteMatrix.set(i, m, bool);
          i = i1 + 2;
        } 
        b1++;
      } 
      int n = m + 1;
      if (b % paramSymbolInfo.matrixHeight == paramSymbolInfo.matrixHeight - 1) {
        i = 0;
        b1 = 0;
        while (i < paramSymbolInfo.getSymbolWidth()) {
          byteMatrix.set(b1, n, true);
          b1++;
          i++;
        } 
        i = m + 2;
      } else {
        i = n;
      } 
      b++;
    } 
    return convertByteMatrixToBitMatrix(byteMatrix, paramInt1, paramInt2);
  }
  
  public BitMatrix encode(String paramString, BarcodeFormat paramBarcodeFormat, int paramInt1, int paramInt2) {
    return encode(paramString, paramBarcodeFormat, paramInt1, paramInt2, null);
  }
  
  public BitMatrix encode(String paramString, BarcodeFormat paramBarcodeFormat, int paramInt1, int paramInt2, Map<EncodeHintType, ?> paramMap) {
    if (!paramString.isEmpty()) {
      SymbolInfo symbolInfo;
      if (paramBarcodeFormat == BarcodeFormat.DATA_MATRIX) {
        if (paramInt1 >= 0 && paramInt2 >= 0) {
          Dimension dimension;
          SymbolShapeHint symbolShapeHint = SymbolShapeHint.FORCE_NONE;
          Charset charset = null;
          if (paramMap != null) {
            SymbolShapeHint symbolShapeHint1 = (SymbolShapeHint)paramMap.get(EncodeHintType.DATA_MATRIX_SHAPE);
            if (symbolShapeHint1 != null)
              symbolShapeHint = symbolShapeHint1; 
            Dimension dimension1 = (Dimension)paramMap.get(EncodeHintType.MIN_SIZE);
            if (dimension1 == null)
              dimension1 = null; 
            Dimension dimension2 = (Dimension)paramMap.get(EncodeHintType.MAX_SIZE);
            if (dimension2 != null) {
              dimension = dimension1;
              dimension1 = dimension2;
            } else {
              dimension2 = null;
              dimension = dimension1;
              dimension1 = dimension2;
            } 
          } else {
            dimension = null;
            paramBarcodeFormat = null;
          } 
          boolean bool = false;
          byte b = 0;
          if (paramMap != null && paramMap.containsKey(EncodeHintType.DATA_MATRIX_COMPACT) && Boolean.parseBoolean(paramMap.get(EncodeHintType.DATA_MATRIX_COMPACT).toString())) {
            byte b1 = b;
            if (paramMap.containsKey(EncodeHintType.GS1_FORMAT)) {
              b1 = b;
              if (Boolean.parseBoolean(paramMap.get(EncodeHintType.GS1_FORMAT).toString()))
                b1 = 1; 
            } 
            if (paramMap.containsKey(EncodeHintType.CHARACTER_SET))
              charset = Charset.forName(paramMap.get(EncodeHintType.CHARACTER_SET).toString()); 
            if (b1) {
              b1 = 29;
            } else {
              b1 = -1;
            } 
            paramString = MinimalEncoder.encodeHighLevel(paramString, charset, b1, symbolShapeHint);
          } else {
            boolean bool1 = bool;
            if (paramMap != null) {
              bool1 = bool;
              if (paramMap.containsKey(EncodeHintType.FORCE_C40)) {
                bool1 = bool;
                if (Boolean.parseBoolean(paramMap.get(EncodeHintType.FORCE_C40).toString()))
                  bool1 = true; 
              } 
            } 
            paramString = HighLevelEncoder.encodeHighLevel(paramString, symbolShapeHint, dimension, (Dimension)paramBarcodeFormat, bool1);
          } 
          symbolInfo = SymbolInfo.lookup(paramString.length(), symbolShapeHint, dimension, (Dimension)paramBarcodeFormat, true);
          DefaultPlacement defaultPlacement = new DefaultPlacement(ErrorCorrection.encodeECC200(paramString, symbolInfo), symbolInfo.getSymbolDataWidth(), symbolInfo.getSymbolDataHeight());
          defaultPlacement.place();
          return encodeLowLevel(defaultPlacement, symbolInfo, paramInt1, paramInt2);
        } 
        throw new IllegalArgumentException("Requested dimensions can't be negative: " + paramInt1 + 'x' + paramInt2);
      } 
      throw new IllegalArgumentException("Can only encode DATA_MATRIX, but got " + symbolInfo);
    } 
    throw new IllegalArgumentException("Found empty contents");
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\datamatrix\DataMatrixWriter.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */