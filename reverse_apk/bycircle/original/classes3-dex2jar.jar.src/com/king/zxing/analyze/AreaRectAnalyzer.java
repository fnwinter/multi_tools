package com.king.zxing.analyze;

import android.graphics.Rect;
import com.google.zxing.DecodeHintType;
import com.google.zxing.Result;
import com.king.zxing.DecodeConfig;
import com.king.zxing.DecodeFormatManager;
import java.util.Map;

public abstract class AreaRectAnalyzer extends ImageAnalyzer {
  boolean isMultiDecode = true;
  
  private int mAreaRectHorizontalOffset = 0;
  
  private float mAreaRectRatio = 0.8F;
  
  private int mAreaRectVerticalOffset = 0;
  
  DecodeConfig mDecodeConfig;
  
  Map<DecodeHintType, ?> mHints;
  
  public AreaRectAnalyzer(DecodeConfig paramDecodeConfig) {
    this.mDecodeConfig = paramDecodeConfig;
    if (paramDecodeConfig != null) {
      this.mHints = paramDecodeConfig.getHints();
      this.isMultiDecode = paramDecodeConfig.isMultiDecode();
      this.mAreaRectRatio = paramDecodeConfig.getAreaRectRatio();
      this.mAreaRectHorizontalOffset = paramDecodeConfig.getAreaRectHorizontalOffset();
      this.mAreaRectVerticalOffset = paramDecodeConfig.getAreaRectVerticalOffset();
    } else {
      this.mHints = DecodeFormatManager.DEFAULT_HINTS;
    } 
  }
  
  public Result analyze(byte[] paramArrayOfbyte, int paramInt1, int paramInt2) {
    DecodeConfig decodeConfig = this.mDecodeConfig;
    if (decodeConfig != null) {
      if (decodeConfig.isFullAreaScan())
        return analyze(paramArrayOfbyte, paramInt1, paramInt2, 0, 0, paramInt1, paramInt2); 
      Rect rect = this.mDecodeConfig.getAnalyzeAreaRect();
      if (rect != null)
        return analyze(paramArrayOfbyte, paramInt1, paramInt2, rect.left, rect.top, rect.width(), rect.height()); 
    } 
    int i = (int)(Math.min(paramInt1, paramInt2) * this.mAreaRectRatio);
    return analyze(paramArrayOfbyte, paramInt1, paramInt2, (paramInt1 - i) / 2 + this.mAreaRectHorizontalOffset, (paramInt2 - i) / 2 + this.mAreaRectVerticalOffset, i, i);
  }
  
  public abstract Result analyze(byte[] paramArrayOfbyte, int paramInt1, int paramInt2, int paramInt3, int paramInt4, int paramInt5, int paramInt6);
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\king\zxing\analyze\AreaRectAnalyzer.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */