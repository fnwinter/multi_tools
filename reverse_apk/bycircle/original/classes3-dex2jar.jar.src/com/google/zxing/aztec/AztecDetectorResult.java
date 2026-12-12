package com.google.zxing.aztec;

import com.google.zxing.ResultPoint;
import com.google.zxing.common.BitMatrix;
import com.google.zxing.common.DetectorResult;

public final class AztecDetectorResult extends DetectorResult {
  private final boolean compact;
  
  private final int errorsCorrected;
  
  private final int nbDatablocks;
  
  private final int nbLayers;
  
  public AztecDetectorResult(BitMatrix paramBitMatrix, ResultPoint[] paramArrayOfResultPoint, boolean paramBoolean, int paramInt1, int paramInt2) {
    this(paramBitMatrix, paramArrayOfResultPoint, paramBoolean, paramInt1, paramInt2, 0);
  }
  
  public AztecDetectorResult(BitMatrix paramBitMatrix, ResultPoint[] paramArrayOfResultPoint, boolean paramBoolean, int paramInt1, int paramInt2, int paramInt3) {
    super(paramBitMatrix, paramArrayOfResultPoint);
    this.compact = paramBoolean;
    this.nbDatablocks = paramInt1;
    this.nbLayers = paramInt2;
    this.errorsCorrected = paramInt3;
  }
  
  public int getErrorsCorrected() {
    return this.errorsCorrected;
  }
  
  public int getNbDatablocks() {
    return this.nbDatablocks;
  }
  
  public int getNbLayers() {
    return this.nbLayers;
  }
  
  public boolean isCompact() {
    return this.compact;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\aztec\AztecDetectorResult.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */