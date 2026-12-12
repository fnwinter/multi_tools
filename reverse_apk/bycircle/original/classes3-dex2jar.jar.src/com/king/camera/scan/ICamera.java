package com.king.camera.scan;

import androidx.camera.core.Camera;

public interface ICamera {
  Camera getCamera();
  
  void release();
  
  void startCamera();
  
  void stopCamera();
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\king\camera\scan\ICamera.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */