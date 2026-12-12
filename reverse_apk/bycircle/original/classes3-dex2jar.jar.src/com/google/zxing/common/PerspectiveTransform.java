package com.google.zxing.common;

public final class PerspectiveTransform {
  private final float a11;
  
  private final float a12;
  
  private final float a13;
  
  private final float a21;
  
  private final float a22;
  
  private final float a23;
  
  private final float a31;
  
  private final float a32;
  
  private final float a33;
  
  private PerspectiveTransform(float paramFloat1, float paramFloat2, float paramFloat3, float paramFloat4, float paramFloat5, float paramFloat6, float paramFloat7, float paramFloat8, float paramFloat9) {
    this.a11 = paramFloat1;
    this.a12 = paramFloat4;
    this.a13 = paramFloat7;
    this.a21 = paramFloat2;
    this.a22 = paramFloat5;
    this.a23 = paramFloat8;
    this.a31 = paramFloat3;
    this.a32 = paramFloat6;
    this.a33 = paramFloat9;
  }
  
  public static PerspectiveTransform quadrilateralToQuadrilateral(float paramFloat1, float paramFloat2, float paramFloat3, float paramFloat4, float paramFloat5, float paramFloat6, float paramFloat7, float paramFloat8, float paramFloat9, float paramFloat10, float paramFloat11, float paramFloat12, float paramFloat13, float paramFloat14, float paramFloat15, float paramFloat16) {
    PerspectiveTransform perspectiveTransform = quadrilateralToSquare(paramFloat1, paramFloat2, paramFloat3, paramFloat4, paramFloat5, paramFloat6, paramFloat7, paramFloat8);
    return squareToQuadrilateral(paramFloat9, paramFloat10, paramFloat11, paramFloat12, paramFloat13, paramFloat14, paramFloat15, paramFloat16).times(perspectiveTransform);
  }
  
  public static PerspectiveTransform quadrilateralToSquare(float paramFloat1, float paramFloat2, float paramFloat3, float paramFloat4, float paramFloat5, float paramFloat6, float paramFloat7, float paramFloat8) {
    return squareToQuadrilateral(paramFloat1, paramFloat2, paramFloat3, paramFloat4, paramFloat5, paramFloat6, paramFloat7, paramFloat8).buildAdjoint();
  }
  
  public static PerspectiveTransform squareToQuadrilateral(float paramFloat1, float paramFloat2, float paramFloat3, float paramFloat4, float paramFloat5, float paramFloat6, float paramFloat7, float paramFloat8) {
    float f1 = paramFloat1 - paramFloat3 + paramFloat5 - paramFloat7;
    float f3 = paramFloat2 - paramFloat4 + paramFloat6 - paramFloat8;
    if (f1 == 0.0F && f3 == 0.0F)
      return new PerspectiveTransform(paramFloat3 - paramFloat1, paramFloat5 - paramFloat3, paramFloat1, paramFloat4 - paramFloat2, paramFloat6 - paramFloat4, paramFloat2, 0.0F, 0.0F, 1.0F); 
    float f2 = paramFloat3 - paramFloat5;
    float f4 = paramFloat7 - paramFloat5;
    paramFloat5 = paramFloat4 - paramFloat6;
    float f5 = paramFloat8 - paramFloat6;
    paramFloat6 = f2 * f5 - f4 * paramFloat5;
    f4 = (f5 * f1 - f4 * f3) / paramFloat6;
    paramFloat5 = (f2 * f3 - f1 * paramFloat5) / paramFloat6;
    return new PerspectiveTransform(f4 * paramFloat3 + paramFloat3 - paramFloat1, paramFloat5 * paramFloat7 + paramFloat7 - paramFloat1, paramFloat1, paramFloat4 - paramFloat2 + f4 * paramFloat4, paramFloat8 - paramFloat2 + paramFloat5 * paramFloat8, paramFloat2, f4, paramFloat5, 1.0F);
  }
  
  PerspectiveTransform buildAdjoint() {
    float f8 = this.a22;
    float f5 = this.a33;
    float f1 = this.a23;
    float f2 = this.a32;
    float f9 = this.a31;
    float f7 = this.a21;
    float f3 = this.a13;
    float f4 = this.a12;
    float f6 = this.a11;
    return new PerspectiveTransform(f8 * f5 - f1 * f2, f1 * f9 - f7 * f5, f7 * f2 - f8 * f9, f3 * f2 - f4 * f5, f5 * f6 - f3 * f9, f9 * f4 - f2 * f6, f4 * f1 - f3 * f8, f3 * f7 - f1 * f6, f6 * f8 - f4 * f7);
  }
  
  PerspectiveTransform times(PerspectiveTransform paramPerspectiveTransform) {
    float f1 = this.a11;
    float f6 = paramPerspectiveTransform.a11;
    float f18 = this.a21;
    float f10 = paramPerspectiveTransform.a12;
    float f17 = this.a31;
    float f2 = paramPerspectiveTransform.a13;
    float f3 = paramPerspectiveTransform.a21;
    float f14 = paramPerspectiveTransform.a22;
    float f13 = paramPerspectiveTransform.a23;
    float f11 = paramPerspectiveTransform.a31;
    float f16 = paramPerspectiveTransform.a32;
    float f4 = paramPerspectiveTransform.a33;
    float f9 = this.a12;
    float f8 = this.a22;
    float f7 = this.a32;
    float f15 = this.a13;
    float f5 = this.a23;
    float f12 = this.a33;
    return new PerspectiveTransform(f1 * f6 + f18 * f10 + f17 * f2, f1 * f3 + f18 * f14 + f17 * f13, f1 * f11 + f18 * f16 + f17 * f4, f9 * f6 + f8 * f10 + f7 * f2, f9 * f3 + f8 * f14 + f7 * f13, f7 * f4 + f9 * f11 + f8 * f16, f2 * f12 + f6 * f15 + f10 * f5, f3 * f15 + f14 * f5 + f13 * f12, f15 * f11 + f5 * f16 + f12 * f4);
  }
  
  public void transformPoints(float[] paramArrayOffloat) {
    float f2 = this.a11;
    float f8 = this.a12;
    float f5 = this.a13;
    float f7 = this.a21;
    float f1 = this.a22;
    float f3 = this.a23;
    float f6 = this.a31;
    float f4 = this.a32;
    float f9 = this.a33;
    int i = paramArrayOffloat.length;
    for (byte b = 0; b < i - 1; b += 2) {
      float f11 = paramArrayOffloat[b];
      int j = b + 1;
      float f10 = paramArrayOffloat[j];
      float f12 = f5 * f11 + f3 * f10 + f9;
      paramArrayOffloat[b] = (f2 * f11 + f7 * f10 + f6) / f12;
      paramArrayOffloat[j] = (f11 * f8 + f10 * f1 + f4) / f12;
    } 
  }
  
  public void transformPoints(float[] paramArrayOffloat1, float[] paramArrayOffloat2) {
    int i = paramArrayOffloat1.length;
    for (byte b = 0; b < i; b++) {
      float f1 = paramArrayOffloat1[b];
      float f3 = paramArrayOffloat2[b];
      float f2 = this.a13 * f1 + this.a23 * f3 + this.a33;
      paramArrayOffloat1[b] = (this.a11 * f1 + this.a21 * f3 + this.a31) / f2;
      paramArrayOffloat2[b] = (this.a12 * f1 + this.a22 * f3 + this.a32) / f2;
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\common\PerspectiveTransform.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */