package com.google.android.material.canvas;

import android.graphics.Canvas;
import android.graphics.RectF;

public class CanvasCompat {
  public static int saveLayerAlpha(Canvas paramCanvas, float paramFloat1, float paramFloat2, float paramFloat3, float paramFloat4, int paramInt) {
    return paramCanvas.saveLayerAlpha(paramFloat1, paramFloat2, paramFloat3, paramFloat4, paramInt);
  }
  
  public static int saveLayerAlpha(Canvas paramCanvas, RectF paramRectF, int paramInt) {
    return paramCanvas.saveLayerAlpha(paramRectF, paramInt);
  }
  
  public static interface CanvasOperation {
    void run(Canvas param1Canvas);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\canvas\CanvasCompat.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */