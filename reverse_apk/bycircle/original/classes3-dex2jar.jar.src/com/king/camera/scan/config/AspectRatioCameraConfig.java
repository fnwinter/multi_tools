package com.king.camera.scan.config;

import android.content.Context;
import android.util.DisplayMetrics;
import androidx.camera.core.CameraSelector;
import androidx.camera.core.ImageAnalysis;
import androidx.camera.core.Preview;
import com.king.logx.LogX;

@Deprecated
public class AspectRatioCameraConfig extends CameraConfig {
  private int mAspectRatio;
  
  public AspectRatioCameraConfig(Context paramContext) {
    initTargetAspectRatio(paramContext);
  }
  
  private void initTargetAspectRatio(Context paramContext) {
    DisplayMetrics displayMetrics = paramContext.getResources().getDisplayMetrics();
    int i = displayMetrics.widthPixels;
    int j = displayMetrics.heightPixels;
    LogX.d("displayMetrics: %dx%d", new Object[] { Integer.valueOf(i), Integer.valueOf(j) });
    float f = Math.max(i, j) / Math.min(i, j);
    if (Math.abs(f - 1.3333334F) < Math.abs(f - 1.7777778F)) {
      this.mAspectRatio = 0;
    } else {
      this.mAspectRatio = 1;
    } 
    LogX.d("aspectRatio: %d", new Object[] { Integer.valueOf(this.mAspectRatio) });
  }
  
  public CameraSelector options(CameraSelector.Builder paramBuilder) {
    return super.options(paramBuilder);
  }
  
  public ImageAnalysis options(ImageAnalysis.Builder paramBuilder) {
    paramBuilder.setTargetAspectRatio(this.mAspectRatio);
    return super.options(paramBuilder);
  }
  
  public Preview options(Preview.Builder paramBuilder) {
    return super.options(paramBuilder);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\king\camera\scan\config\AspectRatioCameraConfig.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */