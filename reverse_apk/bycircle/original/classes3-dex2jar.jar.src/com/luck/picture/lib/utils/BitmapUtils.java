package com.luck.picture.lib.utils;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Matrix;
import android.net.Uri;
import androidx.exifinterface.media.ExifInterface;
import com.luck.picture.lib.basic.PictureContentResolver;
import com.luck.picture.lib.config.PictureMimeType;
import java.io.Closeable;
import java.io.FileOutputStream;
import java.io.InputStream;

public class BitmapUtils {
  private static final int ARGB_8888_MEMORY_BYTE = 4;
  
  private static final int MAX_BITMAP_SIZE = 104857600;
  
  public static int computeSize(int paramInt1, int paramInt2) {
    boolean bool = true;
    int i = paramInt1;
    if (paramInt1 % 2 == 1)
      i = paramInt1 + 1; 
    paramInt1 = paramInt2;
    if (paramInt2 % 2 == 1)
      paramInt1 = paramInt2 + 1; 
    paramInt2 = Math.max(i, paramInt1);
    float f = Math.min(i, paramInt1) / paramInt2;
    if (f <= 1.0F && f > 0.5625D)
      return (paramInt2 < 1664) ? 1 : ((paramInt2 < 4990) ? 2 : ((paramInt2 > 4990 && paramInt2 < 10240) ? 4 : (paramInt2 / 1280))); 
    double d = f;
    if (d <= 0.5625D && d > 0.5D) {
      paramInt1 = paramInt2 / 1280;
      if (paramInt1 == 0)
        paramInt1 = bool; 
      return paramInt1;
    } 
    return (int)Math.ceil(paramInt2 / 1280.0D / d);
  }
  
  public static int[] getMaxImageSize(int paramInt1, int paramInt2) {
    int j = -1;
    if (paramInt1 == 0 && paramInt2 == 0)
      return new int[] { -1, -1 }; 
    int i = computeSize(paramInt1, paramInt2);
    long l = getTotalMemory();
    boolean bool = false;
    int k = -1;
    while (!bool) {
      j = paramInt1 / i;
      k = paramInt2 / i;
      if ((j * k * 4) > l) {
        i *= 2;
        continue;
      } 
      bool = true;
    } 
    return new int[] { j, k };
  }
  
  public static long getTotalMemory() {
    long l2 = Runtime.getRuntime().totalMemory();
    long l1 = l2;
    if (l2 > 104857600L)
      l1 = 104857600L; 
    return l1;
  }
  
  public static int readPictureDegree(Context paramContext, String paramString) {
    Context context1;
    Context context2;
    InputStream inputStream4 = null;
    InputStream inputStream3 = null;
    Context context3 = null;
    InputStream inputStream1 = inputStream4;
    InputStream inputStream2 = inputStream3;
    try {
      ExifInterface exifInterface;
      if (PictureMimeType.isContent(paramString)) {
        inputStream1 = inputStream4;
        inputStream2 = inputStream3;
        InputStream inputStream = PictureContentResolver.openInputStream(paramContext, Uri.parse(paramString));
        inputStream1 = inputStream;
        inputStream2 = inputStream;
        exifInterface = new ExifInterface();
        inputStream1 = inputStream;
        inputStream2 = inputStream;
        this(inputStream);
      } else {
        inputStream1 = inputStream4;
        inputStream2 = inputStream3;
        exifInterface = new ExifInterface((String)exifInterface);
        paramContext = context3;
      } 
      context1 = paramContext;
      context2 = paramContext;
      int i = exifInterface.getAttributeInt("Orientation", 1);
      if (i != 3) {
        if (i != 6) {
          if (i != 8) {
            PictureFileUtils.close((Closeable)paramContext);
            return 0;
          } 
          PictureFileUtils.close((Closeable)paramContext);
          return 270;
        } 
        PictureFileUtils.close((Closeable)paramContext);
        return 90;
      } 
      PictureFileUtils.close((Closeable)paramContext);
      return 180;
    } catch (Exception exception) {
      context1 = context2;
      exception.printStackTrace();
      PictureFileUtils.close((Closeable)context2);
      return 0;
    } finally {}
    PictureFileUtils.close((Closeable)context1);
    throw paramContext;
  }
  
  public static void rotateImage(Context paramContext, String paramString) {
    Context context;
    Object object2 = null;
    InputStream inputStream1 = null;
    InputStream inputStream2 = null;
    InputStream inputStream3 = null;
    Object object1 = null;
    try {
      InputStream inputStream5;
      int i = readPictureDegree(paramContext, paramString);
      if (i > 0) {
        Context context1;
        BitmapFactory.Options options = new BitmapFactory.Options();
        this();
        options.inJustDecodeBounds = true;
        if (PictureMimeType.isContent(paramString)) {
          inputStream1 = PictureContentResolver.openInputStream(paramContext, Uri.parse(paramString));
          inputStream2 = inputStream1;
          inputStream3 = inputStream1;
          try {
            BitmapFactory.decodeStream(inputStream1, null, options);
            inputStream2 = inputStream1;
            inputStream3 = inputStream1;
          } catch (Exception exception) {
          
          } finally {
            paramString = null;
            paramContext = null;
            inputStream3 = null;
            inputStream1 = inputStream2;
            inputStream2 = inputStream3;
            inputStream3 = inputStream2;
          } 
        } else {
          BitmapFactory.decodeFile(paramString, (BitmapFactory.Options)context1);
          inputStream1 = null;
          inputStream2 = inputStream1;
          inputStream3 = inputStream1;
        } 
      } else {
        paramContext = null;
        inputStream3 = null;
        inputStream5 = inputStream1;
      } 
    } catch (Exception exception) {
    
    } finally {
      paramString = null;
      Object object = null;
      paramContext = null;
      Context context1 = context;
    } 
  }
  
  public static Bitmap rotatingImage(Bitmap paramBitmap, int paramInt) {
    Matrix matrix = new Matrix();
    matrix.postRotate(paramInt);
    return Bitmap.createBitmap(paramBitmap, 0, 0, paramBitmap.getWidth(), paramBitmap.getHeight(), matrix, true);
  }
  
  private static void saveBitmapFile(Bitmap paramBitmap, FileOutputStream paramFileOutputStream) {
    // Byte code:
    //   0: aconst_null
    //   1: astore #4
    //   3: aconst_null
    //   4: astore #5
    //   6: aload #5
    //   8: astore_2
    //   9: new java/io/ByteArrayOutputStream
    //   12: astore_3
    //   13: aload #5
    //   15: astore_2
    //   16: aload_3
    //   17: invokespecial <init> : ()V
    //   20: aload_0
    //   21: getstatic android/graphics/Bitmap$CompressFormat.JPEG : Landroid/graphics/Bitmap$CompressFormat;
    //   24: bipush #60
    //   26: aload_1
    //   27: invokevirtual compress : (Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z
    //   30: pop
    //   31: aload_1
    //   32: aload_3
    //   33: invokevirtual toByteArray : ()[B
    //   36: invokevirtual write : ([B)V
    //   39: aload_1
    //   40: invokevirtual flush : ()V
    //   43: aload_1
    //   44: invokevirtual close : ()V
    //   47: aload_1
    //   48: invokestatic close : (Ljava/io/Closeable;)V
    //   51: aload_3
    //   52: invokestatic close : (Ljava/io/Closeable;)V
    //   55: goto -> 94
    //   58: astore_0
    //   59: aload_3
    //   60: astore_2
    //   61: goto -> 95
    //   64: astore_2
    //   65: aload_3
    //   66: astore_0
    //   67: aload_2
    //   68: astore_3
    //   69: goto -> 80
    //   72: astore_0
    //   73: goto -> 95
    //   76: astore_3
    //   77: aload #4
    //   79: astore_0
    //   80: aload_0
    //   81: astore_2
    //   82: aload_3
    //   83: invokevirtual printStackTrace : ()V
    //   86: aload_1
    //   87: invokestatic close : (Ljava/io/Closeable;)V
    //   90: aload_0
    //   91: invokestatic close : (Ljava/io/Closeable;)V
    //   94: return
    //   95: aload_1
    //   96: invokestatic close : (Ljava/io/Closeable;)V
    //   99: aload_2
    //   100: invokestatic close : (Ljava/io/Closeable;)V
    //   103: aload_0
    //   104: athrow
    // Exception table:
    //   from	to	target	type
    //   9	13	76	java/lang/Exception
    //   9	13	72	finally
    //   16	20	76	java/lang/Exception
    //   16	20	72	finally
    //   20	47	64	java/lang/Exception
    //   20	47	58	finally
    //   82	86	72	finally
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\luck\picture\li\\utils\BitmapUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */