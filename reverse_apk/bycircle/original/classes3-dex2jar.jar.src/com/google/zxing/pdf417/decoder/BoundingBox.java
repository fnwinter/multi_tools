package com.google.zxing.pdf417.decoder;

import com.google.zxing.NotFoundException;
import com.google.zxing.ResultPoint;
import com.google.zxing.common.BitMatrix;

final class BoundingBox {
  private final ResultPoint bottomLeft;
  
  private final ResultPoint bottomRight;
  
  private final BitMatrix image;
  
  private final int maxX;
  
  private final int maxY;
  
  private final int minX;
  
  private final int minY;
  
  private final ResultPoint topLeft;
  
  private final ResultPoint topRight;
  
  BoundingBox(BitMatrix paramBitMatrix, ResultPoint paramResultPoint1, ResultPoint paramResultPoint2, ResultPoint paramResultPoint3, ResultPoint paramResultPoint4) throws NotFoundException {
    boolean bool1;
    boolean bool2 = false;
    if (paramResultPoint1 == null || paramResultPoint2 == null) {
      bool1 = true;
    } else {
      bool1 = false;
    } 
    if (paramResultPoint3 == null || paramResultPoint4 == null)
      bool2 = true; 
    if (!bool1 || !bool2) {
      ResultPoint resultPoint1;
      ResultPoint resultPoint2;
      if (bool1) {
        resultPoint1 = new ResultPoint(0.0F, paramResultPoint3.getY());
        resultPoint2 = new ResultPoint(0.0F, paramResultPoint4.getY());
      } else {
        resultPoint1 = paramResultPoint1;
        resultPoint2 = paramResultPoint2;
        if (bool2) {
          paramResultPoint3 = new ResultPoint((paramBitMatrix.getWidth() - 1), paramResultPoint1.getY());
          paramResultPoint4 = new ResultPoint((paramBitMatrix.getWidth() - 1), paramResultPoint2.getY());
          resultPoint2 = paramResultPoint2;
          resultPoint1 = paramResultPoint1;
        } 
      } 
      this.image = paramBitMatrix;
      this.topLeft = resultPoint1;
      this.bottomLeft = resultPoint2;
      this.topRight = paramResultPoint3;
      this.bottomRight = paramResultPoint4;
      this.minX = (int)Math.min(resultPoint1.getX(), resultPoint2.getX());
      this.maxX = (int)Math.max(paramResultPoint3.getX(), paramResultPoint4.getX());
      this.minY = (int)Math.min(resultPoint1.getY(), paramResultPoint3.getY());
      this.maxY = (int)Math.max(resultPoint2.getY(), paramResultPoint4.getY());
      return;
    } 
    throw NotFoundException.getNotFoundInstance();
  }
  
  BoundingBox(BoundingBox paramBoundingBox) {
    this.image = paramBoundingBox.image;
    this.topLeft = paramBoundingBox.topLeft;
    this.bottomLeft = paramBoundingBox.bottomLeft;
    this.topRight = paramBoundingBox.topRight;
    this.bottomRight = paramBoundingBox.bottomRight;
    this.minX = paramBoundingBox.minX;
    this.maxX = paramBoundingBox.maxX;
    this.minY = paramBoundingBox.minY;
    this.maxY = paramBoundingBox.maxY;
  }
  
  static BoundingBox merge(BoundingBox paramBoundingBox1, BoundingBox paramBoundingBox2) throws NotFoundException {
    return (paramBoundingBox1 == null) ? paramBoundingBox2 : ((paramBoundingBox2 == null) ? paramBoundingBox1 : new BoundingBox(paramBoundingBox1.image, paramBoundingBox1.topLeft, paramBoundingBox1.bottomLeft, paramBoundingBox2.topRight, paramBoundingBox2.bottomRight));
  }
  
  BoundingBox addMissingRows(int paramInt1, int paramInt2, boolean paramBoolean) throws NotFoundException {
    // Byte code:
    //   0: aload_0
    //   1: getfield topLeft : Lcom/google/zxing/ResultPoint;
    //   4: astore #5
    //   6: aload_0
    //   7: getfield bottomLeft : Lcom/google/zxing/ResultPoint;
    //   10: astore #6
    //   12: aload_0
    //   13: getfield topRight : Lcom/google/zxing/ResultPoint;
    //   16: astore #7
    //   18: aload_0
    //   19: getfield bottomRight : Lcom/google/zxing/ResultPoint;
    //   22: astore #9
    //   24: iload_1
    //   25: ifle -> 97
    //   28: iload_3
    //   29: ifeq -> 39
    //   32: aload #5
    //   34: astore #8
    //   36: goto -> 43
    //   39: aload #7
    //   41: astore #8
    //   43: aload #8
    //   45: invokevirtual getY : ()F
    //   48: f2i
    //   49: iload_1
    //   50: isub
    //   51: istore #4
    //   53: iload #4
    //   55: istore_1
    //   56: iload #4
    //   58: ifge -> 63
    //   61: iconst_0
    //   62: istore_1
    //   63: new com/google/zxing/ResultPoint
    //   66: dup
    //   67: aload #8
    //   69: invokevirtual getX : ()F
    //   72: iload_1
    //   73: i2f
    //   74: invokespecial <init> : (FF)V
    //   77: astore #8
    //   79: iload_3
    //   80: ifeq -> 90
    //   83: aload #8
    //   85: astore #5
    //   87: goto -> 97
    //   90: aload #5
    //   92: astore #7
    //   94: goto -> 105
    //   97: aload #7
    //   99: astore #8
    //   101: aload #5
    //   103: astore #7
    //   105: iload_2
    //   106: ifle -> 190
    //   109: iload_3
    //   110: ifeq -> 122
    //   113: aload_0
    //   114: getfield bottomLeft : Lcom/google/zxing/ResultPoint;
    //   117: astore #5
    //   119: goto -> 128
    //   122: aload_0
    //   123: getfield bottomRight : Lcom/google/zxing/ResultPoint;
    //   126: astore #5
    //   128: aload #5
    //   130: invokevirtual getY : ()F
    //   133: f2i
    //   134: iload_2
    //   135: iadd
    //   136: istore_2
    //   137: iload_2
    //   138: istore_1
    //   139: iload_2
    //   140: aload_0
    //   141: getfield image : Lcom/google/zxing/common/BitMatrix;
    //   144: invokevirtual getHeight : ()I
    //   147: if_icmplt -> 160
    //   150: aload_0
    //   151: getfield image : Lcom/google/zxing/common/BitMatrix;
    //   154: invokevirtual getHeight : ()I
    //   157: iconst_1
    //   158: isub
    //   159: istore_1
    //   160: new com/google/zxing/ResultPoint
    //   163: dup
    //   164: aload #5
    //   166: invokevirtual getX : ()F
    //   169: iload_1
    //   170: i2f
    //   171: invokespecial <init> : (FF)V
    //   174: astore #5
    //   176: iload_3
    //   177: ifeq -> 183
    //   180: goto -> 194
    //   183: aload #5
    //   185: astore #9
    //   187: goto -> 198
    //   190: aload #6
    //   192: astore #5
    //   194: aload #5
    //   196: astore #6
    //   198: new com/google/zxing/pdf417/decoder/BoundingBox
    //   201: dup
    //   202: aload_0
    //   203: getfield image : Lcom/google/zxing/common/BitMatrix;
    //   206: aload #7
    //   208: aload #6
    //   210: aload #8
    //   212: aload #9
    //   214: invokespecial <init> : (Lcom/google/zxing/common/BitMatrix;Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;)V
    //   217: areturn
  }
  
  ResultPoint getBottomLeft() {
    return this.bottomLeft;
  }
  
  ResultPoint getBottomRight() {
    return this.bottomRight;
  }
  
  int getMaxX() {
    return this.maxX;
  }
  
  int getMaxY() {
    return this.maxY;
  }
  
  int getMinX() {
    return this.minX;
  }
  
  int getMinY() {
    return this.minY;
  }
  
  ResultPoint getTopLeft() {
    return this.topLeft;
  }
  
  ResultPoint getTopRight() {
    return this.topRight;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\pdf417\decoder\BoundingBox.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */