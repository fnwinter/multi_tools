package com.king.zxing.util;

import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.text.TextPaint;
import android.text.TextUtils;
import com.google.zxing.BarcodeFormat;
import com.google.zxing.Binarizer;
import com.google.zxing.BinaryBitmap;
import com.google.zxing.DecodeHintType;
import com.google.zxing.EncodeHintType;
import com.google.zxing.LuminanceSource;
import com.google.zxing.MultiFormatReader;
import com.google.zxing.MultiFormatWriter;
import com.google.zxing.RGBLuminanceSource;
import com.google.zxing.Result;
import com.google.zxing.common.BitMatrix;
import com.google.zxing.common.GlobalHistogramBinarizer;
import com.google.zxing.common.HybridBinarizer;
import com.google.zxing.qrcode.QRCodeWriter;
import com.google.zxing.qrcode.decoder.ErrorCorrectionLevel;
import com.king.logx.LogX;
import com.king.zxing.DecodeFormatManager;
import java.util.HashMap;
import java.util.Map;

public final class CodeUtils {
  public static final int DEFAULT_REQ_HEIGHT = 640;
  
  public static final int DEFAULT_REQ_WIDTH = 480;
  
  private CodeUtils() {
    throw new AssertionError();
  }
  
  private static Bitmap addCode(Bitmap paramBitmap, String paramString, int paramInt1, int paramInt2, int paramInt3) {
    Bitmap bitmap2 = null;
    if (paramBitmap == null)
      return null; 
    if (TextUtils.isEmpty(paramString))
      return paramBitmap; 
    int i = paramBitmap.getWidth();
    int j = paramBitmap.getHeight();
    Bitmap bitmap1 = bitmap2;
    if (i > 0)
      if (j <= 0) {
        bitmap1 = bitmap2;
      } else {
        try {
          bitmap1 = Bitmap.createBitmap(i, j + paramInt1 + paramInt3 * 2, Bitmap.Config.ARGB_8888);
          Canvas canvas = new Canvas();
          this(bitmap1);
          canvas.drawBitmap(paramBitmap, 0.0F, 0.0F, null);
          TextPaint textPaint = new TextPaint();
          this();
          float f = paramInt1;
          textPaint.setTextSize(f);
          textPaint.setColor(paramInt2);
          textPaint.setTextAlign(Paint.Align.CENTER);
          canvas.drawText(paramString, i / 2.0F, j + f / 2.0F + paramInt3, (Paint)textPaint);
          canvas.save();
          canvas.restore();
        } catch (Exception exception) {
          LogX.w(exception);
          bitmap1 = bitmap2;
        } 
      }  
    return bitmap1;
  }
  
  private static Bitmap addLogo(Bitmap paramBitmap1, Bitmap paramBitmap2, float paramFloat) {
    Exception exception2 = null;
    if (paramBitmap1 == null)
      return null; 
    if (paramBitmap2 == null)
      return paramBitmap1; 
    int j = paramBitmap1.getWidth();
    int k = paramBitmap1.getHeight();
    int m = paramBitmap2.getWidth();
    int i = paramBitmap2.getHeight();
    if (j == 0 || k == 0)
      return null; 
    if (m == 0 || i == 0)
      return paramBitmap1; 
    float f = j;
    paramFloat = paramFloat * f / m;
    try {
      Bitmap bitmap = Bitmap.createBitmap(j, k, Bitmap.Config.ARGB_8888);
      Canvas canvas = new Canvas();
      this(bitmap);
      canvas.drawBitmap(paramBitmap1, 0.0F, 0.0F, null);
      canvas.scale(paramFloat, paramFloat, f / 2.0F, k / 2.0F);
      canvas.drawBitmap(paramBitmap2, (j - m) / 2.0F, (k - i) / 2.0F, null);
      canvas.save();
      canvas.restore();
      paramBitmap1 = bitmap;
    } catch (Exception exception1) {
      LogX.w(exception1);
      exception1 = exception2;
    } 
    return (Bitmap)exception1;
  }
  
  private static Bitmap compressBitmap(String paramString, int paramInt1, int paramInt2) {
    if (paramInt1 > 0 && paramInt2 > 0) {
      BitmapFactory.Options options = new BitmapFactory.Options();
      options.inJustDecodeBounds = true;
      BitmapFactory.decodeFile(paramString, options);
      options.inSampleSize = getSampleSize(paramInt1, paramInt2, options);
      options.inJustDecodeBounds = false;
      return BitmapFactory.decodeFile(paramString, options);
    } 
    return BitmapFactory.decodeFile(paramString);
  }
  
  public static Bitmap createBarCode(String paramString, int paramInt1, int paramInt2) {
    return createBarCode(paramString, BarcodeFormat.CODE_128, paramInt1, paramInt2, (Map<EncodeHintType, ?>)null);
  }
  
  public static Bitmap createBarCode(String paramString, int paramInt1, int paramInt2, boolean paramBoolean) {
    return createBarCode(paramString, BarcodeFormat.CODE_128, paramInt1, paramInt2, null, paramBoolean, 40, -16777216);
  }
  
  public static Bitmap createBarCode(String paramString, int paramInt1, int paramInt2, boolean paramBoolean, int paramInt3) {
    return createBarCode(paramString, BarcodeFormat.CODE_128, paramInt1, paramInt2, null, paramBoolean, 40, paramInt3);
  }
  
  public static Bitmap createBarCode(String paramString, BarcodeFormat paramBarcodeFormat, int paramInt1, int paramInt2) {
    return createBarCode(paramString, paramBarcodeFormat, paramInt1, paramInt2, (Map<EncodeHintType, ?>)null);
  }
  
  public static Bitmap createBarCode(String paramString, BarcodeFormat paramBarcodeFormat, int paramInt1, int paramInt2, Map<EncodeHintType, ?> paramMap) {
    return createBarCode(paramString, paramBarcodeFormat, paramInt1, paramInt2, paramMap, false, 40, -16777216);
  }
  
  public static Bitmap createBarCode(String paramString, BarcodeFormat paramBarcodeFormat, int paramInt1, int paramInt2, Map<EncodeHintType, ?> paramMap, boolean paramBoolean) {
    return createBarCode(paramString, paramBarcodeFormat, paramInt1, paramInt2, paramMap, paramBoolean, 40, -16777216);
  }
  
  public static Bitmap createBarCode(String paramString, BarcodeFormat paramBarcodeFormat, int paramInt1, int paramInt2, Map<EncodeHintType, ?> paramMap, boolean paramBoolean, int paramInt3) {
    return createBarCode(paramString, paramBarcodeFormat, paramInt1, paramInt2, paramMap, paramBoolean, 40, paramInt3);
  }
  
  public static Bitmap createBarCode(String paramString, BarcodeFormat paramBarcodeFormat, int paramInt1, int paramInt2, Map<EncodeHintType, ?> paramMap, boolean paramBoolean, int paramInt3, int paramInt4) {
    if (TextUtils.isEmpty(paramString))
      return null; 
    MultiFormatWriter multiFormatWriter = new MultiFormatWriter();
    try {
      BitMatrix bitMatrix = multiFormatWriter.encode(paramString, paramBarcodeFormat, paramInt1, paramInt2, paramMap);
      int j = bitMatrix.getWidth();
      int i = bitMatrix.getHeight();
      int[] arrayOfInt = new int[j * i];
      for (paramInt1 = 0; paramInt1 < i; paramInt1++) {
        for (paramInt2 = 0; paramInt2 < j; paramInt2++) {
          byte b;
          if (bitMatrix.get(paramInt2, paramInt1)) {
            b = paramInt4;
          } else {
            b = -1;
          } 
          arrayOfInt[paramInt1 * j + paramInt2] = b;
        } 
      } 
      Bitmap bitmap = Bitmap.createBitmap(j, i, Bitmap.Config.ARGB_8888);
      bitmap.setPixels(arrayOfInt, 0, j, 0, 0, j, i);
      return paramBoolean ? addCode(bitmap, paramString, paramInt3, paramInt4, paramInt3 / 2) : bitmap;
    } catch (Exception exception) {
      LogX.w(exception);
      return null;
    } 
  }
  
  public static Bitmap createBarCode(String paramString, BarcodeFormat paramBarcodeFormat, int paramInt1, int paramInt2, boolean paramBoolean, int paramInt3) {
    return createBarCode(paramString, paramBarcodeFormat, paramInt1, paramInt2, null, paramBoolean, 40, paramInt3);
  }
  
  public static Bitmap createQRCode(String paramString, int paramInt) {
    return createQRCode(paramString, paramInt, (Bitmap)null);
  }
  
  public static Bitmap createQRCode(String paramString, int paramInt1, int paramInt2) {
    return createQRCode(paramString, paramInt1, (Bitmap)null, paramInt2);
  }
  
  public static Bitmap createQRCode(String paramString, int paramInt, Bitmap paramBitmap) {
    return createQRCode(paramString, paramInt, paramBitmap, -16777216);
  }
  
  public static Bitmap createQRCode(String paramString, int paramInt, Bitmap paramBitmap, float paramFloat) {
    HashMap<Object, Object> hashMap = new HashMap<>();
    hashMap.put(EncodeHintType.CHARACTER_SET, "utf-8");
    hashMap.put(EncodeHintType.ERROR_CORRECTION, ErrorCorrectionLevel.H);
    hashMap.put(EncodeHintType.MARGIN, Integer.valueOf(1));
    return createQRCode(paramString, paramInt, paramBitmap, paramFloat, (Map)hashMap);
  }
  
  public static Bitmap createQRCode(String paramString, int paramInt1, Bitmap paramBitmap, float paramFloat, int paramInt2) {
    HashMap<Object, Object> hashMap = new HashMap<>();
    hashMap.put(EncodeHintType.CHARACTER_SET, "utf-8");
    hashMap.put(EncodeHintType.ERROR_CORRECTION, ErrorCorrectionLevel.H);
    hashMap.put(EncodeHintType.MARGIN, Integer.valueOf(1));
    return createQRCode(paramString, paramInt1, paramBitmap, paramFloat, (Map)hashMap, paramInt2);
  }
  
  public static Bitmap createQRCode(String paramString, int paramInt, Bitmap paramBitmap, float paramFloat, Map<EncodeHintType, ?> paramMap) {
    return createQRCode(paramString, paramInt, paramBitmap, paramFloat, paramMap, -16777216);
  }
  
  public static Bitmap createQRCode(String paramString, int paramInt1, Bitmap paramBitmap, float paramFloat, Map<EncodeHintType, ?> paramMap, int paramInt2) {
    try {
      QRCodeWriter qRCodeWriter = new QRCodeWriter();
      this();
      BitMatrix bitMatrix = qRCodeWriter.encode(paramString, BarcodeFormat.QR_CODE, paramInt1, paramInt1, paramMap);
      int[] arrayOfInt = new int[paramInt1 * paramInt1];
      for (byte b = 0; b < paramInt1; b++) {
        for (byte b1 = 0; b1 < paramInt1; b1++) {
          if (bitMatrix.get(b1, b)) {
            arrayOfInt[b * paramInt1 + b1] = paramInt2;
          } else {
            arrayOfInt[b * paramInt1 + b1] = -1;
          } 
        } 
      } 
      Bitmap bitmap2 = Bitmap.createBitmap(paramInt1, paramInt1, Bitmap.Config.ARGB_8888);
      bitmap2.setPixels(arrayOfInt, 0, paramInt1, 0, 0, paramInt1, paramInt1);
      Bitmap bitmap1 = bitmap2;
      if (paramBitmap != null)
        bitmap1 = addLogo(bitmap2, paramBitmap, paramFloat); 
      return bitmap1;
    } catch (Exception exception) {
      LogX.w(exception);
      return null;
    } 
  }
  
  public static Bitmap createQRCode(String paramString, int paramInt1, Bitmap paramBitmap, int paramInt2) {
    return createQRCode(paramString, paramInt1, paramBitmap, 0.2F, paramInt2);
  }
  
  private static Result decodeInternal(MultiFormatReader paramMultiFormatReader, LuminanceSource paramLuminanceSource) {
    try {
      BinaryBitmap binaryBitmap = new BinaryBitmap();
      HybridBinarizer hybridBinarizer = new HybridBinarizer();
      this(paramLuminanceSource);
      this((Binarizer)hybridBinarizer);
      Result result = paramMultiFormatReader.decodeWithState(binaryBitmap);
    } catch (Exception exception1) {
      exception1 = null;
    } 
    Exception exception2 = exception1;
    if (exception1 == null)
      try {
        BinaryBitmap binaryBitmap = new BinaryBitmap();
        GlobalHistogramBinarizer globalHistogramBinarizer = new GlobalHistogramBinarizer();
        this(paramLuminanceSource);
        this((Binarizer)globalHistogramBinarizer);
        Result result = paramMultiFormatReader.decodeWithState(binaryBitmap);
      } catch (Exception exception) {
        exception2 = exception1;
      }  
    return (Result)exception2;
  }
  
  private static RGBLuminanceSource getRGBLuminanceSource(Bitmap paramBitmap) {
    int i = paramBitmap.getWidth();
    int j = paramBitmap.getHeight();
    int[] arrayOfInt = new int[i * j];
    paramBitmap.getPixels(arrayOfInt, 0, paramBitmap.getWidth(), 0, 0, paramBitmap.getWidth(), paramBitmap.getHeight());
    return new RGBLuminanceSource(i, j, arrayOfInt);
  }
  
  private static int getSampleSize(int paramInt1, int paramInt2, BitmapFactory.Options paramOptions) {
    float f3 = paramOptions.outWidth;
    float f1 = paramOptions.outHeight;
    float f2 = paramInt1;
    boolean bool = true;
    if (f3 > f2) {
      paramInt1 = (int)(f3 / f2);
    } else {
      paramInt1 = 1;
    } 
    f2 = paramInt2;
    if (f1 > f2) {
      paramInt2 = (int)(f1 / f2);
    } else {
      paramInt2 = 1;
    } 
    paramInt1 = Math.max(paramInt1, paramInt2);
    if (paramInt1 <= 0)
      paramInt1 = bool; 
    return paramInt1;
  }
  
  public static String parseCode(Bitmap paramBitmap) {
    return parseCode(paramBitmap, DecodeFormatManager.ALL_HINTS);
  }
  
  public static String parseCode(Bitmap paramBitmap, Map<DecodeHintType, Object> paramMap) {
    Result result = parseCodeResult(paramBitmap, paramMap);
    return (result != null) ? result.getText() : null;
  }
  
  public static String parseCode(String paramString) {
    return parseCode(paramString, DecodeFormatManager.ALL_HINTS);
  }
  
  public static String parseCode(String paramString, Map<DecodeHintType, Object> paramMap) {
    Result result = parseCodeResult(paramString, paramMap);
    return (result != null) ? result.getText() : null;
  }
  
  public static Result parseCodeResult(Bitmap paramBitmap) {
    return parseCodeResult((LuminanceSource)getRGBLuminanceSource(paramBitmap), DecodeFormatManager.ALL_HINTS);
  }
  
  public static Result parseCodeResult(Bitmap paramBitmap, Map<DecodeHintType, Object> paramMap) {
    return parseCodeResult((LuminanceSource)getRGBLuminanceSource(paramBitmap), paramMap);
  }
  
  public static Result parseCodeResult(LuminanceSource paramLuminanceSource, Map<DecodeHintType, Object> paramMap) {
    MultiFormatReader multiFormatReader = new MultiFormatReader();
    Result result3 = null;
    Result result2 = null;
    Result result1 = result3;
    try {
      multiFormatReader.setHints(paramMap);
      if (paramLuminanceSource != null) {
        result1 = result3;
        result2 = decodeInternal(multiFormatReader, paramLuminanceSource);
        Result result = result2;
        if (result2 == null) {
          result1 = result2;
          result = decodeInternal(multiFormatReader, paramLuminanceSource.invert());
        } 
        result2 = result;
        if (result == null) {
          result2 = result;
          result1 = result;
          if (paramLuminanceSource.isRotateSupported()) {
            result1 = result;
            result2 = decodeInternal(multiFormatReader, paramLuminanceSource.rotateCounterClockwise());
          } 
        } 
      } 
      multiFormatReader.reset();
    } catch (Exception exception) {
      LogX.w(exception);
      result2 = result1;
      multiFormatReader.reset();
    } finally {}
    return result2;
  }
  
  public static Result parseCodeResult(String paramString, int paramInt1, int paramInt2, Map<DecodeHintType, Object> paramMap) {
    return parseCodeResult(compressBitmap(paramString, paramInt1, paramInt2), paramMap);
  }
  
  public static Result parseCodeResult(String paramString, Map<DecodeHintType, Object> paramMap) {
    return parseCodeResult(paramString, 480, 640, paramMap);
  }
  
  public static String parseQRCode(Bitmap paramBitmap) {
    return parseCode(paramBitmap, DecodeFormatManager.QR_CODE_HINTS);
  }
  
  public static String parseQRCode(String paramString) {
    Result result = parseQRCodeResult(paramString);
    return (result != null) ? result.getText() : null;
  }
  
  public static Result parseQRCodeResult(String paramString) {
    return parseQRCodeResult(paramString, 480, 640);
  }
  
  public static Result parseQRCodeResult(String paramString, int paramInt1, int paramInt2) {
    return parseCodeResult(paramString, paramInt1, paramInt2, DecodeFormatManager.QR_CODE_HINTS);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\king\zxin\\util\CodeUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */