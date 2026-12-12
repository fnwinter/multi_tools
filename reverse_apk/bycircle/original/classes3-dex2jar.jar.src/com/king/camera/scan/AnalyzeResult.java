package com.king.camera.scan;

import android.graphics.Bitmap;
import com.king.camera.scan.util.BitmapUtils;

public class AnalyzeResult<T> {
  private Bitmap bitmap;
  
  private final FrameMetadata frameMetadata;
  
  private final byte[] imageData;
  
  private final int imageFormat;
  
  private final T result;
  
  public AnalyzeResult(byte[] paramArrayOfbyte, int paramInt, FrameMetadata paramFrameMetadata, T paramT) {
    this.imageData = paramArrayOfbyte;
    this.imageFormat = paramInt;
    this.frameMetadata = paramFrameMetadata;
    this.result = paramT;
  }
  
  public Bitmap getBitmap() {
    if (this.imageFormat == 17) {
      if (this.bitmap == null)
        this.bitmap = BitmapUtils.getBitmap(this.imageData, this.frameMetadata); 
      return this.bitmap;
    } 
    throw new IllegalArgumentException("only support ImageFormat.NV21 for now.");
  }
  
  @Deprecated
  public int getBitmapHeight() {
    return getImageHeight();
  }
  
  @Deprecated
  public int getBitmapWidth() {
    return getImageWidth();
  }
  
  public FrameMetadata getFrameMetadata() {
    return this.frameMetadata;
  }
  
  public byte[] getImageData() {
    return this.imageData;
  }
  
  public int getImageFormat() {
    return this.imageFormat;
  }
  
  public int getImageHeight() {
    return (this.frameMetadata.getRotation() % 180 == 0) ? this.frameMetadata.getHeight() : this.frameMetadata.getWidth();
  }
  
  public int getImageWidth() {
    return (this.frameMetadata.getRotation() % 180 == 0) ? this.frameMetadata.getWidth() : this.frameMetadata.getHeight();
  }
  
  public T getResult() {
    return this.result;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\king\camera\scan\AnalyzeResult.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */