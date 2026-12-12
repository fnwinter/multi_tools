package com.yalantis.ucrop.util;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.Matrix;
import android.graphics.Point;
import android.net.Uri;
import android.os.AsyncTask;
import android.util.Log;
import android.view.WindowManager;
import com.yalantis.ucrop.callback.BitmapLoadCallback;
import com.yalantis.ucrop.task.BitmapLoadTask;
import java.io.Closeable;
import java.io.IOException;
import java.io.InputStream;

public class BitmapLoadUtils {
  private static final String CONTENT_SCHEME = "content";
  
  private static final int MAX_BITMAP_SIZE = 104857600;
  
  private static final String TAG = "BitmapLoadUtils";
  
  @Deprecated
  public static int calculateInSampleSize(BitmapFactory.Options paramOptions, int paramInt1, int paramInt2) {
    int k = paramOptions.outHeight;
    int m = paramOptions.outWidth;
    int j = 1;
    byte b = 1;
    int i = b;
    if (k <= paramInt2)
      if (m > paramInt1) {
        i = b;
      } else {
        return j;
      }  
    while (true) {
      if (k / i <= paramInt2) {
        j = i;
        if (m / i > paramInt1)
          continue; 
        return j;
      } 
      continue;
      i *= 2;
    } 
  }
  
  public static int calculateMaxBitmapSize(Context paramContext) {
    WindowManager windowManager = (WindowManager)paramContext.getSystemService("window");
    Point point = new Point();
    if (windowManager != null)
      windowManager.getDefaultDisplay().getSize(point); 
    int i = point.x;
    int j = point.y;
    j = (int)Math.sqrt(Math.pow(i, 2.0D) + Math.pow(j, 2.0D));
    Canvas canvas = new Canvas();
    int k = Math.min(canvas.getMaximumBitmapWidth(), canvas.getMaximumBitmapHeight());
    i = j;
    if (k > 0)
      i = Math.min(j, k); 
    k = EglUtils.getMaxTextureSize();
    j = i;
    if (k > 0)
      j = Math.min(i, k); 
    Log.d("BitmapLoadUtils", "maxBitmapSize: " + j);
    return j;
  }
  
  public static boolean checkSize(Bitmap paramBitmap, BitmapFactory.Options paramOptions) {
    boolean bool;
    if (paramBitmap != null) {
      bool = paramBitmap.getByteCount();
    } else {
      bool = false;
    } 
    if (bool > getTotalMemory()) {
      paramOptions.inSampleSize *= 2;
      return true;
    } 
    return false;
  }
  
  public static void close(Closeable paramCloseable) {
    if (paramCloseable != null && paramCloseable instanceof Closeable)
      try {
        paramCloseable.close();
      } catch (IOException iOException) {} 
  }
  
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
  
  public static void decodeBitmapInBackground(Context paramContext, Uri paramUri1, Uri paramUri2, int paramInt1, int paramInt2, BitmapLoadCallback paramBitmapLoadCallback) {
    (new BitmapLoadTask(paramContext, paramUri1, paramUri2, paramInt1, paramInt2, paramBitmapLoadCallback)).executeOnExecutor(AsyncTask.THREAD_POOL_EXECUTOR, (Object[])new Void[0]);
  }
  
  public static int exifToDegrees(int paramInt) {
    switch (paramInt) {
      default:
        return 0;
      case 7:
      case 8:
        return 270;
      case 5:
      case 6:
        return 90;
      case 3:
      case 4:
        break;
    } 
    return 180;
  }
  
  public static int exifToTranslation(int paramInt) {
    if (paramInt != 2 && paramInt != 7 && paramInt != 4 && paramInt != 5) {
      paramInt = 1;
    } else {
      paramInt = -1;
    } 
    return paramInt;
  }
  
  public static int getExifOrientation(Context paramContext, Uri paramUri) {
    int j = 0;
    int i = j;
    try {
      InputStream inputStream = paramContext.getContentResolver().openInputStream(paramUri);
      if (inputStream == null)
        return 0; 
      i = j;
      ImageHeaderParser imageHeaderParser = new ImageHeaderParser();
      i = j;
      this(inputStream);
      i = j;
      j = imageHeaderParser.getOrientation();
      i = j;
      close(inputStream);
      i = j;
    } catch (IOException iOException) {
      Log.e("BitmapLoadUtils", "getExifOrientation: " + paramUri.toString(), iOException);
    } 
    return i;
  }
  
  public static int[] getMaxImageSize(Context paramContext, Uri paramUri) {
    if (FileUtils.isHasHttp(paramUri.toString()))
      return new int[] { 0, 0 }; 
    BitmapFactory.Options options = new BitmapFactory.Options();
    options.inJustDecodeBounds = true;
    try {
      BitmapFactory.decodeStream(paramContext.getContentResolver().openInputStream(paramUri), null, options);
      options.inSampleSize = computeSize(options.outWidth, options.outHeight);
    } catch (Exception exception) {
      exception.printStackTrace();
    } 
    options.inJustDecodeBounds = false;
    boolean bool = false;
    Bitmap bitmap = null;
    while (true) {
      Bitmap bitmap1 = bitmap;
      if (!bool) {
        Bitmap bitmap2 = bitmap1;
        bitmap = bitmap1;
        try {
          InputStream inputStream = paramContext.getContentResolver().openInputStream(paramUri);
          try {
            Bitmap bitmap3 = BitmapFactory.decodeStream(inputStream, null, options);
            bitmap2 = bitmap3;
            bitmap = bitmap3;
            close(inputStream);
          } finally {
            bitmap2 = bitmap1;
            bitmap = bitmap1;
            close(inputStream);
            bitmap2 = bitmap1;
            bitmap = bitmap1;
          } 
        } catch (OutOfMemoryError outOfMemoryError) {
          Log.e("BitmapLoadUtils", "doInBackground: BitmapFactory.decodeFileDescriptor: ", outOfMemoryError);
          options.inSampleSize *= 2;
        } catch (IOException iOException) {
          Log.e("BitmapLoadUtils", "doInBackground: ImageDecoder.createSource: ", iOException);
          OutOfMemoryError outOfMemoryError1 = outOfMemoryError;
        } 
        continue;
      } 
      return (bitmap1 == null) ? new int[] { 0, 0 } : new int[] { bitmap1.getWidth(), bitmap1.getHeight() };
    } 
  }
  
  public static long getTotalMemory() {
    long l2 = Runtime.getRuntime().totalMemory();
    long l1 = l2;
    if (l2 > 104857600L)
      l1 = 104857600L; 
    return l1;
  }
  
  public static boolean hasContentScheme(Uri paramUri) {
    boolean bool;
    if (paramUri != null && "content".equals(paramUri.getScheme())) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public static Bitmap transformBitmap(Bitmap paramBitmap, Matrix paramMatrix) {
    try {
      Bitmap bitmap = Bitmap.createBitmap(paramBitmap, 0, 0, paramBitmap.getWidth(), paramBitmap.getHeight(), paramMatrix, true);
      boolean bool = paramBitmap.sameAs(bitmap);
      if (!bool)
        paramBitmap = bitmap; 
    } catch (OutOfMemoryError outOfMemoryError) {
      Log.e("BitmapLoadUtils", "transformBitmap: ", outOfMemoryError);
    } 
    return paramBitmap;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\yalanti\\ucro\\util\BitmapLoadUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */