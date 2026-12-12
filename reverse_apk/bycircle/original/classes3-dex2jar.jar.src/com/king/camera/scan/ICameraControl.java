package com.king.camera.scan;

public interface ICameraControl {
  void enableTorch(boolean paramBoolean);
  
  boolean hasFlashUnit();
  
  boolean isTorchEnabled();
  
  void lineZoomIn();
  
  void lineZoomOut();
  
  void lineZoomTo(float paramFloat);
  
  void zoomIn();
  
  void zoomOut();
  
  void zoomTo(float paramFloat);
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\king\camera\scan\ICameraControl.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */