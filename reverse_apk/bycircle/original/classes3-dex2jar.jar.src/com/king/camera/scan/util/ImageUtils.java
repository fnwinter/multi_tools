package com.king.camera.scan.util;

import androidx.camera.core.ImageProxy;
import java.nio.ByteBuffer;

public class ImageUtils {
  private ImageUtils() {
    throw new AssertionError();
  }
  
  public static void yuv_420_888toNv21(ImageProxy paramImageProxy, byte[] paramArrayOfbyte) {
    ImageProxy.PlaneProxy planeProxy1 = paramImageProxy.getPlanes()[0];
    ImageProxy.PlaneProxy planeProxy2 = paramImageProxy.getPlanes()[1];
    ImageProxy.PlaneProxy planeProxy3 = paramImageProxy.getPlanes()[2];
    ByteBuffer byteBuffer3 = planeProxy1.getBuffer();
    ByteBuffer byteBuffer2 = planeProxy2.getBuffer();
    ByteBuffer byteBuffer1 = planeProxy3.getBuffer();
    byteBuffer3.rewind();
    byteBuffer2.rewind();
    byteBuffer1.rewind();
    int j = byteBuffer3.remaining();
    byte b = 0;
    int i = 0;
    while (b < paramImageProxy.getHeight()) {
      byteBuffer3.get(paramArrayOfbyte, i, paramImageProxy.getWidth());
      i += paramImageProxy.getWidth();
      byteBuffer3.position(Math.min(j, byteBuffer3.position() - paramImageProxy.getWidth() + planeProxy1.getRowStride()));
      b++;
    } 
    int i2 = paramImageProxy.getHeight() / 2;
    int n = paramImageProxy.getWidth() / 2;
    int i3 = planeProxy3.getRowStride();
    int k = planeProxy2.getRowStride();
    int m = planeProxy3.getPixelStride();
    int i1 = planeProxy2.getPixelStride();
    byte[] arrayOfByte2 = new byte[i3];
    byte[] arrayOfByte1 = new byte[k];
    for (b = 0; b < i2; b++) {
      byteBuffer1.get(arrayOfByte2, 0, Math.min(i3, byteBuffer1.remaining()));
      byteBuffer2.get(arrayOfByte1, 0, Math.min(k, byteBuffer2.remaining()));
      byte b1 = 0;
      int i4 = 0;
      j = i4;
      while (b1 < n) {
        paramArrayOfbyte[i] = arrayOfByte2[i4];
        int i5 = i + 2;
        paramArrayOfbyte[i + 1] = arrayOfByte1[j];
        i4 += m;
        j += i1;
        b1++;
        i = i5;
      } 
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\king\camera\sca\\util\ImageUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */