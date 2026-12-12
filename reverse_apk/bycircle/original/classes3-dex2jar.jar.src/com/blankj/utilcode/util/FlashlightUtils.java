package com.blankj.utilcode.util;

import android.graphics.SurfaceTexture;
import android.hardware.Camera;
import android.util.Log;
import java.io.IOException;

public final class FlashlightUtils {
  private static Camera mCamera;
  
  private static SurfaceTexture mSurfaceTexture;
  
  private FlashlightUtils() {
    throw new UnsupportedOperationException("u can't instantiate me...");
  }
  
  public static void destroy() {
    Camera camera = mCamera;
    if (camera == null)
      return; 
    camera.release();
    mSurfaceTexture = null;
    mCamera = null;
  }
  
  private static boolean init() {
    if (mCamera == null)
      try {
        mCamera = Camera.open(0);
        SurfaceTexture surfaceTexture = new SurfaceTexture();
        this(0);
        mSurfaceTexture = surfaceTexture;
      } finally {
        Exception exception = null;
        Log.e("FlashlightUtils", "init failed: ", exception);
      }  
    if (mCamera == null) {
      Log.e("FlashlightUtils", "init failed.");
      return false;
    } 
    return true;
  }
  
  public static boolean isFlashlightEnable() {
    return Utils.getApp().getPackageManager().hasSystemFeature("android.hardware.camera.flash");
  }
  
  public static boolean isFlashlightOn() {
    return !init() ? false : "torch".equals(mCamera.getParameters().getFlashMode());
  }
  
  public static void setFlashlightStatus(boolean paramBoolean) {
    if (!init())
      return; 
    Camera.Parameters parameters = mCamera.getParameters();
    if (paramBoolean) {
      if (!"torch".equals(parameters.getFlashMode()))
        try {
          mCamera.setPreviewTexture(mSurfaceTexture);
          mCamera.startPreview();
          parameters.setFlashMode("torch");
          mCamera.setParameters(parameters);
        } catch (IOException iOException) {
          iOException.printStackTrace();
        }  
    } else if (!"off".equals(iOException.getFlashMode())) {
      iOException.setFlashMode("off");
      mCamera.setParameters((Camera.Parameters)iOException);
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\blank\\utilcod\\util\FlashlightUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */