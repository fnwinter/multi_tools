package com.blankj.utilcode.util;

import android.content.Context;
import android.content.res.Resources;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.BitmapShader;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.ColorMatrix;
import android.graphics.ColorMatrixColorFilter;
import android.graphics.LinearGradient;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffColorFilter;
import android.graphics.PorterDuffXfermode;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.Xfermode;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.media.ExifInterface;
import android.renderscript.Allocation;
import android.renderscript.Element;
import android.renderscript.RenderScript;
import android.renderscript.ScriptIntrinsicBlur;
import android.view.View;
import androidx.core.content.ContextCompat;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileDescriptor;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;

public final class ImageUtils {
  private ImageUtils() {
    throw new UnsupportedOperationException("u can't instantiate me...");
  }
  
  private static Bitmap addBorder(Bitmap paramBitmap, float paramFloat1, int paramInt, boolean paramBoolean1, float paramFloat2, boolean paramBoolean2) {
    return addBorder(paramBitmap, paramFloat1, paramInt, paramBoolean1, new float[] { paramFloat2, paramFloat2, paramFloat2, paramFloat2, paramFloat2, paramFloat2, paramFloat2, paramFloat2 }, paramBoolean2);
  }
  
  private static Bitmap addBorder(Bitmap paramBitmap, float paramFloat, int paramInt, boolean paramBoolean1, float[] paramArrayOffloat, boolean paramBoolean2) {
    if (isEmptyBitmap(paramBitmap))
      return null; 
    if (!paramBoolean2)
      paramBitmap = paramBitmap.copy(paramBitmap.getConfig(), true); 
    int i = paramBitmap.getWidth();
    int j = paramBitmap.getHeight();
    Canvas canvas = new Canvas(paramBitmap);
    Paint paint = new Paint(1);
    paint.setColor(paramInt);
    paint.setStyle(Paint.Style.STROKE);
    paint.setStrokeWidth(paramFloat);
    if (paramBoolean1) {
      float f = Math.min(i, j) / 2.0F;
      paramFloat /= 2.0F;
      canvas.drawCircle(i / 2.0F, j / 2.0F, f - paramFloat, paint);
    } else {
      RectF rectF = new RectF(0.0F, 0.0F, i, j);
      paramFloat /= 2.0F;
      rectF.inset(paramFloat, paramFloat);
      Path path = new Path();
      path.addRoundRect(rectF, paramArrayOffloat, Path.Direction.CW);
      canvas.drawPath(path, paint);
    } 
    return paramBitmap;
  }
  
  public static Bitmap addCircleBorder(Bitmap paramBitmap, float paramFloat, int paramInt) {
    return addBorder(paramBitmap, paramFloat, paramInt, true, 0.0F, false);
  }
  
  public static Bitmap addCircleBorder(Bitmap paramBitmap, float paramFloat, int paramInt, boolean paramBoolean) {
    return addBorder(paramBitmap, paramFloat, paramInt, true, 0.0F, paramBoolean);
  }
  
  public static Bitmap addCornerBorder(Bitmap paramBitmap, float paramFloat1, int paramInt, float paramFloat2) {
    return addBorder(paramBitmap, paramFloat1, paramInt, false, paramFloat2, false);
  }
  
  public static Bitmap addCornerBorder(Bitmap paramBitmap, float paramFloat1, int paramInt, float paramFloat2, boolean paramBoolean) {
    return addBorder(paramBitmap, paramFloat1, paramInt, false, paramFloat2, paramBoolean);
  }
  
  public static Bitmap addCornerBorder(Bitmap paramBitmap, float paramFloat, int paramInt, float[] paramArrayOffloat) {
    return addBorder(paramBitmap, paramFloat, paramInt, false, paramArrayOffloat, false);
  }
  
  public static Bitmap addCornerBorder(Bitmap paramBitmap, float paramFloat, int paramInt, float[] paramArrayOffloat, boolean paramBoolean) {
    return addBorder(paramBitmap, paramFloat, paramInt, false, paramArrayOffloat, paramBoolean);
  }
  
  public static Bitmap addImageWatermark(Bitmap paramBitmap1, Bitmap paramBitmap2, int paramInt1, int paramInt2, int paramInt3) {
    return addImageWatermark(paramBitmap1, paramBitmap2, paramInt1, paramInt2, paramInt3, false);
  }
  
  public static Bitmap addImageWatermark(Bitmap paramBitmap1, Bitmap paramBitmap2, int paramInt1, int paramInt2, int paramInt3, boolean paramBoolean) {
    if (isEmptyBitmap(paramBitmap1))
      return null; 
    Bitmap bitmap = paramBitmap1.copy(paramBitmap1.getConfig(), true);
    if (!isEmptyBitmap(paramBitmap2)) {
      Paint paint = new Paint(1);
      Canvas canvas = new Canvas(bitmap);
      paint.setAlpha(paramInt3);
      canvas.drawBitmap(paramBitmap2, paramInt1, paramInt2, paint);
    } 
    if (paramBoolean && !paramBitmap1.isRecycled() && bitmap != paramBitmap1)
      paramBitmap1.recycle(); 
    return bitmap;
  }
  
  public static Bitmap addReflection(Bitmap paramBitmap, int paramInt) {
    return addReflection(paramBitmap, paramInt, false);
  }
  
  public static Bitmap addReflection(Bitmap paramBitmap, int paramInt, boolean paramBoolean) {
    if (isEmptyBitmap(paramBitmap))
      return null; 
    int i = paramBitmap.getWidth();
    int j = paramBitmap.getHeight();
    Matrix matrix = new Matrix();
    matrix.preScale(1.0F, -1.0F);
    Bitmap bitmap1 = Bitmap.createBitmap(paramBitmap, 0, j - paramInt, i, paramInt, matrix, false);
    Bitmap bitmap2 = Bitmap.createBitmap(i, j + paramInt, paramBitmap.getConfig());
    Canvas canvas = new Canvas(bitmap2);
    canvas.drawBitmap(paramBitmap, 0.0F, 0.0F, null);
    float f = j;
    canvas.drawBitmap(bitmap1, 0.0F, f, null);
    Paint paint = new Paint(1);
    paint.setShader((Shader)new LinearGradient(0.0F, j, 0.0F, bitmap2.getHeight(), 1895825407, 16777215, Shader.TileMode.MIRROR));
    paint.setXfermode((Xfermode)new PorterDuffXfermode(PorterDuff.Mode.DST_IN));
    canvas.drawRect(0.0F, f, i, bitmap2.getHeight(), paint);
    if (!bitmap1.isRecycled())
      bitmap1.recycle(); 
    if (paramBoolean && !paramBitmap.isRecycled() && bitmap2 != paramBitmap)
      paramBitmap.recycle(); 
    return bitmap2;
  }
  
  public static Bitmap addTextWatermark(Bitmap paramBitmap, String paramString, float paramFloat1, int paramInt, float paramFloat2, float paramFloat3, boolean paramBoolean) {
    if (isEmptyBitmap(paramBitmap) || paramString == null)
      return null; 
    Bitmap bitmap = paramBitmap.copy(paramBitmap.getConfig(), true);
    Paint paint = new Paint(1);
    Canvas canvas = new Canvas(bitmap);
    paint.setColor(paramInt);
    paint.setTextSize(paramFloat1);
    Rect rect = new Rect();
    paint.getTextBounds(paramString, 0, paramString.length(), rect);
    canvas.drawText(paramString, paramFloat2, paramFloat3 + paramFloat1, paint);
    if (paramBoolean && !paramBitmap.isRecycled() && bitmap != paramBitmap)
      paramBitmap.recycle(); 
    return bitmap;
  }
  
  public static Bitmap addTextWatermark(Bitmap paramBitmap, String paramString, int paramInt1, int paramInt2, float paramFloat1, float paramFloat2) {
    return addTextWatermark(paramBitmap, paramString, paramInt1, paramInt2, paramFloat1, paramFloat2, false);
  }
  
  public static byte[] bitmap2Bytes(Bitmap paramBitmap) {
    return bitmap2Bytes(paramBitmap, Bitmap.CompressFormat.PNG, 100);
  }
  
  public static byte[] bitmap2Bytes(Bitmap paramBitmap, Bitmap.CompressFormat paramCompressFormat, int paramInt) {
    if (paramBitmap == null)
      return null; 
    ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
    paramBitmap.compress(paramCompressFormat, paramInt, byteArrayOutputStream);
    return byteArrayOutputStream.toByteArray();
  }
  
  public static Drawable bitmap2Drawable(Bitmap paramBitmap) {
    BitmapDrawable bitmapDrawable;
    if (paramBitmap == null) {
      paramBitmap = null;
    } else {
      bitmapDrawable = new BitmapDrawable(Utils.getApp().getResources(), paramBitmap);
    } 
    return (Drawable)bitmapDrawable;
  }
  
  public static Bitmap bytes2Bitmap(byte[] paramArrayOfbyte) {
    return (paramArrayOfbyte == null || paramArrayOfbyte.length == 0) ? null : BitmapFactory.decodeByteArray(paramArrayOfbyte, 0, paramArrayOfbyte.length);
  }
  
  public static Drawable bytes2Drawable(byte[] paramArrayOfbyte) {
    return bitmap2Drawable(bytes2Bitmap(paramArrayOfbyte));
  }
  
  public static int calculateInSampleSize(BitmapFactory.Options paramOptions, int paramInt1, int paramInt2) {
    int k = paramOptions.outHeight;
    int i = paramOptions.outWidth;
    int j = 1;
    while (true) {
      if (k > paramInt2 || i > paramInt1) {
        k >>= 1;
        i >>= 1;
        j <<= 1;
        continue;
      } 
      return j;
    } 
  }
  
  public static Bitmap clip(Bitmap paramBitmap, int paramInt1, int paramInt2, int paramInt3, int paramInt4) {
    return clip(paramBitmap, paramInt1, paramInt2, paramInt3, paramInt4, false);
  }
  
  public static Bitmap clip(Bitmap paramBitmap, int paramInt1, int paramInt2, int paramInt3, int paramInt4, boolean paramBoolean) {
    if (isEmptyBitmap(paramBitmap))
      return null; 
    Bitmap bitmap = Bitmap.createBitmap(paramBitmap, paramInt1, paramInt2, paramInt3, paramInt4);
    if (paramBoolean && !paramBitmap.isRecycled() && bitmap != paramBitmap)
      paramBitmap.recycle(); 
    return bitmap;
  }
  
  public static byte[] compressByQuality(Bitmap paramBitmap, int paramInt) {
    return compressByQuality(paramBitmap, paramInt, false);
  }
  
  public static byte[] compressByQuality(Bitmap paramBitmap, int paramInt, boolean paramBoolean) {
    if (isEmptyBitmap(paramBitmap))
      return null; 
    ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
    paramBitmap.compress(Bitmap.CompressFormat.JPEG, paramInt, byteArrayOutputStream);
    byte[] arrayOfByte = byteArrayOutputStream.toByteArray();
    if (paramBoolean && !paramBitmap.isRecycled())
      paramBitmap.recycle(); 
    return arrayOfByte;
  }
  
  public static byte[] compressByQuality(Bitmap paramBitmap, long paramLong) {
    return compressByQuality(paramBitmap, paramLong, false);
  }
  
  public static byte[] compressByQuality(Bitmap paramBitmap, long paramLong, boolean paramBoolean) {
    byte[] arrayOfByte;
    boolean bool = isEmptyBitmap(paramBitmap);
    int j = 0;
    if (bool || paramLong <= 0L)
      return new byte[0]; 
    ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
    Bitmap.CompressFormat compressFormat = Bitmap.CompressFormat.JPEG;
    int i = 100;
    paramBitmap.compress(compressFormat, 100, byteArrayOutputStream);
    if (byteArrayOutputStream.size() <= paramLong) {
      arrayOfByte = byteArrayOutputStream.toByteArray();
    } else {
      arrayOfByte.reset();
      paramBitmap.compress(Bitmap.CompressFormat.JPEG, 0, (OutputStream)arrayOfByte);
      if (arrayOfByte.size() >= paramLong) {
        arrayOfByte = arrayOfByte.toByteArray();
      } else {
        int k = 0;
        while (j < i) {
          k = (j + i) / 2;
          arrayOfByte.reset();
          paramBitmap.compress(Bitmap.CompressFormat.JPEG, k, (OutputStream)arrayOfByte);
          int m = arrayOfByte.size() cmp paramLong;
          if (m == 0)
            break; 
          if (m > 0) {
            i = k - 1;
            continue;
          } 
          j = k + 1;
        } 
        if (i == k - 1) {
          arrayOfByte.reset();
          paramBitmap.compress(Bitmap.CompressFormat.JPEG, j, (OutputStream)arrayOfByte);
        } 
        arrayOfByte = arrayOfByte.toByteArray();
      } 
    } 
    if (paramBoolean && !paramBitmap.isRecycled())
      paramBitmap.recycle(); 
    return arrayOfByte;
  }
  
  public static Bitmap compressBySampleSize(Bitmap paramBitmap, int paramInt) {
    return compressBySampleSize(paramBitmap, paramInt, false);
  }
  
  public static Bitmap compressBySampleSize(Bitmap paramBitmap, int paramInt1, int paramInt2) {
    return compressBySampleSize(paramBitmap, paramInt1, paramInt2, false);
  }
  
  public static Bitmap compressBySampleSize(Bitmap paramBitmap, int paramInt1, int paramInt2, boolean paramBoolean) {
    if (isEmptyBitmap(paramBitmap))
      return null; 
    BitmapFactory.Options options = new BitmapFactory.Options();
    options.inJustDecodeBounds = true;
    ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
    paramBitmap.compress(Bitmap.CompressFormat.JPEG, 100, byteArrayOutputStream);
    byte[] arrayOfByte = byteArrayOutputStream.toByteArray();
    BitmapFactory.decodeByteArray(arrayOfByte, 0, arrayOfByte.length, options);
    options.inSampleSize = calculateInSampleSize(options, paramInt1, paramInt2);
    options.inJustDecodeBounds = false;
    if (paramBoolean && !paramBitmap.isRecycled())
      paramBitmap.recycle(); 
    return BitmapFactory.decodeByteArray(arrayOfByte, 0, arrayOfByte.length, options);
  }
  
  public static Bitmap compressBySampleSize(Bitmap paramBitmap, int paramInt, boolean paramBoolean) {
    if (isEmptyBitmap(paramBitmap))
      return null; 
    BitmapFactory.Options options = new BitmapFactory.Options();
    options.inSampleSize = paramInt;
    ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
    paramBitmap.compress(Bitmap.CompressFormat.JPEG, 100, byteArrayOutputStream);
    byte[] arrayOfByte = byteArrayOutputStream.toByteArray();
    if (paramBoolean && !paramBitmap.isRecycled())
      paramBitmap.recycle(); 
    return BitmapFactory.decodeByteArray(arrayOfByte, 0, arrayOfByte.length, options);
  }
  
  public static Bitmap compressByScale(Bitmap paramBitmap, float paramFloat1, float paramFloat2) {
    return scale(paramBitmap, paramFloat1, paramFloat2, false);
  }
  
  public static Bitmap compressByScale(Bitmap paramBitmap, float paramFloat1, float paramFloat2, boolean paramBoolean) {
    return scale(paramBitmap, paramFloat1, paramFloat2, paramBoolean);
  }
  
  public static Bitmap compressByScale(Bitmap paramBitmap, int paramInt1, int paramInt2) {
    return scale(paramBitmap, paramInt1, paramInt2, false);
  }
  
  public static Bitmap compressByScale(Bitmap paramBitmap, int paramInt1, int paramInt2, boolean paramBoolean) {
    return scale(paramBitmap, paramInt1, paramInt2, paramBoolean);
  }
  
  public static Bitmap drawColor(Bitmap paramBitmap, int paramInt) {
    return drawColor(paramBitmap, paramInt, false);
  }
  
  public static Bitmap drawColor(Bitmap paramBitmap, int paramInt, boolean paramBoolean) {
    if (isEmptyBitmap(paramBitmap))
      return null; 
    if (!paramBoolean)
      paramBitmap = paramBitmap.copy(paramBitmap.getConfig(), true); 
    (new Canvas(paramBitmap)).drawColor(paramInt, PorterDuff.Mode.DARKEN);
    return paramBitmap;
  }
  
  public static Bitmap drawable2Bitmap(Drawable paramDrawable) {
    Bitmap.Config config;
    if (paramDrawable == null)
      return null; 
    if (paramDrawable instanceof BitmapDrawable) {
      BitmapDrawable bitmapDrawable = (BitmapDrawable)paramDrawable;
      if (bitmapDrawable.getBitmap() != null)
        return bitmapDrawable.getBitmap(); 
    } 
    if (paramDrawable.getIntrinsicWidth() <= 0 || paramDrawable.getIntrinsicHeight() <= 0) {
      Bitmap.Config config1;
      if (paramDrawable.getOpacity() != -1) {
        config1 = Bitmap.Config.ARGB_8888;
      } else {
        config1 = Bitmap.Config.RGB_565;
      } 
      Bitmap bitmap1 = Bitmap.createBitmap(1, 1, config1);
      Canvas canvas1 = new Canvas(bitmap1);
      paramDrawable.setBounds(0, 0, canvas1.getWidth(), canvas1.getHeight());
      paramDrawable.draw(canvas1);
      return bitmap1;
    } 
    int j = paramDrawable.getIntrinsicWidth();
    int i = paramDrawable.getIntrinsicHeight();
    if (paramDrawable.getOpacity() != -1) {
      config = Bitmap.Config.ARGB_8888;
    } else {
      config = Bitmap.Config.RGB_565;
    } 
    Bitmap bitmap = Bitmap.createBitmap(j, i, config);
    Canvas canvas = new Canvas(bitmap);
    paramDrawable.setBounds(0, 0, canvas.getWidth(), canvas.getHeight());
    paramDrawable.draw(canvas);
    return bitmap;
  }
  
  public static byte[] drawable2Bytes(Drawable paramDrawable) {
    byte[] arrayOfByte;
    if (paramDrawable == null) {
      paramDrawable = null;
    } else {
      arrayOfByte = bitmap2Bytes(drawable2Bitmap(paramDrawable));
    } 
    return arrayOfByte;
  }
  
  public static byte[] drawable2Bytes(Drawable paramDrawable, Bitmap.CompressFormat paramCompressFormat, int paramInt) {
    byte[] arrayOfByte;
    if (paramDrawable == null) {
      paramDrawable = null;
    } else {
      arrayOfByte = bitmap2Bytes(drawable2Bitmap(paramDrawable), paramCompressFormat, paramInt);
    } 
    return arrayOfByte;
  }
  
  public static Bitmap fastBlur(Bitmap paramBitmap, float paramFloat1, float paramFloat2) {
    return fastBlur(paramBitmap, paramFloat1, paramFloat2, false, false);
  }
  
  public static Bitmap fastBlur(Bitmap paramBitmap, float paramFloat1, float paramFloat2, boolean paramBoolean) {
    return fastBlur(paramBitmap, paramFloat1, paramFloat2, paramBoolean, false);
  }
  
  public static Bitmap fastBlur(Bitmap paramBitmap, float paramFloat1, float paramFloat2, boolean paramBoolean1, boolean paramBoolean2) {
    if (isEmptyBitmap(paramBitmap))
      return null; 
    int i = paramBitmap.getWidth();
    int j = paramBitmap.getHeight();
    Matrix matrix = new Matrix();
    matrix.setScale(paramFloat1, paramFloat1);
    Bitmap bitmap1 = Bitmap.createBitmap(paramBitmap, 0, 0, paramBitmap.getWidth(), paramBitmap.getHeight(), matrix, true);
    Paint paint = new Paint(3);
    Canvas canvas = new Canvas();
    paint.setColorFilter((ColorFilter)new PorterDuffColorFilter(0, PorterDuff.Mode.SRC_ATOP));
    canvas.scale(paramFloat1, paramFloat1);
    canvas.drawBitmap(bitmap1, 0.0F, 0.0F, paint);
    bitmap1 = renderScriptBlur(bitmap1, paramFloat2, paramBoolean1);
    if (paramFloat1 == 1.0F || paramBoolean2) {
      if (paramBoolean1 && !paramBitmap.isRecycled() && bitmap1 != paramBitmap)
        paramBitmap.recycle(); 
      return bitmap1;
    } 
    Bitmap bitmap2 = Bitmap.createScaledBitmap(bitmap1, i, j, true);
    if (!bitmap1.isRecycled())
      bitmap1.recycle(); 
    if (paramBoolean1 && !paramBitmap.isRecycled() && bitmap2 != paramBitmap)
      paramBitmap.recycle(); 
    return bitmap2;
  }
  
  public static Bitmap getBitmap(int paramInt) {
    Drawable drawable = ContextCompat.getDrawable((Context)Utils.getApp(), paramInt);
    if (drawable == null)
      return null; 
    Canvas canvas = new Canvas();
    Bitmap bitmap = Bitmap.createBitmap(drawable.getIntrinsicWidth(), drawable.getIntrinsicHeight(), Bitmap.Config.ARGB_8888);
    canvas.setBitmap(bitmap);
    drawable.setBounds(0, 0, drawable.getIntrinsicWidth(), drawable.getIntrinsicHeight());
    drawable.draw(canvas);
    return bitmap;
  }
  
  public static Bitmap getBitmap(int paramInt1, int paramInt2, int paramInt3) {
    BitmapFactory.Options options = new BitmapFactory.Options();
    Resources resources = Utils.getApp().getResources();
    options.inJustDecodeBounds = true;
    BitmapFactory.decodeResource(resources, paramInt1, options);
    options.inSampleSize = calculateInSampleSize(options, paramInt2, paramInt3);
    options.inJustDecodeBounds = false;
    return BitmapFactory.decodeResource(resources, paramInt1, options);
  }
  
  public static Bitmap getBitmap(File paramFile) {
    return (paramFile == null) ? null : BitmapFactory.decodeFile(paramFile.getAbsolutePath());
  }
  
  public static Bitmap getBitmap(File paramFile, int paramInt1, int paramInt2) {
    if (paramFile == null)
      return null; 
    BitmapFactory.Options options = new BitmapFactory.Options();
    options.inJustDecodeBounds = true;
    BitmapFactory.decodeFile(paramFile.getAbsolutePath(), options);
    options.inSampleSize = calculateInSampleSize(options, paramInt1, paramInt2);
    options.inJustDecodeBounds = false;
    return BitmapFactory.decodeFile(paramFile.getAbsolutePath(), options);
  }
  
  public static Bitmap getBitmap(FileDescriptor paramFileDescriptor) {
    return (paramFileDescriptor == null) ? null : BitmapFactory.decodeFileDescriptor(paramFileDescriptor);
  }
  
  public static Bitmap getBitmap(FileDescriptor paramFileDescriptor, int paramInt1, int paramInt2) {
    if (paramFileDescriptor == null)
      return null; 
    BitmapFactory.Options options = new BitmapFactory.Options();
    options.inJustDecodeBounds = true;
    BitmapFactory.decodeFileDescriptor(paramFileDescriptor, null, options);
    options.inSampleSize = calculateInSampleSize(options, paramInt1, paramInt2);
    options.inJustDecodeBounds = false;
    return BitmapFactory.decodeFileDescriptor(paramFileDescriptor, null, options);
  }
  
  public static Bitmap getBitmap(InputStream paramInputStream) {
    return (paramInputStream == null) ? null : BitmapFactory.decodeStream(paramInputStream);
  }
  
  public static Bitmap getBitmap(InputStream paramInputStream, int paramInt1, int paramInt2) {
    if (paramInputStream == null)
      return null; 
    BitmapFactory.Options options = new BitmapFactory.Options();
    options.inJustDecodeBounds = true;
    BitmapFactory.decodeStream(paramInputStream, null, options);
    options.inSampleSize = calculateInSampleSize(options, paramInt1, paramInt2);
    options.inJustDecodeBounds = false;
    return BitmapFactory.decodeStream(paramInputStream, null, options);
  }
  
  public static Bitmap getBitmap(String paramString) {
    return UtilsBridge.isSpace(paramString) ? null : BitmapFactory.decodeFile(paramString);
  }
  
  public static Bitmap getBitmap(String paramString, int paramInt1, int paramInt2) {
    if (UtilsBridge.isSpace(paramString))
      return null; 
    BitmapFactory.Options options = new BitmapFactory.Options();
    options.inJustDecodeBounds = true;
    BitmapFactory.decodeFile(paramString, options);
    options.inSampleSize = calculateInSampleSize(options, paramInt1, paramInt2);
    options.inJustDecodeBounds = false;
    return BitmapFactory.decodeFile(paramString, options);
  }
  
  public static Bitmap getBitmap(byte[] paramArrayOfbyte, int paramInt) {
    return (paramArrayOfbyte.length == 0) ? null : BitmapFactory.decodeByteArray(paramArrayOfbyte, paramInt, paramArrayOfbyte.length);
  }
  
  public static Bitmap getBitmap(byte[] paramArrayOfbyte, int paramInt1, int paramInt2, int paramInt3) {
    if (paramArrayOfbyte.length == 0)
      return null; 
    BitmapFactory.Options options = new BitmapFactory.Options();
    options.inJustDecodeBounds = true;
    BitmapFactory.decodeByteArray(paramArrayOfbyte, paramInt1, paramArrayOfbyte.length, options);
    options.inSampleSize = calculateInSampleSize(options, paramInt2, paramInt3);
    options.inJustDecodeBounds = false;
    return BitmapFactory.decodeByteArray(paramArrayOfbyte, paramInt1, paramArrayOfbyte.length, options);
  }
  
  public static ImageType getImageType(File paramFile) {
    // Byte code:
    //   0: aconst_null
    //   1: astore_2
    //   2: aload_0
    //   3: ifnonnull -> 8
    //   6: aconst_null
    //   7: areturn
    //   8: new java/io/FileInputStream
    //   11: astore_1
    //   12: aload_1
    //   13: aload_0
    //   14: invokespecial <init> : (Ljava/io/File;)V
    //   17: aload_1
    //   18: astore_0
    //   19: aload_1
    //   20: invokestatic getImageType : (Ljava/io/InputStream;)Lcom/blankj/utilcode/util/ImageUtils$ImageType;
    //   23: astore_2
    //   24: aload_2
    //   25: ifnull -> 42
    //   28: aload_1
    //   29: invokevirtual close : ()V
    //   32: goto -> 40
    //   35: astore_0
    //   36: aload_0
    //   37: invokevirtual printStackTrace : ()V
    //   40: aload_2
    //   41: areturn
    //   42: aload_1
    //   43: invokevirtual close : ()V
    //   46: goto -> 84
    //   49: astore_2
    //   50: goto -> 62
    //   53: astore_0
    //   54: aload_2
    //   55: astore_1
    //   56: goto -> 91
    //   59: astore_2
    //   60: aconst_null
    //   61: astore_1
    //   62: aload_1
    //   63: astore_0
    //   64: aload_2
    //   65: invokevirtual printStackTrace : ()V
    //   68: aload_1
    //   69: ifnull -> 84
    //   72: aload_1
    //   73: invokevirtual close : ()V
    //   76: goto -> 84
    //   79: astore_0
    //   80: aload_0
    //   81: invokevirtual printStackTrace : ()V
    //   84: aconst_null
    //   85: areturn
    //   86: astore_2
    //   87: aload_0
    //   88: astore_1
    //   89: aload_2
    //   90: astore_0
    //   91: aload_1
    //   92: ifnull -> 107
    //   95: aload_1
    //   96: invokevirtual close : ()V
    //   99: goto -> 107
    //   102: astore_1
    //   103: aload_1
    //   104: invokevirtual printStackTrace : ()V
    //   107: aload_0
    //   108: athrow
    // Exception table:
    //   from	to	target	type
    //   8	17	59	java/io/IOException
    //   8	17	53	finally
    //   19	24	49	java/io/IOException
    //   19	24	86	finally
    //   28	32	35	java/io/IOException
    //   42	46	79	java/io/IOException
    //   64	68	86	finally
    //   72	76	79	java/io/IOException
    //   95	99	102	java/io/IOException
  }
  
  private static ImageType getImageType(InputStream paramInputStream) {
    ImageType imageType = null;
    if (paramInputStream == null)
      return null; 
    try {
      byte[] arrayOfByte = new byte[12];
      if (paramInputStream.read(arrayOfByte) != -1)
        imageType = getImageType(arrayOfByte); 
      return imageType;
    } catch (IOException iOException) {
      iOException.printStackTrace();
      return null;
    } 
  }
  
  public static ImageType getImageType(String paramString) {
    return getImageType(UtilsBridge.getFileByPath(paramString));
  }
  
  private static ImageType getImageType(byte[] paramArrayOfbyte) {
    String str = UtilsBridge.bytes2HexString(paramArrayOfbyte).toUpperCase();
    return str.contains("FFD8FF") ? ImageType.TYPE_JPG : (str.contains("89504E47") ? ImageType.TYPE_PNG : (str.contains("47494638") ? ImageType.TYPE_GIF : ((str.contains("49492A00") || str.contains("4D4D002A")) ? ImageType.TYPE_TIFF : (str.contains("424D") ? ImageType.TYPE_BMP : ((str.startsWith("52494646") && str.endsWith("57454250")) ? ImageType.TYPE_WEBP : ((str.contains("00000100") || str.contains("00000200")) ? ImageType.TYPE_ICO : ImageType.TYPE_UNKNOWN))))));
  }
  
  public static int getRotateDegree(String paramString) {
    try {
      ExifInterface exifInterface = new ExifInterface();
      this(paramString);
      int i = exifInterface.getAttributeInt("Orientation", 1);
      return (i != 3) ? ((i != 6) ? ((i != 8) ? 0 : 270) : 90) : 180;
    } catch (IOException iOException) {
      iOException.printStackTrace();
      return -1;
    } 
  }
  
  public static int[] getSize(File paramFile) {
    if (paramFile == null)
      return new int[] { 0, 0 }; 
    BitmapFactory.Options options = new BitmapFactory.Options();
    options.inJustDecodeBounds = true;
    BitmapFactory.decodeFile(paramFile.getAbsolutePath(), options);
    return new int[] { options.outWidth, options.outHeight };
  }
  
  public static int[] getSize(String paramString) {
    return getSize(UtilsBridge.getFileByPath(paramString));
  }
  
  private static boolean isBMP(byte[] paramArrayOfbyte) {
    int i = paramArrayOfbyte.length;
    boolean bool2 = false;
    boolean bool1 = bool2;
    if (i >= 2) {
      bool1 = bool2;
      if (paramArrayOfbyte[0] == 66) {
        bool1 = bool2;
        if (paramArrayOfbyte[1] == 77)
          bool1 = true; 
      } 
    } 
    return bool1;
  }
  
  private static boolean isEmptyBitmap(Bitmap paramBitmap) {
    return (paramBitmap == null || paramBitmap.getWidth() == 0 || paramBitmap.getHeight() == 0);
  }
  
  private static boolean isGIF(byte[] paramArrayOfbyte) {
    // Byte code:
    //   0: aload_0
    //   1: arraylength
    //   2: istore_1
    //   3: iconst_0
    //   4: istore_3
    //   5: iload_3
    //   6: istore_2
    //   7: iload_1
    //   8: bipush #6
    //   10: if_icmplt -> 83
    //   13: iload_3
    //   14: istore_2
    //   15: aload_0
    //   16: iconst_0
    //   17: baload
    //   18: bipush #71
    //   20: if_icmpne -> 83
    //   23: iload_3
    //   24: istore_2
    //   25: aload_0
    //   26: iconst_1
    //   27: baload
    //   28: bipush #73
    //   30: if_icmpne -> 83
    //   33: iload_3
    //   34: istore_2
    //   35: aload_0
    //   36: iconst_2
    //   37: baload
    //   38: bipush #70
    //   40: if_icmpne -> 83
    //   43: iload_3
    //   44: istore_2
    //   45: aload_0
    //   46: iconst_3
    //   47: baload
    //   48: bipush #56
    //   50: if_icmpne -> 83
    //   53: aload_0
    //   54: iconst_4
    //   55: baload
    //   56: istore_1
    //   57: iload_1
    //   58: bipush #55
    //   60: if_icmpeq -> 71
    //   63: iload_3
    //   64: istore_2
    //   65: iload_1
    //   66: bipush #57
    //   68: if_icmpne -> 83
    //   71: iload_3
    //   72: istore_2
    //   73: aload_0
    //   74: iconst_5
    //   75: baload
    //   76: bipush #97
    //   78: if_icmpne -> 83
    //   81: iconst_1
    //   82: istore_2
    //   83: iload_2
    //   84: ireturn
  }
  
  public static boolean isImage(File paramFile) {
    return (paramFile == null || !paramFile.exists()) ? false : isImage(paramFile.getPath());
  }
  
  public static boolean isImage(String paramString) {
    boolean bool1;
    boolean bool2 = false;
    try {
      BitmapFactory.Options options = new BitmapFactory.Options();
      this();
      options.inJustDecodeBounds = true;
      BitmapFactory.decodeFile(paramString, options);
      bool1 = bool2;
      if (options.outWidth > 0) {
        int i = options.outHeight;
        bool1 = bool2;
        if (i > 0)
          bool1 = true; 
      } 
    } catch (Exception exception) {
      bool1 = bool2;
    } 
    return bool1;
  }
  
  private static boolean isJPEG(byte[] paramArrayOfbyte) {
    int i = paramArrayOfbyte.length;
    boolean bool2 = false;
    boolean bool1 = bool2;
    if (i >= 2) {
      bool1 = bool2;
      if (paramArrayOfbyte[0] == -1) {
        bool1 = bool2;
        if (paramArrayOfbyte[1] == -40)
          bool1 = true; 
      } 
    } 
    return bool1;
  }
  
  private static boolean isPNG(byte[] paramArrayOfbyte) {
    int i = paramArrayOfbyte.length;
    boolean bool2 = false;
    boolean bool1 = bool2;
    if (i >= 8) {
      bool1 = bool2;
      if (paramArrayOfbyte[0] == -119) {
        bool1 = bool2;
        if (paramArrayOfbyte[1] == 80) {
          bool1 = bool2;
          if (paramArrayOfbyte[2] == 78) {
            bool1 = bool2;
            if (paramArrayOfbyte[3] == 71) {
              bool1 = bool2;
              if (paramArrayOfbyte[4] == 13) {
                bool1 = bool2;
                if (paramArrayOfbyte[5] == 10) {
                  bool1 = bool2;
                  if (paramArrayOfbyte[6] == 26) {
                    bool1 = bool2;
                    if (paramArrayOfbyte[7] == 10)
                      bool1 = true; 
                  } 
                } 
              } 
            } 
          } 
        } 
      } 
    } 
    return bool1;
  }
  
  public static Bitmap renderScriptBlur(Bitmap paramBitmap, float paramFloat) {
    return renderScriptBlur(paramBitmap, paramFloat, false);
  }
  
  public static Bitmap renderScriptBlur(Bitmap paramBitmap, float paramFloat, boolean paramBoolean) {
    RenderScript renderScript;
    if (paramBoolean) {
      null = paramBitmap;
    } else {
      null = paramBitmap.copy(paramBitmap.getConfig(), true);
    } 
    paramBitmap = null;
    try {
      RenderScript renderScript1 = RenderScript.create((Context)Utils.getApp());
      renderScript = renderScript1;
      RenderScript.RSMessageHandler rSMessageHandler = new RenderScript.RSMessageHandler();
      renderScript = renderScript1;
      this();
      renderScript = renderScript1;
      renderScript1.setMessageHandler(rSMessageHandler);
      renderScript = renderScript1;
      Allocation allocation1 = Allocation.createFromBitmap(renderScript1, null, Allocation.MipmapControl.MIPMAP_NONE, 1);
      renderScript = renderScript1;
      Allocation allocation2 = Allocation.createTyped(renderScript1, allocation1.getType());
      renderScript = renderScript1;
      ScriptIntrinsicBlur scriptIntrinsicBlur = ScriptIntrinsicBlur.create(renderScript1, Element.U8_4(renderScript1));
      renderScript = renderScript1;
      scriptIntrinsicBlur.setInput(allocation1);
      renderScript = renderScript1;
      scriptIntrinsicBlur.setRadius(paramFloat);
      renderScript = renderScript1;
      scriptIntrinsicBlur.forEach(allocation2);
      renderScript = renderScript1;
      allocation2.copyTo(null);
      return null;
    } finally {
      if (renderScript != null)
        renderScript.destroy(); 
    } 
  }
  
  public static Bitmap rotate(Bitmap paramBitmap, int paramInt, float paramFloat1, float paramFloat2) {
    return rotate(paramBitmap, paramInt, paramFloat1, paramFloat2, false);
  }
  
  public static Bitmap rotate(Bitmap paramBitmap, int paramInt, float paramFloat1, float paramFloat2, boolean paramBoolean) {
    if (isEmptyBitmap(paramBitmap))
      return null; 
    if (paramInt == 0)
      return paramBitmap; 
    Matrix matrix = new Matrix();
    matrix.setRotate(paramInt, paramFloat1, paramFloat2);
    Bitmap bitmap = Bitmap.createBitmap(paramBitmap, 0, 0, paramBitmap.getWidth(), paramBitmap.getHeight(), matrix, true);
    if (paramBoolean && !paramBitmap.isRecycled() && bitmap != paramBitmap)
      paramBitmap.recycle(); 
    return bitmap;
  }
  
  public static boolean save(Bitmap paramBitmap, File paramFile, Bitmap.CompressFormat paramCompressFormat) {
    return save(paramBitmap, paramFile, paramCompressFormat, 100, false);
  }
  
  public static boolean save(Bitmap paramBitmap, File paramFile, Bitmap.CompressFormat paramCompressFormat, int paramInt) {
    return save(paramBitmap, paramFile, paramCompressFormat, paramInt, false);
  }
  
  public static boolean save(Bitmap paramBitmap, File paramFile, Bitmap.CompressFormat paramCompressFormat, int paramInt, boolean paramBoolean) {
    // Byte code:
    //   0: aload_0
    //   1: invokestatic isEmptyBitmap : (Landroid/graphics/Bitmap;)Z
    //   4: istore #7
    //   6: iconst_0
    //   7: istore #5
    //   9: iconst_0
    //   10: istore #6
    //   12: iload #7
    //   14: ifeq -> 29
    //   17: ldc_w 'ImageUtils'
    //   20: ldc_w 'bitmap is empty.'
    //   23: invokestatic e : (Ljava/lang/String;Ljava/lang/String;)I
    //   26: pop
    //   27: iconst_0
    //   28: ireturn
    //   29: aload_0
    //   30: invokevirtual isRecycled : ()Z
    //   33: ifeq -> 48
    //   36: ldc_w 'ImageUtils'
    //   39: ldc_w 'bitmap is recycled.'
    //   42: invokestatic e : (Ljava/lang/String;Ljava/lang/String;)I
    //   45: pop
    //   46: iconst_0
    //   47: ireturn
    //   48: aload_1
    //   49: invokestatic createFileByDeleteOldFile : (Ljava/io/File;)Z
    //   52: ifne -> 87
    //   55: ldc_w 'ImageUtils'
    //   58: new java/lang/StringBuilder
    //   61: dup
    //   62: ldc_w 'create or delete file <'
    //   65: invokespecial <init> : (Ljava/lang/String;)V
    //   68: aload_1
    //   69: invokevirtual append : (Ljava/lang/Object;)Ljava/lang/StringBuilder;
    //   72: ldc_w '> failed.'
    //   75: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   78: invokevirtual toString : ()Ljava/lang/String;
    //   81: invokestatic e : (Ljava/lang/String;Ljava/lang/String;)I
    //   84: pop
    //   85: iconst_0
    //   86: ireturn
    //   87: aconst_null
    //   88: astore #10
    //   90: aconst_null
    //   91: astore #11
    //   93: aload #11
    //   95: astore #8
    //   97: new java/io/BufferedOutputStream
    //   100: astore #9
    //   102: aload #11
    //   104: astore #8
    //   106: new java/io/FileOutputStream
    //   109: astore #12
    //   111: aload #11
    //   113: astore #8
    //   115: aload #12
    //   117: aload_1
    //   118: invokespecial <init> : (Ljava/io/File;)V
    //   121: aload #11
    //   123: astore #8
    //   125: aload #9
    //   127: aload #12
    //   129: invokespecial <init> : (Ljava/io/OutputStream;)V
    //   132: aload_0
    //   133: aload_2
    //   134: iload_3
    //   135: aload #9
    //   137: invokevirtual compress : (Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z
    //   140: istore #5
    //   142: iload #4
    //   144: ifeq -> 166
    //   147: iload #5
    //   149: istore #6
    //   151: aload_0
    //   152: invokevirtual isRecycled : ()Z
    //   155: ifne -> 166
    //   158: iload #5
    //   160: istore #6
    //   162: aload_0
    //   163: invokevirtual recycle : ()V
    //   166: iload #5
    //   168: istore #6
    //   170: aload #9
    //   172: invokevirtual close : ()V
    //   175: goto -> 248
    //   178: astore_0
    //   179: aload_0
    //   180: invokevirtual printStackTrace : ()V
    //   183: iload #6
    //   185: istore #5
    //   187: goto -> 248
    //   190: astore_0
    //   191: aload #9
    //   193: astore #8
    //   195: goto -> 251
    //   198: astore_1
    //   199: aload #9
    //   201: astore_0
    //   202: iload #6
    //   204: istore #4
    //   206: goto -> 221
    //   209: astore_0
    //   210: goto -> 251
    //   213: astore_1
    //   214: iload #5
    //   216: istore #4
    //   218: aload #10
    //   220: astore_0
    //   221: aload_0
    //   222: astore #8
    //   224: aload_1
    //   225: invokevirtual printStackTrace : ()V
    //   228: iload #4
    //   230: istore #5
    //   232: aload_0
    //   233: ifnull -> 248
    //   236: iload #4
    //   238: istore #6
    //   240: aload_0
    //   241: invokevirtual close : ()V
    //   244: iload #4
    //   246: istore #5
    //   248: iload #5
    //   250: ireturn
    //   251: aload #8
    //   253: ifnull -> 269
    //   256: aload #8
    //   258: invokevirtual close : ()V
    //   261: goto -> 269
    //   264: astore_1
    //   265: aload_1
    //   266: invokevirtual printStackTrace : ()V
    //   269: aload_0
    //   270: athrow
    // Exception table:
    //   from	to	target	type
    //   97	102	213	java/io/IOException
    //   97	102	209	finally
    //   106	111	213	java/io/IOException
    //   106	111	209	finally
    //   115	121	213	java/io/IOException
    //   115	121	209	finally
    //   125	132	213	java/io/IOException
    //   125	132	209	finally
    //   132	142	198	java/io/IOException
    //   132	142	190	finally
    //   151	158	198	java/io/IOException
    //   151	158	190	finally
    //   162	166	198	java/io/IOException
    //   162	166	190	finally
    //   170	175	178	java/io/IOException
    //   224	228	209	finally
    //   240	244	178	java/io/IOException
    //   256	261	264	java/io/IOException
  }
  
  public static boolean save(Bitmap paramBitmap, File paramFile, Bitmap.CompressFormat paramCompressFormat, boolean paramBoolean) {
    return save(paramBitmap, paramFile, paramCompressFormat, 100, paramBoolean);
  }
  
  public static boolean save(Bitmap paramBitmap, String paramString, Bitmap.CompressFormat paramCompressFormat) {
    return save(paramBitmap, paramString, paramCompressFormat, 100, false);
  }
  
  public static boolean save(Bitmap paramBitmap, String paramString, Bitmap.CompressFormat paramCompressFormat, int paramInt) {
    return save(paramBitmap, UtilsBridge.getFileByPath(paramString), paramCompressFormat, paramInt, false);
  }
  
  public static boolean save(Bitmap paramBitmap, String paramString, Bitmap.CompressFormat paramCompressFormat, int paramInt, boolean paramBoolean) {
    return save(paramBitmap, UtilsBridge.getFileByPath(paramString), paramCompressFormat, paramInt, paramBoolean);
  }
  
  public static boolean save(Bitmap paramBitmap, String paramString, Bitmap.CompressFormat paramCompressFormat, boolean paramBoolean) {
    return save(paramBitmap, paramString, paramCompressFormat, 100, paramBoolean);
  }
  
  public static File save2Album(Bitmap paramBitmap, Bitmap.CompressFormat paramCompressFormat) {
    return save2Album(paramBitmap, "", paramCompressFormat, 100, false);
  }
  
  public static File save2Album(Bitmap paramBitmap, Bitmap.CompressFormat paramCompressFormat, int paramInt) {
    return save2Album(paramBitmap, "", paramCompressFormat, paramInt, false);
  }
  
  public static File save2Album(Bitmap paramBitmap, Bitmap.CompressFormat paramCompressFormat, int paramInt, boolean paramBoolean) {
    return save2Album(paramBitmap, "", paramCompressFormat, paramInt, paramBoolean);
  }
  
  public static File save2Album(Bitmap paramBitmap, Bitmap.CompressFormat paramCompressFormat, boolean paramBoolean) {
    return save2Album(paramBitmap, "", paramCompressFormat, 100, paramBoolean);
  }
  
  public static File save2Album(Bitmap paramBitmap, String paramString, Bitmap.CompressFormat paramCompressFormat) {
    return save2Album(paramBitmap, paramString, paramCompressFormat, 100, false);
  }
  
  public static File save2Album(Bitmap paramBitmap, String paramString, Bitmap.CompressFormat paramCompressFormat, int paramInt) {
    return save2Album(paramBitmap, paramString, paramCompressFormat, paramInt, false);
  }
  
  public static File save2Album(Bitmap paramBitmap, String paramString, Bitmap.CompressFormat paramCompressFormat, int paramInt, boolean paramBoolean) {
    // Byte code:
    //   0: aload_1
    //   1: astore #6
    //   3: aload_1
    //   4: invokestatic isEmpty : (Ljava/lang/CharSequence;)Z
    //   7: ifeq -> 18
    //   10: invokestatic getApp : ()Landroid/app/Application;
    //   13: invokevirtual getPackageName : ()Ljava/lang/String;
    //   16: astore #6
    //   18: getstatic android/graphics/Bitmap$CompressFormat.JPEG : Landroid/graphics/Bitmap$CompressFormat;
    //   21: aload_2
    //   22: invokevirtual equals : (Ljava/lang/Object;)Z
    //   25: ifeq -> 35
    //   28: ldc_w 'JPG'
    //   31: astore_1
    //   32: goto -> 40
    //   35: aload_2
    //   36: invokevirtual name : ()Ljava/lang/String;
    //   39: astore_1
    //   40: new java/lang/StringBuilder
    //   43: dup
    //   44: invokespecial <init> : ()V
    //   47: invokestatic currentTimeMillis : ()J
    //   50: invokevirtual append : (J)Ljava/lang/StringBuilder;
    //   53: ldc_w '_'
    //   56: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   59: iload_3
    //   60: invokevirtual append : (I)Ljava/lang/StringBuilder;
    //   63: ldc_w '.'
    //   66: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   69: aload_1
    //   70: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   73: invokevirtual toString : ()Ljava/lang/String;
    //   76: astore_1
    //   77: getstatic android/os/Build$VERSION.SDK_INT : I
    //   80: istore #5
    //   82: aconst_null
    //   83: astore #7
    //   85: iload #5
    //   87: bipush #29
    //   89: if_icmpge -> 179
    //   92: iconst_1
    //   93: anewarray java/lang/String
    //   96: dup
    //   97: iconst_0
    //   98: ldc_w 'android.permission.WRITE_EXTERNAL_STORAGE'
    //   101: aastore
    //   102: invokestatic isGranted : ([Ljava/lang/String;)Z
    //   105: ifne -> 120
    //   108: ldc_w 'ImageUtils'
    //   111: ldc_w 'save to album need storage permission'
    //   114: invokestatic e : (Ljava/lang/String;Ljava/lang/String;)I
    //   117: pop
    //   118: aconst_null
    //   119: areturn
    //   120: new java/io/File
    //   123: dup
    //   124: getstatic android/os/Environment.DIRECTORY_DCIM : Ljava/lang/String;
    //   127: invokestatic getExternalStoragePublicDirectory : (Ljava/lang/String;)Ljava/io/File;
    //   130: new java/lang/StringBuilder
    //   133: dup
    //   134: invokespecial <init> : ()V
    //   137: aload #6
    //   139: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   142: ldc_w '/'
    //   145: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   148: aload_1
    //   149: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   152: invokevirtual toString : ()Ljava/lang/String;
    //   155: invokespecial <init> : (Ljava/io/File;Ljava/lang/String;)V
    //   158: astore_1
    //   159: aload_0
    //   160: aload_1
    //   161: aload_2
    //   162: iload_3
    //   163: iload #4
    //   165: invokestatic save : (Landroid/graphics/Bitmap;Ljava/io/File;Landroid/graphics/Bitmap$CompressFormat;IZ)Z
    //   168: ifne -> 173
    //   171: aconst_null
    //   172: areturn
    //   173: aload_1
    //   174: invokestatic notifySystemToScan : (Ljava/io/File;)V
    //   177: aload_1
    //   178: areturn
    //   179: new android/content/ContentValues
    //   182: dup
    //   183: invokespecial <init> : ()V
    //   186: astore #9
    //   188: aload #9
    //   190: ldc_w '_display_name'
    //   193: aload_1
    //   194: invokevirtual put : (Ljava/lang/String;Ljava/lang/String;)V
    //   197: aload #9
    //   199: ldc_w 'mime_type'
    //   202: ldc_w 'image/*'
    //   205: invokevirtual put : (Ljava/lang/String;Ljava/lang/String;)V
    //   208: invokestatic getExternalStorageState : ()Ljava/lang/String;
    //   211: ldc_w 'mounted'
    //   214: invokevirtual equals : (Ljava/lang/Object;)Z
    //   217: ifeq -> 227
    //   220: getstatic android/provider/MediaStore$Images$Media.EXTERNAL_CONTENT_URI : Landroid/net/Uri;
    //   223: astore_1
    //   224: goto -> 231
    //   227: getstatic android/provider/MediaStore$Images$Media.INTERNAL_CONTENT_URI : Landroid/net/Uri;
    //   230: astore_1
    //   231: aload #9
    //   233: ldc_w 'relative_path'
    //   236: new java/lang/StringBuilder
    //   239: dup
    //   240: invokespecial <init> : ()V
    //   243: getstatic android/os/Environment.DIRECTORY_DCIM : Ljava/lang/String;
    //   246: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   249: ldc_w '/'
    //   252: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   255: aload #6
    //   257: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   260: invokevirtual toString : ()Ljava/lang/String;
    //   263: invokevirtual put : (Ljava/lang/String;Ljava/lang/String;)V
    //   266: aload #9
    //   268: ldc_w 'is_pending'
    //   271: iconst_1
    //   272: invokestatic valueOf : (I)Ljava/lang/Integer;
    //   275: invokevirtual put : (Ljava/lang/String;Ljava/lang/Integer;)V
    //   278: invokestatic getApp : ()Landroid/app/Application;
    //   281: invokevirtual getContentResolver : ()Landroid/content/ContentResolver;
    //   284: aload_1
    //   285: aload #9
    //   287: invokevirtual insert : (Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;
    //   290: astore #8
    //   292: aload #8
    //   294: ifnonnull -> 299
    //   297: aconst_null
    //   298: areturn
    //   299: invokestatic getApp : ()Landroid/app/Application;
    //   302: invokevirtual getContentResolver : ()Landroid/content/ContentResolver;
    //   305: aload #8
    //   307: invokevirtual openOutputStream : (Landroid/net/Uri;)Ljava/io/OutputStream;
    //   310: astore #6
    //   312: aload #6
    //   314: astore_1
    //   315: aload_0
    //   316: aload_2
    //   317: iload_3
    //   318: aload #6
    //   320: invokevirtual compress : (Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z
    //   323: pop
    //   324: aload #6
    //   326: astore_1
    //   327: aload #9
    //   329: invokevirtual clear : ()V
    //   332: aload #6
    //   334: astore_1
    //   335: aload #9
    //   337: ldc_w 'is_pending'
    //   340: iconst_0
    //   341: invokestatic valueOf : (I)Ljava/lang/Integer;
    //   344: invokevirtual put : (Ljava/lang/String;Ljava/lang/Integer;)V
    //   347: aload #6
    //   349: astore_1
    //   350: invokestatic getApp : ()Landroid/app/Application;
    //   353: invokevirtual getContentResolver : ()Landroid/content/ContentResolver;
    //   356: aload #8
    //   358: aload #9
    //   360: aconst_null
    //   361: aconst_null
    //   362: invokevirtual update : (Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    //   365: pop
    //   366: aload #6
    //   368: astore_1
    //   369: aload #8
    //   371: invokestatic uri2File : (Landroid/net/Uri;)Ljava/io/File;
    //   374: astore_0
    //   375: aload #6
    //   377: ifnull -> 393
    //   380: aload #6
    //   382: invokevirtual close : ()V
    //   385: goto -> 393
    //   388: astore_1
    //   389: aload_1
    //   390: invokevirtual printStackTrace : ()V
    //   393: aload_0
    //   394: areturn
    //   395: astore_2
    //   396: aload #6
    //   398: astore_0
    //   399: goto -> 412
    //   402: astore_0
    //   403: aload #7
    //   405: astore_1
    //   406: goto -> 453
    //   409: astore_2
    //   410: aconst_null
    //   411: astore_0
    //   412: aload_0
    //   413: astore_1
    //   414: invokestatic getApp : ()Landroid/app/Application;
    //   417: invokevirtual getContentResolver : ()Landroid/content/ContentResolver;
    //   420: aload #8
    //   422: aconst_null
    //   423: aconst_null
    //   424: invokevirtual delete : (Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I
    //   427: pop
    //   428: aload_0
    //   429: astore_1
    //   430: aload_2
    //   431: invokevirtual printStackTrace : ()V
    //   434: aload_0
    //   435: ifnull -> 450
    //   438: aload_0
    //   439: invokevirtual close : ()V
    //   442: goto -> 450
    //   445: astore_0
    //   446: aload_0
    //   447: invokevirtual printStackTrace : ()V
    //   450: aconst_null
    //   451: areturn
    //   452: astore_0
    //   453: aload_1
    //   454: ifnull -> 469
    //   457: aload_1
    //   458: invokevirtual close : ()V
    //   461: goto -> 469
    //   464: astore_1
    //   465: aload_1
    //   466: invokevirtual printStackTrace : ()V
    //   469: aload_0
    //   470: athrow
    // Exception table:
    //   from	to	target	type
    //   299	312	409	java/lang/Exception
    //   299	312	402	finally
    //   315	324	395	java/lang/Exception
    //   315	324	452	finally
    //   327	332	395	java/lang/Exception
    //   327	332	452	finally
    //   335	347	395	java/lang/Exception
    //   335	347	452	finally
    //   350	366	395	java/lang/Exception
    //   350	366	452	finally
    //   369	375	395	java/lang/Exception
    //   369	375	452	finally
    //   380	385	388	java/io/IOException
    //   414	428	452	finally
    //   430	434	452	finally
    //   438	442	445	java/io/IOException
    //   457	461	464	java/io/IOException
  }
  
  public static File save2Album(Bitmap paramBitmap, String paramString, Bitmap.CompressFormat paramCompressFormat, boolean paramBoolean) {
    return save2Album(paramBitmap, paramString, paramCompressFormat, 100, paramBoolean);
  }
  
  public static Bitmap scale(Bitmap paramBitmap, float paramFloat1, float paramFloat2) {
    return scale(paramBitmap, paramFloat1, paramFloat2, false);
  }
  
  public static Bitmap scale(Bitmap paramBitmap, float paramFloat1, float paramFloat2, boolean paramBoolean) {
    if (isEmptyBitmap(paramBitmap))
      return null; 
    Matrix matrix = new Matrix();
    matrix.setScale(paramFloat1, paramFloat2);
    Bitmap bitmap = Bitmap.createBitmap(paramBitmap, 0, 0, paramBitmap.getWidth(), paramBitmap.getHeight(), matrix, true);
    if (paramBoolean && !paramBitmap.isRecycled() && bitmap != paramBitmap)
      paramBitmap.recycle(); 
    return bitmap;
  }
  
  public static Bitmap scale(Bitmap paramBitmap, int paramInt1, int paramInt2) {
    return scale(paramBitmap, paramInt1, paramInt2, false);
  }
  
  public static Bitmap scale(Bitmap paramBitmap, int paramInt1, int paramInt2, boolean paramBoolean) {
    if (isEmptyBitmap(paramBitmap))
      return null; 
    Bitmap bitmap = Bitmap.createScaledBitmap(paramBitmap, paramInt1, paramInt2, true);
    if (paramBoolean && !paramBitmap.isRecycled() && bitmap != paramBitmap)
      paramBitmap.recycle(); 
    return bitmap;
  }
  
  public static Bitmap skew(Bitmap paramBitmap, float paramFloat1, float paramFloat2) {
    return skew(paramBitmap, paramFloat1, paramFloat2, 0.0F, 0.0F, false);
  }
  
  public static Bitmap skew(Bitmap paramBitmap, float paramFloat1, float paramFloat2, float paramFloat3, float paramFloat4) {
    return skew(paramBitmap, paramFloat1, paramFloat2, paramFloat3, paramFloat4, false);
  }
  
  public static Bitmap skew(Bitmap paramBitmap, float paramFloat1, float paramFloat2, float paramFloat3, float paramFloat4, boolean paramBoolean) {
    if (isEmptyBitmap(paramBitmap))
      return null; 
    Matrix matrix = new Matrix();
    matrix.setSkew(paramFloat1, paramFloat2, paramFloat3, paramFloat4);
    Bitmap bitmap = Bitmap.createBitmap(paramBitmap, 0, 0, paramBitmap.getWidth(), paramBitmap.getHeight(), matrix, true);
    if (paramBoolean && !paramBitmap.isRecycled() && bitmap != paramBitmap)
      paramBitmap.recycle(); 
    return bitmap;
  }
  
  public static Bitmap skew(Bitmap paramBitmap, float paramFloat1, float paramFloat2, boolean paramBoolean) {
    return skew(paramBitmap, paramFloat1, paramFloat2, 0.0F, 0.0F, paramBoolean);
  }
  
  public static Bitmap stackBlur(Bitmap paramBitmap, int paramInt) {
    return stackBlur(paramBitmap, paramInt, false);
  }
  
  public static Bitmap stackBlur(Bitmap paramBitmap, int paramInt, boolean paramBoolean) {
    Bitmap bitmap;
    if (paramBoolean) {
      bitmap = paramBitmap;
    } else {
      bitmap = paramBitmap.copy(paramBitmap.getConfig(), true);
    } 
    if (paramInt < 1)
      paramInt = 1; 
    int i5 = bitmap.getWidth();
    int j = bitmap.getHeight();
    int i = i5 * j;
    int[] arrayOfInt3 = new int[i];
    bitmap.getPixels(arrayOfInt3, 0, i5, 0, 0, i5, j);
    int i7 = i5 - 1;
    int k = j - 1;
    int m = paramInt + paramInt;
    int i4 = m + 1;
    int[] arrayOfInt6 = new int[i];
    int[] arrayOfInt5 = new int[i];
    int[] arrayOfInt4 = new int[i];
    int[] arrayOfInt1 = new int[Math.max(i5, j)];
    i = m + 2 >> 1;
    int n = i * i;
    m = n * 256;
    int[] arrayOfInt2 = new int[m];
    for (i = 0; i < m; i++)
      arrayOfInt2[i] = i / n; 
    int[][] arrayOfInt = new int[i4][3];
    int i6 = paramInt + 1;
    int i2 = 0;
    int i3 = 0;
    int i1 = 0;
    i = k;
    while (i2 < j) {
      int i14 = -paramInt;
      int i12 = 0;
      int i8 = 0;
      n = 0;
      m = 0;
      k = 0;
      int i10 = 0;
      int i11 = 0;
      int i9 = 0;
      int i13 = 0;
      while (i14 <= paramInt) {
        int i19 = arrayOfInt3[i3 + Math.min(i7, Math.max(i14, 0))];
        int[] arrayOfInt7 = arrayOfInt[i14 + paramInt];
        arrayOfInt7[0] = (i19 & 0xFF0000) >> 16;
        arrayOfInt7[1] = (i19 & 0xFF00) >> 8;
        arrayOfInt7[2] = i19 & 0xFF;
        int i22 = i6 - Math.abs(i14);
        int i21 = arrayOfInt7[0];
        i13 += i21 * i22;
        int i20 = arrayOfInt7[1];
        i12 += i20 * i22;
        i19 = arrayOfInt7[2];
        i8 += i22 * i19;
        if (i14 > 0) {
          i10 += i21;
          i11 += i20;
          i9 += i19;
        } else {
          n += i21;
          m += i20;
          k += i19;
        } 
        i14++;
      } 
      int i16 = i13;
      int i17 = paramInt;
      int i18 = 0;
      i13 = i9;
      i14 = i11;
      int i15 = i10;
      i9 = i8;
      i10 = i17;
      i11 = i16;
      for (i8 = i18; i8 < i5; i8++) {
        arrayOfInt6[i3] = arrayOfInt2[i11];
        arrayOfInt5[i3] = arrayOfInt2[i12];
        arrayOfInt4[i3] = arrayOfInt2[i9];
        int[] arrayOfInt7 = arrayOfInt[(i10 - paramInt + i4) % i4];
        i18 = arrayOfInt7[0];
        i17 = arrayOfInt7[1];
        i16 = arrayOfInt7[2];
        if (i2 == 0)
          arrayOfInt1[i8] = Math.min(i8 + paramInt + 1, i7); 
        int i19 = arrayOfInt3[i1 + arrayOfInt1[i8]];
        int i21 = (i19 & 0xFF0000) >> 16;
        arrayOfInt7[0] = i21;
        int i20 = (i19 & 0xFF00) >> 8;
        arrayOfInt7[1] = i20;
        i19 &= 0xFF;
        arrayOfInt7[2] = i19;
        i15 += i21;
        i14 += i20;
        i13 += i19;
        i11 = i11 - n + i15;
        i12 = i12 - m + i14;
        i9 = i9 - k + i13;
        i10 = (i10 + 1) % i4;
        arrayOfInt7 = arrayOfInt[i10 % i4];
        i19 = arrayOfInt7[0];
        n = n - i18 + i19;
        i18 = arrayOfInt7[1];
        m = m - i17 + i18;
        i17 = arrayOfInt7[2];
        k = k - i16 + i17;
        i15 -= i19;
        i14 -= i18;
        i13 -= i17;
        i3++;
      } 
      i1 += i5;
      i2++;
    } 
    m = 0;
    i2 = j;
    j = i5;
    k = paramInt;
    i3 = i4;
    for (paramInt = m; paramInt < j; paramInt++) {
      int i10 = -k;
      int i9 = 0;
      int i8 = 0;
      n = 0;
      m = 0;
      int i12 = 0;
      i1 = 0;
      int i13 = 0;
      int i15 = i10;
      int i14 = i10 * j;
      int i11 = 0;
      i10 = 0;
      while (i15 <= k) {
        int i18 = Math.max(0, i14) + paramInt;
        int[] arrayOfInt7 = arrayOfInt[i15 + k];
        arrayOfInt7[0] = arrayOfInt6[i18];
        arrayOfInt7[1] = arrayOfInt5[i18];
        arrayOfInt7[2] = arrayOfInt4[i18];
        int i19 = i6 - Math.abs(i15);
        i11 += arrayOfInt6[i18] * i19;
        i10 += arrayOfInt5[i18] * i19;
        i9 += arrayOfInt4[i18] * i19;
        if (i15 > 0) {
          i12 += arrayOfInt7[0];
          i1 += arrayOfInt7[1];
          i13 += arrayOfInt7[2];
        } else {
          i8 += arrayOfInt7[0];
          n += arrayOfInt7[1];
          m += arrayOfInt7[2];
        } 
        i18 = i14;
        if (i15 < i)
          i18 = i14 + j; 
        i15++;
        i14 = i18;
      } 
      i14 = paramInt;
      i15 = k;
      int i17 = 0;
      int i16 = i12;
      i12 = i8;
      for (i8 = i17; i8 < i2; i8++) {
        arrayOfInt3[i14] = arrayOfInt3[i14] & 0xFF000000 | arrayOfInt2[i11] << 16 | arrayOfInt2[i10] << 8 | arrayOfInt2[i9];
        int[] arrayOfInt7 = arrayOfInt[(i15 - k + i3) % i3];
        i5 = arrayOfInt7[0];
        i4 = arrayOfInt7[1];
        i17 = arrayOfInt7[2];
        if (paramInt == 0)
          arrayOfInt1[i8] = Math.min(i8 + i6, i) * j; 
        i7 = arrayOfInt1[i8] + paramInt;
        int i19 = arrayOfInt6[i7];
        arrayOfInt7[0] = i19;
        int i18 = arrayOfInt5[i7];
        arrayOfInt7[1] = i18;
        i7 = arrayOfInt4[i7];
        arrayOfInt7[2] = i7;
        i16 += i19;
        i1 += i18;
        i13 += i7;
        i11 = i11 - i12 + i16;
        i10 = i10 - n + i1;
        i9 = i9 - m + i13;
        i15 = (i15 + 1) % i3;
        arrayOfInt7 = arrayOfInt[i15];
        i18 = arrayOfInt7[0];
        i12 = i12 - i5 + i18;
        i5 = arrayOfInt7[1];
        n = n - i4 + i5;
        i4 = arrayOfInt7[2];
        m = m - i17 + i4;
        i16 -= i18;
        i1 -= i5;
        i13 -= i4;
        i14 += j;
      } 
    } 
    bitmap.setPixels(arrayOfInt3, 0, j, 0, 0, j, i2);
    return bitmap;
  }
  
  public static Bitmap toAlpha(Bitmap paramBitmap) {
    return toAlpha(paramBitmap, Boolean.valueOf(false));
  }
  
  public static Bitmap toAlpha(Bitmap paramBitmap, Boolean paramBoolean) {
    if (isEmptyBitmap(paramBitmap))
      return null; 
    Bitmap bitmap = paramBitmap.extractAlpha();
    if (paramBoolean.booleanValue() && !paramBitmap.isRecycled() && bitmap != paramBitmap)
      paramBitmap.recycle(); 
    return bitmap;
  }
  
  public static Bitmap toGray(Bitmap paramBitmap) {
    return toGray(paramBitmap, false);
  }
  
  public static Bitmap toGray(Bitmap paramBitmap, boolean paramBoolean) {
    if (isEmptyBitmap(paramBitmap))
      return null; 
    Bitmap bitmap = Bitmap.createBitmap(paramBitmap.getWidth(), paramBitmap.getHeight(), paramBitmap.getConfig());
    Canvas canvas = new Canvas(bitmap);
    Paint paint = new Paint();
    ColorMatrix colorMatrix = new ColorMatrix();
    colorMatrix.setSaturation(0.0F);
    paint.setColorFilter((ColorFilter)new ColorMatrixColorFilter(colorMatrix));
    canvas.drawBitmap(paramBitmap, 0.0F, 0.0F, paint);
    if (paramBoolean && !paramBitmap.isRecycled() && bitmap != paramBitmap)
      paramBitmap.recycle(); 
    return bitmap;
  }
  
  public static Bitmap toRound(Bitmap paramBitmap) {
    return toRound(paramBitmap, 0, 0, false);
  }
  
  public static Bitmap toRound(Bitmap paramBitmap, int paramInt1, int paramInt2) {
    return toRound(paramBitmap, paramInt1, paramInt2, false);
  }
  
  public static Bitmap toRound(Bitmap paramBitmap, int paramInt1, int paramInt2, boolean paramBoolean) {
    if (isEmptyBitmap(paramBitmap))
      return null; 
    int j = paramBitmap.getWidth();
    int k = paramBitmap.getHeight();
    int i = Math.min(j, k);
    Paint paint = new Paint(1);
    Bitmap bitmap = Bitmap.createBitmap(j, k, paramBitmap.getConfig());
    float f4 = i;
    float f3 = f4 / 2.0F;
    float f2 = j;
    float f1 = k;
    RectF rectF = new RectF(0.0F, 0.0F, f2, f1);
    rectF.inset((j - i) / 2.0F, (k - i) / 2.0F);
    Matrix matrix = new Matrix();
    matrix.setTranslate(rectF.left, rectF.top);
    if (j != k)
      matrix.preScale(f4 / f2, f4 / f1); 
    BitmapShader bitmapShader = new BitmapShader(paramBitmap, Shader.TileMode.CLAMP, Shader.TileMode.CLAMP);
    bitmapShader.setLocalMatrix(matrix);
    paint.setShader((Shader)bitmapShader);
    Canvas canvas = new Canvas(bitmap);
    canvas.drawRoundRect(rectF, f3, f3, paint);
    if (paramInt1 > 0) {
      paint.setShader(null);
      paint.setColor(paramInt2);
      paint.setStyle(Paint.Style.STROKE);
      f4 = paramInt1;
      paint.setStrokeWidth(f4);
      f4 /= 2.0F;
      canvas.drawCircle(f2 / 2.0F, f1 / 2.0F, f3 - f4, paint);
    } 
    if (paramBoolean && !paramBitmap.isRecycled() && bitmap != paramBitmap)
      paramBitmap.recycle(); 
    return bitmap;
  }
  
  public static Bitmap toRound(Bitmap paramBitmap, boolean paramBoolean) {
    return toRound(paramBitmap, 0, 0, paramBoolean);
  }
  
  public static Bitmap toRoundCorner(Bitmap paramBitmap, float paramFloat) {
    return toRoundCorner(paramBitmap, paramFloat, 0.0F, 0, false);
  }
  
  public static Bitmap toRoundCorner(Bitmap paramBitmap, float paramFloat1, float paramFloat2, int paramInt) {
    return toRoundCorner(paramBitmap, paramFloat1, paramFloat2, paramInt, false);
  }
  
  public static Bitmap toRoundCorner(Bitmap paramBitmap, float paramFloat1, float paramFloat2, int paramInt, boolean paramBoolean) {
    return toRoundCorner(paramBitmap, new float[] { paramFloat1, paramFloat1, paramFloat1, paramFloat1, paramFloat1, paramFloat1, paramFloat1, paramFloat1 }, paramFloat2, paramInt, paramBoolean);
  }
  
  public static Bitmap toRoundCorner(Bitmap paramBitmap, float paramFloat, boolean paramBoolean) {
    return toRoundCorner(paramBitmap, paramFloat, 0.0F, 0, paramBoolean);
  }
  
  public static Bitmap toRoundCorner(Bitmap paramBitmap, float[] paramArrayOffloat, float paramFloat, int paramInt) {
    return toRoundCorner(paramBitmap, paramArrayOffloat, paramFloat, paramInt, false);
  }
  
  public static Bitmap toRoundCorner(Bitmap paramBitmap, float[] paramArrayOffloat, float paramFloat, int paramInt, boolean paramBoolean) {
    if (isEmptyBitmap(paramBitmap))
      return null; 
    int i = paramBitmap.getWidth();
    int j = paramBitmap.getHeight();
    Paint paint = new Paint(1);
    Bitmap bitmap = Bitmap.createBitmap(i, j, paramBitmap.getConfig());
    paint.setShader((Shader)new BitmapShader(paramBitmap, Shader.TileMode.CLAMP, Shader.TileMode.CLAMP));
    Canvas canvas = new Canvas(bitmap);
    RectF rectF = new RectF(0.0F, 0.0F, i, j);
    float f = paramFloat / 2.0F;
    rectF.inset(f, f);
    Path path = new Path();
    path.addRoundRect(rectF, paramArrayOffloat, Path.Direction.CW);
    canvas.drawPath(path, paint);
    if (paramFloat > 0.0F) {
      paint.setShader(null);
      paint.setColor(paramInt);
      paint.setStyle(Paint.Style.STROKE);
      paint.setStrokeWidth(paramFloat);
      paint.setStrokeCap(Paint.Cap.ROUND);
      canvas.drawPath(path, paint);
    } 
    if (paramBoolean && !paramBitmap.isRecycled() && bitmap != paramBitmap)
      paramBitmap.recycle(); 
    return bitmap;
  }
  
  public static Bitmap view2Bitmap(View paramView) {
    if (paramView == null)
      return null; 
    boolean bool1 = paramView.isDrawingCacheEnabled();
    boolean bool2 = paramView.willNotCacheDrawing();
    paramView.setDrawingCacheEnabled(true);
    paramView.setWillNotCacheDrawing(false);
    Bitmap bitmap = paramView.getDrawingCache();
    if (bitmap == null || bitmap.isRecycled()) {
      paramView.measure(View.MeasureSpec.makeMeasureSpec(0, 0), View.MeasureSpec.makeMeasureSpec(0, 0));
      paramView.layout(0, 0, paramView.getMeasuredWidth(), paramView.getMeasuredHeight());
      paramView.buildDrawingCache();
      bitmap = paramView.getDrawingCache();
      if (bitmap == null || bitmap.isRecycled()) {
        bitmap = Bitmap.createBitmap(paramView.getMeasuredWidth(), paramView.getMeasuredHeight(), Bitmap.Config.RGB_565);
        paramView.draw(new Canvas(bitmap));
        paramView.setWillNotCacheDrawing(bool2);
        paramView.setDrawingCacheEnabled(bool1);
        return bitmap;
      } 
      bitmap = Bitmap.createBitmap(bitmap);
      paramView.setWillNotCacheDrawing(bool2);
      paramView.setDrawingCacheEnabled(bool1);
      return bitmap;
    } 
    bitmap = Bitmap.createBitmap(bitmap);
    paramView.setWillNotCacheDrawing(bool2);
    paramView.setDrawingCacheEnabled(bool1);
    return bitmap;
  }
  
  public enum ImageType {
    TYPE_BMP, TYPE_GIF, TYPE_ICO, TYPE_JPG, TYPE_PNG, TYPE_TIFF, TYPE_UNKNOWN, TYPE_WEBP;
    
    private static final ImageType[] $VALUES;
    
    String value;
    
    static {
      ImageType imageType7 = new ImageType("TYPE_JPG", 0, "jpg");
      TYPE_JPG = imageType7;
      ImageType imageType2 = new ImageType("TYPE_PNG", 1, "png");
      TYPE_PNG = imageType2;
      ImageType imageType1 = new ImageType("TYPE_GIF", 2, "gif");
      TYPE_GIF = imageType1;
      ImageType imageType4 = new ImageType("TYPE_TIFF", 3, "tiff");
      TYPE_TIFF = imageType4;
      ImageType imageType5 = new ImageType("TYPE_BMP", 4, "bmp");
      TYPE_BMP = imageType5;
      ImageType imageType8 = new ImageType("TYPE_WEBP", 5, "webp");
      TYPE_WEBP = imageType8;
      ImageType imageType3 = new ImageType("TYPE_ICO", 6, "ico");
      TYPE_ICO = imageType3;
      ImageType imageType6 = new ImageType("TYPE_UNKNOWN", 7, "unknown");
      TYPE_UNKNOWN = imageType6;
      $VALUES = new ImageType[] { imageType7, imageType2, imageType1, imageType4, imageType5, imageType8, imageType3, imageType6 };
    }
    
    ImageType(String param1String1) {
      this.value = param1String1;
    }
    
    public String getValue() {
      return this.value;
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\blank\\utilcod\\util\ImageUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */