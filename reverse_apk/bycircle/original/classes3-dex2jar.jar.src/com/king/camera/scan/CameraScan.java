package com.king.camera.scan;

import android.content.Intent;
import android.os.Bundle;
import android.view.View;
import com.king.camera.scan.analyze.Analyzer;
import com.king.camera.scan.config.CameraConfig;

public abstract class CameraScan<T> implements ICamera, ICameraControl {
  public static final float ASPECT_RATIO_16_9 = 1.7777778F;
  
  public static final float ASPECT_RATIO_4_3 = 1.3333334F;
  
  public static int LENS_FACING_BACK = 1;
  
  public static int LENS_FACING_FRONT = 0;
  
  public static String SCAN_RESULT = "SCAN_RESULT";
  
  private boolean isNeedTouchZoom = true;
  
  protected Bundle mExtras;
  
  public static String parseScanResult(Intent paramIntent) {
    return (paramIntent != null) ? paramIntent.getStringExtra(SCAN_RESULT) : null;
  }
  
  public abstract CameraScan<T> bindFlashlightView(View paramView);
  
  public Bundle getExtras() {
    if (this.mExtras == null)
      this.mExtras = new Bundle(); 
    return this.mExtras;
  }
  
  protected boolean isNeedTouchZoom() {
    return this.isNeedTouchZoom;
  }
  
  public abstract CameraScan<T> setAnalyzeImage(boolean paramBoolean);
  
  public abstract CameraScan<T> setAnalyzer(Analyzer<T> paramAnalyzer);
  
  public abstract CameraScan<T> setAutoStopAnalyze(boolean paramBoolean);
  
  public abstract CameraScan<T> setBrightLightLux(float paramFloat);
  
  public abstract CameraScan<T> setCameraConfig(CameraConfig paramCameraConfig);
  
  public abstract CameraScan<T> setDarkLightLux(float paramFloat);
  
  public CameraScan<T> setNeedTouchZoom(boolean paramBoolean) {
    this.isNeedTouchZoom = paramBoolean;
    return this;
  }
  
  public abstract CameraScan<T> setOnScanResultCallback(OnScanResultCallback<T> paramOnScanResultCallback);
  
  public abstract CameraScan<T> setPlayBeep(boolean paramBoolean);
  
  public abstract CameraScan<T> setVibrate(boolean paramBoolean);
  
  public static interface OnScanResultCallback<T> {
    void onScanResultCallback(AnalyzeResult<T> param1AnalyzeResult);
    
    default void onScanResultFailure() {}
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\king\camera\scan\CameraScan.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */