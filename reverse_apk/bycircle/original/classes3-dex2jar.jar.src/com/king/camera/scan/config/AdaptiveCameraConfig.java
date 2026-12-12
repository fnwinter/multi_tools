package com.king.camera.scan.config;

import android.content.Context;
import android.util.DisplayMetrics;
import android.util.Size;
import androidx.camera.core.CameraSelector;
import androidx.camera.core.ImageAnalysis;
import androidx.camera.core.Preview;
import androidx.camera.core.resolutionselector.AspectRatioStrategy;
import androidx.camera.core.resolutionselector.ResolutionSelector;
import androidx.camera.core.resolutionselector.ResolutionStrategy;
import com.king.logx.LogX;
import java.util.ArrayList;
import java.util.List;

public class AdaptiveCameraConfig extends CameraConfig {
  private static final int IMAGE_QUALITY_1080P = 1080;
  
  private static final int IMAGE_QUALITY_1440P = 1440;
  
  private static final int IMAGE_QUALITY_480P = 480;
  
  private static final int IMAGE_QUALITY_720P = 720;
  
  private int mAnalysisQuality;
  
  private Size mAnalysisTargetSize;
  
  private AspectRatioStrategy mAspectRatioStrategy;
  
  private int mPreviewQuality;
  
  private Size mPreviewTargetSize;
  
  public AdaptiveCameraConfig(Context paramContext) {
    initAdaptiveCameraConfig(paramContext);
  }
  
  private ResolutionSelector createAnalysisResolutionSelector() {
    return (new ResolutionSelector.Builder()).setAspectRatioStrategy(this.mAspectRatioStrategy).setResolutionStrategy(new ResolutionStrategy(this.mAnalysisTargetSize, 1)).setResolutionFilter(new AdaptiveCameraConfig$$ExternalSyntheticLambda0(this)).build();
  }
  
  private ResolutionSelector createPreviewResolutionSelector() {
    return (new ResolutionSelector.Builder()).setAspectRatioStrategy(this.mAspectRatioStrategy).setResolutionStrategy(new ResolutionStrategy(this.mPreviewTargetSize, 1)).setResolutionFilter(new AdaptiveCameraConfig$$ExternalSyntheticLambda1(this)).build();
  }
  
  private void initAdaptiveCameraConfig(Context paramContext) {
    DisplayMetrics displayMetrics = paramContext.getResources().getDisplayMetrics();
    int j = displayMetrics.widthPixels;
    int k = displayMetrics.heightPixels;
    LogX.d("displayMetrics: %dx%d", new Object[] { Integer.valueOf(j), Integer.valueOf(k) });
    int i = Runtime.getRuntime().availableProcessors();
    LogX.d("processors: %d", new Object[] { Integer.valueOf(i) });
    if (j < k) {
      float f = k / j;
      if (Math.abs(f - 1.3333334F) < Math.abs(f - 1.7777778F)) {
        this.mAspectRatioStrategy = AspectRatioStrategy.RATIO_4_3_FALLBACK_AUTO_STRATEGY;
      } else {
        this.mAspectRatioStrategy = AspectRatioStrategy.RATIO_16_9_FALLBACK_AUTO_STRATEGY;
      } 
      if (j >= 1080) {
        this.mPreviewQuality = 1080;
      } else {
        this.mPreviewQuality = Math.max(j, 720);
      } 
      k = this.mPreviewQuality;
      this.mPreviewTargetSize = new Size(k, Math.round(k * f));
      if (j >= 1440 && i >= 8) {
        this.mAnalysisQuality = 1080;
      } else if (j > 720) {
        this.mAnalysisQuality = 720;
      } else {
        this.mAnalysisQuality = 480;
      } 
      i = this.mAnalysisQuality;
      this.mAnalysisTargetSize = new Size(i, Math.round(i * f));
    } else {
      float f = j / k;
      if (Math.abs(f - 1.3333334F) < Math.abs(f - 1.7777778F)) {
        this.mAspectRatioStrategy = AspectRatioStrategy.RATIO_4_3_FALLBACK_AUTO_STRATEGY;
      } else {
        this.mAspectRatioStrategy = AspectRatioStrategy.RATIO_16_9_FALLBACK_AUTO_STRATEGY;
      } 
      if (k >= 1080) {
        this.mPreviewQuality = 1080;
      } else {
        this.mPreviewQuality = Math.max(k, 720);
      } 
      this.mPreviewTargetSize = new Size(Math.round(this.mPreviewQuality * f), this.mPreviewQuality);
      if (k >= 1440 && i >= 8) {
        this.mAnalysisQuality = 1080;
      } else if (k > 720) {
        this.mAnalysisQuality = 720;
      } else {
        this.mAnalysisQuality = 480;
      } 
      this.mAnalysisTargetSize = new Size(Math.round(this.mAnalysisQuality * f), this.mAnalysisQuality);
    } 
  }
  
  public CameraSelector options(CameraSelector.Builder paramBuilder) {
    return super.options(paramBuilder);
  }
  
  public ImageAnalysis options(ImageAnalysis.Builder paramBuilder) {
    paramBuilder.setResolutionSelector(createAnalysisResolutionSelector());
    return super.options(paramBuilder);
  }
  
  public Preview options(Preview.Builder paramBuilder) {
    paramBuilder.setResolutionSelector(createPreviewResolutionSelector());
    return super.options(paramBuilder);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\king\camera\scan\config\AdaptiveCameraConfig.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */