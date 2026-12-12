package com.google.zxing.pdf417.detector;

import com.google.zxing.ResultPoint;
import com.google.zxing.common.BitMatrix;
import java.util.List;

public final class PDF417DetectorResult {
  private final BitMatrix bits;
  
  private final List<ResultPoint[]> points;
  
  private final int rotation;
  
  public PDF417DetectorResult(BitMatrix paramBitMatrix, List<ResultPoint[]> paramList) {
    this(paramBitMatrix, paramList, 0);
  }
  
  public PDF417DetectorResult(BitMatrix paramBitMatrix, List<ResultPoint[]> paramList, int paramInt) {
    this.bits = paramBitMatrix;
    this.points = paramList;
    this.rotation = paramInt;
  }
  
  public BitMatrix getBits() {
    return this.bits;
  }
  
  public List<ResultPoint[]> getPoints() {
    return this.points;
  }
  
  public int getRotation() {
    return this.rotation;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\pdf417\detector\PDF417DetectorResult.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */