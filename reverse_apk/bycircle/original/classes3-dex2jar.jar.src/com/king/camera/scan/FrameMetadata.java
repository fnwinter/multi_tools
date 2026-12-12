package com.king.camera.scan;

public class FrameMetadata {
  private final int height;
  
  private final int rotation;
  
  private final int width;
  
  public FrameMetadata(int paramInt1, int paramInt2, int paramInt3) {
    this.width = paramInt1;
    this.height = paramInt2;
    this.rotation = paramInt3;
  }
  
  public int getHeight() {
    return this.height;
  }
  
  public int getRotation() {
    return this.rotation;
  }
  
  public int getWidth() {
    return this.width;
  }
  
  public String toString() {
    return "FrameMetadata{width=" + this.width + ", height=" + this.height + ", rotation=" + this.rotation + '}';
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\king\camera\scan\FrameMetadata.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */