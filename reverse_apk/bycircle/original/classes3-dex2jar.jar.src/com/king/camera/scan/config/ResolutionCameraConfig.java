package com.king.camera.scan.config;

import android.content.Context;
import android.util.DisplayMetrics;
import android.util.Size;
import androidx.camera.core.CameraSelector;
import androidx.camera.core.ImageAnalysis;
import androidx.camera.core.Preview;
import com.king.logx.LogX;

@Deprecated
public class ResolutionCameraConfig extends CameraConfig {
  public static final int IMAGE_QUALITY_1080P = 1080;
  
  public static final int IMAGE_QUALITY_720P = 720;
  
  private Size mTargetSize;
  
  public ResolutionCameraConfig(Context paramContext) {
    this(paramContext, 1080);
  }
  
  public ResolutionCameraConfig(Context paramContext, int paramInt) {
    initTargetResolutionSize(paramContext, paramInt);
  }
  
  private void initTargetResolutionSize(Context paramContext, int paramInt) {
    DisplayMetrics displayMetrics = paramContext.getResources().getDisplayMetrics();
    int j = displayMetrics.widthPixels;
    int i = displayMetrics.heightPixels;
    LogX.d("displayMetrics: %dx%d", new Object[] { Integer.valueOf(j), Integer.valueOf(i) });
    if (j < i) {
      float f = i / j;
      paramInt = Math.min(j, paramInt);
      if (Math.abs(f - 1.3333334F) < Math.abs(f - 1.7777778F)) {
        this.mTargetSize = new Size(paramInt, Math.round(paramInt * 1.3333334F));
      } else {
        this.mTargetSize = new Size(paramInt, Math.round(paramInt * 1.7777778F));
      } 
    } else {
      paramInt = Math.min(i, paramInt);
      float f = j / i;
      if (Math.abs(f - 1.3333334F) < Math.abs(f - 1.7777778F)) {
        this.mTargetSize = new Size(Math.round(paramInt * 1.3333334F), paramInt);
      } else {
        this.mTargetSize = new Size(Math.round(paramInt * 1.7777778F), paramInt);
      } 
    } 
    LogX.d("targetSize: " + this.mTargetSize, new Object[0]);
  }
  
  public CameraSelector options(CameraSelector.Builder paramBuilder) {
    return super.options(paramBuilder);
  }
  
  public ImageAnalysis options(ImageAnalysis.Builder paramBuilder) {
    paramBuilder.setTargetResolution(this.mTargetSize);
    return super.options(paramBuilder);
  }
  
  public Preview options(Preview.Builder paramBuilder) {
    return super.options(paramBuilder);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\king\camera\scan\config\ResolutionCameraConfig.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */