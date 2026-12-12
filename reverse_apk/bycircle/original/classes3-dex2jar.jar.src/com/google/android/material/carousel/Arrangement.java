package com.google.android.material.carousel;

import androidx.core.math.MathUtils;

public final class Arrangement {
  private static final float MEDIUM_ITEM_FLEX_PERCENTAGE = 0.1F;
  
  final float cost;
  
  final int largeCount;
  
  float largeSize;
  
  int mediumCount;
  
  float mediumSize;
  
  final int priority;
  
  int smallCount;
  
  float smallSize;
  
  public Arrangement(int paramInt1, float paramFloat1, float paramFloat2, float paramFloat3, int paramInt2, float paramFloat4, int paramInt3, float paramFloat5, int paramInt4, float paramFloat6) {
    this.priority = paramInt1;
    this.smallSize = MathUtils.clamp(paramFloat1, paramFloat2, paramFloat3);
    this.smallCount = paramInt2;
    this.mediumSize = paramFloat4;
    this.mediumCount = paramInt3;
    this.largeSize = paramFloat5;
    this.largeCount = paramInt4;
    fit(paramFloat6, paramFloat2, paramFloat3, paramFloat5);
    this.cost = cost(paramFloat5);
  }
  
  private float calculateLargeSize(float paramFloat1, int paramInt1, float paramFloat2, int paramInt2, int paramInt3) {
    if (paramInt1 <= 0)
      paramFloat2 = 0.0F; 
    float f1 = paramInt1;
    float f2 = paramInt2 / 2.0F;
    return (paramFloat1 - (f1 + f2) * paramFloat2) / (paramInt3 + f2);
  }
  
  private float cost(float paramFloat) {
    return !isValid() ? Float.MAX_VALUE : (Math.abs(paramFloat - this.largeSize) * this.priority);
  }
  
  public static Arrangement findLowestCostArrangement(float paramFloat1, float paramFloat2, float paramFloat3, float paramFloat4, int[] paramArrayOfint1, float paramFloat5, int[] paramArrayOfint2, float paramFloat6, int[] paramArrayOfint3) {
    int i = paramArrayOfint3.length;
    Object object = null;
    byte b2 = 1;
    for (byte b1 = 0; b1 < i; b1++) {
      int k = paramArrayOfint3[b1];
      int j = paramArrayOfint2.length;
      for (byte b = 0; b < j; b++) {
        int n = paramArrayOfint2[b];
        int m = paramArrayOfint1.length;
        byte b3 = 0;
        while (true) {
          b2++;
          b3++;
          object = SYNTHETIC_LOCAL_VARIABLE_19;
        } 
        continue;
      } 
    } 
    return (Arrangement)object;
  }
  
  private void fit(float paramFloat1, float paramFloat2, float paramFloat3, float paramFloat4) {
    float f = paramFloat1 - getSpace();
    int i = this.smallCount;
    if (i > 0 && f > 0.0F) {
      paramFloat2 = this.smallSize;
      this.smallSize = paramFloat2 + Math.min(f / i, paramFloat3 - paramFloat2);
    } else if (i > 0 && f < 0.0F) {
      paramFloat3 = this.smallSize;
      this.smallSize = paramFloat3 + Math.max(f / i, paramFloat2 - paramFloat3);
    } 
    i = this.smallCount;
    if (i > 0) {
      paramFloat2 = this.smallSize;
    } else {
      paramFloat2 = 0.0F;
    } 
    this.smallSize = paramFloat2;
    paramFloat2 = calculateLargeSize(paramFloat1, i, paramFloat2, this.mediumCount, this.largeCount);
    this.largeSize = paramFloat2;
    paramFloat1 = (this.smallSize + paramFloat2) / 2.0F;
    this.mediumSize = paramFloat1;
    i = this.mediumCount;
    if (i > 0 && paramFloat2 != paramFloat4) {
      paramFloat2 = (paramFloat4 - paramFloat2) * this.largeCount;
      paramFloat3 = i;
      paramFloat1 = Math.min(Math.abs(paramFloat2), paramFloat1 * 0.1F * paramFloat3);
      if (paramFloat2 > 0.0F) {
        this.mediumSize -= paramFloat1 / this.mediumCount;
        this.largeSize += paramFloat1 / this.largeCount;
      } else {
        this.mediumSize += paramFloat1 / this.mediumCount;
        this.largeSize -= paramFloat1 / this.largeCount;
      } 
    } 
  }
  
  private float getSpace() {
    return this.largeSize * this.largeCount + this.mediumSize * this.mediumCount + this.smallSize * this.smallCount;
  }
  
  private boolean isValid() {
    int i = this.largeCount;
    boolean bool1 = false;
    boolean bool2 = false;
    if (i > 0 && this.smallCount > 0 && this.mediumCount > 0) {
      float f2 = this.largeSize;
      float f1 = this.mediumSize;
      bool1 = bool2;
      if (f2 > f1) {
        bool1 = bool2;
        if (f1 > this.smallSize)
          bool1 = true; 
      } 
      return bool1;
    } 
    if (i > 0 && this.smallCount > 0) {
      if (this.largeSize > this.smallSize)
        bool1 = true; 
      return bool1;
    } 
    return true;
  }
  
  int getItemCount() {
    return this.smallCount + this.mediumCount + this.largeCount;
  }
  
  public String toString() {
    return "Arrangement [priority=" + this.priority + ", smallCount=" + this.smallCount + ", smallSize=" + this.smallSize + ", mediumCount=" + this.mediumCount + ", mediumSize=" + this.mediumSize + ", largeCount=" + this.largeCount + ", largeSize=" + this.largeSize + ", cost=" + this.cost + "]";
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\carousel\Arrangement.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */