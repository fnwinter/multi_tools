package com.google.zxing.qrcode.detector;

import com.google.zxing.DecodeHintType;
import com.google.zxing.FormatException;
import com.google.zxing.NotFoundException;
import com.google.zxing.ResultPoint;
import com.google.zxing.ResultPointCallback;
import com.google.zxing.common.BitMatrix;
import com.google.zxing.common.DetectorResult;
import com.google.zxing.common.GridSampler;
import com.google.zxing.common.PerspectiveTransform;
import com.google.zxing.common.detector.MathUtils;
import com.google.zxing.qrcode.decoder.Version;
import java.util.Map;

public class Detector {
  private final BitMatrix image;
  
  private ResultPointCallback resultPointCallback;
  
  public Detector(BitMatrix paramBitMatrix) {
    this.image = paramBitMatrix;
  }
  
  private float calculateModuleSizeOneWay(ResultPoint paramResultPoint1, ResultPoint paramResultPoint2) {
    float f1 = sizeOfBlackWhiteBlackRunBothWays((int)paramResultPoint1.getX(), (int)paramResultPoint1.getY(), (int)paramResultPoint2.getX(), (int)paramResultPoint2.getY());
    float f2 = sizeOfBlackWhiteBlackRunBothWays((int)paramResultPoint2.getX(), (int)paramResultPoint2.getY(), (int)paramResultPoint1.getX(), (int)paramResultPoint1.getY());
    return Float.isNaN(f1) ? (f2 / 7.0F) : (Float.isNaN(f2) ? (f1 / 7.0F) : ((f1 + f2) / 14.0F));
  }
  
  private static int computeDimension(ResultPoint paramResultPoint1, ResultPoint paramResultPoint2, ResultPoint paramResultPoint3, float paramFloat) throws NotFoundException {
    int j = (MathUtils.round(ResultPoint.distance(paramResultPoint1, paramResultPoint2) / paramFloat) + MathUtils.round(ResultPoint.distance(paramResultPoint1, paramResultPoint3) / paramFloat)) / 2;
    int i = j + 7;
    int k = i & 0x3;
    if (k != 0) {
      if (k != 2) {
        if (k == 3)
          throw NotFoundException.getNotFoundInstance(); 
      } else {
        i = j + 6;
      } 
    } else {
      i = j + 8;
    } 
    return i;
  }
  
  private static PerspectiveTransform createTransform(ResultPoint paramResultPoint1, ResultPoint paramResultPoint2, ResultPoint paramResultPoint3, ResultPoint paramResultPoint4, int paramInt) {
    float f1;
    float f2;
    float f3;
    float f4 = paramInt - 3.5F;
    if (paramResultPoint4 != null) {
      f2 = paramResultPoint4.getX();
      f3 = paramResultPoint4.getY();
      f1 = f4 - 3.0F;
    } else {
      f2 = paramResultPoint2.getX();
      float f7 = paramResultPoint1.getX();
      float f6 = paramResultPoint3.getX();
      f1 = paramResultPoint2.getY();
      float f5 = paramResultPoint1.getY();
      f3 = paramResultPoint3.getY();
      f2 = f2 - f7 + f6;
      f3 = f1 - f5 + f3;
      f1 = f4;
    } 
    return PerspectiveTransform.quadrilateralToQuadrilateral(3.5F, 3.5F, f4, 3.5F, f1, f1, 3.5F, f4, paramResultPoint1.getX(), paramResultPoint1.getY(), paramResultPoint2.getX(), paramResultPoint2.getY(), f2, f3, paramResultPoint3.getX(), paramResultPoint3.getY());
  }
  
  private static BitMatrix sampleGrid(BitMatrix paramBitMatrix, PerspectiveTransform paramPerspectiveTransform, int paramInt) throws NotFoundException {
    return GridSampler.getInstance().sampleGrid(paramBitMatrix, paramInt, paramInt, paramPerspectiveTransform);
  }
  
  private float sizeOfBlackWhiteBlackRun(int paramInt1, int paramInt2, int paramInt3, int paramInt4) {
    // Byte code:
    //   0: iload #4
    //   2: iload_2
    //   3: isub
    //   4: invokestatic abs : (I)I
    //   7: iload_3
    //   8: iload_1
    //   9: isub
    //   10: invokestatic abs : (I)I
    //   13: if_icmple -> 22
    //   16: iconst_1
    //   17: istore #5
    //   19: goto -> 25
    //   22: iconst_0
    //   23: istore #5
    //   25: iload #5
    //   27: ifeq -> 48
    //   30: iload_3
    //   31: istore #7
    //   33: iload #4
    //   35: istore #6
    //   37: iload_2
    //   38: istore #4
    //   40: iload_1
    //   41: istore_3
    //   42: iload #6
    //   44: istore_1
    //   45: goto -> 63
    //   48: iload_1
    //   49: istore #6
    //   51: iload_3
    //   52: istore_1
    //   53: iload #4
    //   55: istore #7
    //   57: iload_2
    //   58: istore_3
    //   59: iload #6
    //   61: istore #4
    //   63: iload_1
    //   64: iload #4
    //   66: isub
    //   67: invokestatic abs : (I)I
    //   70: istore #15
    //   72: iload #7
    //   74: iload_3
    //   75: isub
    //   76: invokestatic abs : (I)I
    //   79: istore #16
    //   81: iload #15
    //   83: ineg
    //   84: iconst_2
    //   85: idiv
    //   86: istore #12
    //   88: iconst_m1
    //   89: istore #9
    //   91: iload #4
    //   93: iload_1
    //   94: if_icmpge -> 103
    //   97: iconst_1
    //   98: istore #8
    //   100: goto -> 106
    //   103: iconst_m1
    //   104: istore #8
    //   106: iload_3
    //   107: iload #7
    //   109: if_icmpge -> 115
    //   112: iconst_1
    //   113: istore #9
    //   115: iload_1
    //   116: iload #8
    //   118: iadd
    //   119: istore #10
    //   121: iload #4
    //   123: istore_1
    //   124: iload_3
    //   125: istore_2
    //   126: iconst_0
    //   127: istore #6
    //   129: iload #5
    //   131: istore #11
    //   133: iload_1
    //   134: iload #10
    //   136: if_icmpeq -> 283
    //   139: iload #11
    //   141: ifeq -> 150
    //   144: iload_2
    //   145: istore #13
    //   147: goto -> 153
    //   150: iload_1
    //   151: istore #13
    //   153: iload #11
    //   155: ifeq -> 164
    //   158: iload_1
    //   159: istore #14
    //   161: goto -> 167
    //   164: iload_2
    //   165: istore #14
    //   167: iload #6
    //   169: iconst_1
    //   170: if_icmpne -> 179
    //   173: iconst_1
    //   174: istore #17
    //   176: goto -> 182
    //   179: iconst_0
    //   180: istore #17
    //   182: iload #6
    //   184: istore #5
    //   186: iload #17
    //   188: aload_0
    //   189: getfield image : Lcom/google/zxing/common/BitMatrix;
    //   192: iload #13
    //   194: iload #14
    //   196: invokevirtual get : (II)Z
    //   199: if_icmpne -> 223
    //   202: iload #6
    //   204: iconst_2
    //   205: if_icmpne -> 217
    //   208: iload_1
    //   209: iload_2
    //   210: iload #4
    //   212: iload_3
    //   213: invokestatic distance : (IIII)F
    //   216: freturn
    //   217: iload #6
    //   219: iconst_1
    //   220: iadd
    //   221: istore #5
    //   223: iload #12
    //   225: iload #16
    //   227: iadd
    //   228: istore #12
    //   230: iload #12
    //   232: istore #6
    //   234: iload_2
    //   235: istore #13
    //   237: iload #12
    //   239: ifle -> 264
    //   242: iload_2
    //   243: iload #7
    //   245: if_icmpne -> 251
    //   248: goto -> 287
    //   251: iload_2
    //   252: iload #9
    //   254: iadd
    //   255: istore #13
    //   257: iload #12
    //   259: iload #15
    //   261: isub
    //   262: istore #6
    //   264: iload_1
    //   265: iload #8
    //   267: iadd
    //   268: istore_1
    //   269: iload #6
    //   271: istore #12
    //   273: iload #13
    //   275: istore_2
    //   276: iload #5
    //   278: istore #6
    //   280: goto -> 133
    //   283: iload #6
    //   285: istore #5
    //   287: iload #5
    //   289: iconst_2
    //   290: if_icmpne -> 304
    //   293: iload #10
    //   295: iload #7
    //   297: iload #4
    //   299: iload_3
    //   300: invokestatic distance : (IIII)F
    //   303: freturn
    //   304: ldc NaN
    //   306: freturn
  }
  
  private float sizeOfBlackWhiteBlackRunBothWays(int paramInt1, int paramInt2, int paramInt3, int paramInt4) {
    float f1;
    float f2 = sizeOfBlackWhiteBlackRun(paramInt1, paramInt2, paramInt3, paramInt4);
    paramInt3 = paramInt1 - paramInt3 - paramInt1;
    boolean bool = false;
    if (paramInt3 < 0) {
      f1 = paramInt1 / (paramInt1 - paramInt3);
      paramInt3 = 0;
    } else if (paramInt3 >= this.image.getWidth()) {
      f1 = (this.image.getWidth() - 1 - paramInt1) / (paramInt3 - paramInt1);
      paramInt3 = this.image.getWidth() - 1;
    } else {
      f1 = 1.0F;
    } 
    float f3 = paramInt2;
    paramInt4 = (int)(f3 - (paramInt4 - paramInt2) * f1);
    if (paramInt4 < 0) {
      f1 = f3 / (paramInt2 - paramInt4);
      paramInt4 = bool;
    } else if (paramInt4 >= this.image.getHeight()) {
      f1 = (this.image.getHeight() - 1 - paramInt2) / (paramInt4 - paramInt2);
      paramInt4 = this.image.getHeight() - 1;
    } else {
      f1 = 1.0F;
    } 
    return f2 + sizeOfBlackWhiteBlackRun(paramInt1, paramInt2, (int)(paramInt1 + (paramInt3 - paramInt1) * f1), paramInt4) - 1.0F;
  }
  
  protected final float calculateModuleSize(ResultPoint paramResultPoint1, ResultPoint paramResultPoint2, ResultPoint paramResultPoint3) {
    return (calculateModuleSizeOneWay(paramResultPoint1, paramResultPoint2) + calculateModuleSizeOneWay(paramResultPoint1, paramResultPoint3)) / 2.0F;
  }
  
  public DetectorResult detect() throws NotFoundException, FormatException {
    return detect(null);
  }
  
  public final DetectorResult detect(Map<DecodeHintType, ?> paramMap) throws NotFoundException, FormatException {
    ResultPointCallback resultPointCallback;
    if (paramMap == null) {
      resultPointCallback = null;
    } else {
      resultPointCallback = (ResultPointCallback)paramMap.get(DecodeHintType.NEED_RESULT_POINT_CALLBACK);
    } 
    this.resultPointCallback = resultPointCallback;
    return processFinderPatternInfo((new FinderPatternFinder(this.image, this.resultPointCallback)).find(paramMap));
  }
  
  protected final AlignmentPattern findAlignmentInRegion(float paramFloat1, int paramInt1, int paramInt2, float paramFloat2) throws NotFoundException {
    int k = (int)(paramFloat2 * paramFloat1);
    int i = Math.max(0, paramInt1 - k);
    int j = Math.min(this.image.getWidth() - 1, paramInt1 + k) - i;
    paramFloat2 = j;
    float f = 3.0F * paramFloat1;
    if (paramFloat2 >= f) {
      paramInt1 = Math.max(0, paramInt2 - k);
      paramInt2 = Math.min(this.image.getHeight() - 1, paramInt2 + k) - paramInt1;
      if (paramInt2 >= f)
        return (new AlignmentPatternFinder(this.image, i, paramInt1, j, paramInt2, paramFloat1, this.resultPointCallback)).find(); 
      throw NotFoundException.getNotFoundInstance();
    } 
    throw NotFoundException.getNotFoundInstance();
  }
  
  protected final BitMatrix getImage() {
    return this.image;
  }
  
  protected final ResultPointCallback getResultPointCallback() {
    return this.resultPointCallback;
  }
  
  protected final DetectorResult processFinderPatternInfo(FinderPatternInfo paramFinderPatternInfo) throws NotFoundException, FormatException {
    FinderPattern finderPattern1 = paramFinderPatternInfo.getTopLeft();
    FinderPattern finderPattern2 = paramFinderPatternInfo.getTopRight();
    FinderPattern finderPattern3 = paramFinderPatternInfo.getBottomLeft();
    float f = calculateModuleSize(finderPattern1, finderPattern2, finderPattern3);
    if (f >= 1.0F) {
      ResultPoint[] arrayOfResultPoint;
      int j = computeDimension(finderPattern1, finderPattern2, finderPattern3, f);
      Version version = Version.getProvisionalVersionForDimension(j);
      int i = version.getDimensionForVersion();
      if ((version.getAlignmentPatternCenters()).length > 0) {
        float f6 = finderPattern2.getX();
        float f2 = finderPattern1.getX();
        float f7 = finderPattern3.getX();
        float f1 = finderPattern2.getY();
        float f4 = finderPattern1.getY();
        float f3 = finderPattern3.getY();
        float f5 = 1.0F - 3.0F / (i - 7);
        int m = (int)(finderPattern1.getX() + (f6 - f2 + f7 - finderPattern1.getX()) * f5);
        int k = (int)(finderPattern1.getY() + f5 * (f1 - f4 + f3 - finderPattern1.getY()));
        i = 4;
        while (i <= 16) {
          f1 = i;
          try {
            AlignmentPattern alignmentPattern = findAlignmentInRegion(f, m, k, f1);
            // Byte code: goto -> 212
          } catch (NotFoundException notFoundException) {
            i <<= 1;
          } 
        } 
      } 
      version = null;
      PerspectiveTransform perspectiveTransform = createTransform(finderPattern1, finderPattern2, finderPattern3, (ResultPoint)version, j);
      BitMatrix bitMatrix = sampleGrid(this.image, perspectiveTransform, j);
      if (version == null) {
        arrayOfResultPoint = new ResultPoint[3];
        arrayOfResultPoint[0] = finderPattern3;
        arrayOfResultPoint[1] = finderPattern1;
        arrayOfResultPoint[2] = finderPattern2;
      } else {
        arrayOfResultPoint = new ResultPoint[] { finderPattern3, finderPattern1, finderPattern2, (ResultPoint)arrayOfResultPoint };
      } 
      return new DetectorResult(bitMatrix, arrayOfResultPoint);
    } 
    throw NotFoundException.getNotFoundInstance();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\qrcode\detector\Detector.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */