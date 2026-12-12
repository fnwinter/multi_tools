package com.google.zxing.qrcode.decoder;

import com.google.zxing.ResultPoint;

public final class QRCodeDecoderMetaData {
  private final boolean mirrored;
  
  QRCodeDecoderMetaData(boolean paramBoolean) {
    this.mirrored = paramBoolean;
  }
  
  public void applyMirroredCorrection(ResultPoint[] paramArrayOfResultPoint) {
    if (this.mirrored && paramArrayOfResultPoint != null && paramArrayOfResultPoint.length >= 3) {
      ResultPoint resultPoint = paramArrayOfResultPoint[0];
      paramArrayOfResultPoint[0] = paramArrayOfResultPoint[2];
      paramArrayOfResultPoint[2] = resultPoint;
    } 
  }
  
  public boolean isMirrored() {
    return this.mirrored;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\qrcode\decoder\QRCodeDecoderMetaData.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */