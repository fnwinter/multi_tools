package com.king.camera.scan.config;

import androidx.camera.core.CameraSelector;
import androidx.camera.core.ImageAnalysis;
import androidx.camera.core.Preview;

public class CameraConfig {
  public CameraSelector options(CameraSelector.Builder paramBuilder) {
    return paramBuilder.build();
  }
  
  public ImageAnalysis options(ImageAnalysis.Builder paramBuilder) {
    return paramBuilder.build();
  }
  
  public Preview options(Preview.Builder paramBuilder) {
    return paramBuilder.build();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\king\camera\scan\config\CameraConfig.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */