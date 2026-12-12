package com.king.camera.scan.util;

import android.content.ContentResolver;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Matrix;
import android.graphics.Rect;
import android.graphics.YuvImage;
import android.media.ExifInterface;
import android.media.Image;
import android.net.Uri;
import android.provider.MediaStore;
import androidx.camera.core.ImageProxy;
import com.king.camera.scan.FrameMetadata;
import com.king.logx.LogX;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.nio.ByteBuffer;

public class BitmapUtils {
  private BitmapUtils() {
    throw new AssertionError();
  }
  
  private static boolean areUVPlanesNV21(Image.Plane[] paramArrayOfPlane, int paramInt1, int paramInt2) {
    boolean bool = true;
    ByteBuffer byteBuffer2 = paramArrayOfPlane[1].getBuffer();
    ByteBuffer byteBuffer1 = paramArrayOfPlane[2].getBuffer();
    int j = byteBuffer1.position();
    int i = byteBuffer2.limit();
    byteBuffer1.position(j + 1);
    byteBuffer2.limit(i - 1);
    if (byteBuffer1.remaining() != paramInt1 * paramInt2 * 2 / 4 - 2 || byteBuffer1.compareTo(byteBuffer2) != 0)
      bool = false; 
    byteBuffer1.position(j);
    byteBuffer2.limit(i);
    return bool;
  }
  
  public static Bitmap getBitmap(ImageProxy paramImageProxy) {
    return getBitmap(ByteBuffer.wrap(yuv420ThreePlanesToNV21(paramImageProxy.getImage().getPlanes(), paramImageProxy.getWidth(), paramImageProxy.getHeight())), paramImageProxy.getWidth(), paramImageProxy.getHeight(), paramImageProxy.getImageInfo().getRotationDegrees());
  }
  
  public static Bitmap getBitmap(ByteBuffer paramByteBuffer, int paramInt1, int paramInt2, int paramInt3) {
    paramByteBuffer.rewind();
    int i = paramByteBuffer.limit();
    byte[] arrayOfByte = new byte[i];
    paramByteBuffer.get(arrayOfByte, 0, i);
    try {
      YuvImage yuvImage = new YuvImage();
      this(arrayOfByte, 17, paramInt1, paramInt2, null);
      ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
      this();
      Rect rect = new Rect();
      this(0, 0, paramInt1, paramInt2);
      yuvImage.compressToJpeg(rect, 80, byteArrayOutputStream);
      null = BitmapFactory.decodeByteArray(byteArrayOutputStream.toByteArray(), 0, byteArrayOutputStream.size());
      byteArrayOutputStream.close();
      return rotateBitmap(null, paramInt3, false, false);
    } catch (Exception exception) {
      LogX.e(exception);
      return null;
    } 
  }
  
  public static Bitmap getBitmap(byte[] paramArrayOfbyte, FrameMetadata paramFrameMetadata) {
    return getBitmap(ByteBuffer.wrap(paramArrayOfbyte), paramFrameMetadata.getWidth(), paramFrameMetadata.getHeight(), paramFrameMetadata.getRotation());
  }
  
  public static Bitmap getBitmapFromContentUri(ContentResolver paramContentResolver, Uri paramUri) throws IOException {
    Bitmap bitmap = MediaStore.Images.Media.getBitmap(paramContentResolver, paramUri);
    if (bitmap == null)
      return null; 
    int i = getExifOrientationTag(paramContentResolver, paramUri);
    short s1 = -90;
    boolean bool2 = false;
    boolean bool3 = false;
    boolean bool1 = true;
    short s2 = s1;
    switch (i) {
      default:
        bool2 = bool3;
        s1 = 0;
        bool1 = false;
        return rotateBitmap(bitmap, s1, bool2, bool1);
      case 6:
        s1 = 90;
      case 5:
        s2 = 90;
      case 7:
        bool1 = false;
        bool2 = true;
        s1 = s2;
        return rotateBitmap(bitmap, s1, bool2, bool1);
      case 4:
        s1 = 0;
        return rotateBitmap(bitmap, s1, bool2, bool1);
      case 3:
        s1 = 180;
      case 8:
        bool1 = false;
        return rotateBitmap(bitmap, s1, bool2, bool1);
      case 2:
        break;
    } 
    bool2 = true;
    s1 = 0;
    bool1 = false;
    return rotateBitmap(bitmap, s1, bool2, bool1);
  }
  
  private static int getExifOrientationTag(ContentResolver paramContentResolver, Uri paramUri) {
    if (!"content".equals(paramUri.getScheme()) && !"file".equals(paramUri.getScheme()))
      return 0; 
    try {
      InputStream inputStream = paramContentResolver.openInputStream(paramUri);
      if (inputStream == null) {
        if (inputStream != null)
          inputStream.close(); 
        return 0;
      } 
      try {
        ExifInterface exifInterface = new ExifInterface();
        this(inputStream);
        return exifInterface.getAttributeInt("Orientation", 1);
      } finally {
        if (inputStream != null)
          try {
            inputStream.close();
          } finally {
            inputStream = null;
          }  
      } 
    } catch (IOException iOException) {
      LogX.e(iOException, "failed to open file to read rotation meta data: " + paramUri, new Object[0]);
      return 0;
    } 
  }
  
  private static Bitmap rotateBitmap(Bitmap paramBitmap, int paramInt, boolean paramBoolean1, boolean paramBoolean2) {
    float f1;
    Matrix matrix = new Matrix();
    matrix.postRotate(paramInt);
    float f2 = -1.0F;
    if (paramBoolean1) {
      f1 = -1.0F;
    } else {
      f1 = 1.0F;
    } 
    if (!paramBoolean2)
      f2 = 1.0F; 
    matrix.postScale(f1, f2);
    Bitmap bitmap = Bitmap.createBitmap(paramBitmap, 0, 0, paramBitmap.getWidth(), paramBitmap.getHeight(), matrix, true);
    if (bitmap != paramBitmap)
      paramBitmap.recycle(); 
    return bitmap;
  }
  
  private static void unpackPlane(Image.Plane paramPlane, int paramInt1, int paramInt2, byte[] paramArrayOfbyte, int paramInt3, int paramInt4) {
    ByteBuffer byteBuffer = paramPlane.getBuffer();
    byteBuffer.rewind();
    int i = (byteBuffer.limit() + paramPlane.getRowStride() - 1) / paramPlane.getRowStride();
    if (i == 0)
      return; 
    int j = paramInt1 / paramInt2 / i;
    paramInt2 = 0;
    paramInt1 = 0;
    while (paramInt2 < i) {
      byte b = 0;
      int k = paramInt1;
      while (b < j) {
        paramArrayOfbyte[paramInt3] = byteBuffer.get(k);
        paramInt3 += paramInt4;
        k += paramPlane.getPixelStride();
        b++;
      } 
      paramInt1 += paramPlane.getRowStride();
      paramInt2++;
    } 
  }
  
  public static byte[] yuv420ThreePlanesToNV21(Image.Plane[] paramArrayOfPlane, int paramInt1, int paramInt2) {
    int i = paramInt1 * paramInt2;
    byte[] arrayOfByte = new byte[i / 4 * 2 + i];
    if (areUVPlanesNV21(paramArrayOfPlane, paramInt1, paramInt2)) {
      paramArrayOfPlane[0].getBuffer().get(arrayOfByte, 0, i);
      ByteBuffer byteBuffer = paramArrayOfPlane[1].getBuffer();
      paramArrayOfPlane[2].getBuffer().get(arrayOfByte, i, 1);
      byteBuffer.get(arrayOfByte, i + 1, i * 2 / 4 - 1);
    } else {
      unpackPlane(paramArrayOfPlane[0], paramInt1, paramInt2, arrayOfByte, 0, 1);
      unpackPlane(paramArrayOfPlane[1], paramInt1, paramInt2, arrayOfByte, i + 1, 2);
      unpackPlane(paramArrayOfPlane[2], paramInt1, paramInt2, arrayOfByte, i, 2);
    } 
    return arrayOfByte;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\king\camera\sca\\util\BitmapUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */