package com.bumptech.glide.load.resource.bitmap;

import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.ColorSpace;
import android.os.Build;
import android.os.ParcelFileDescriptor;
import android.util.DisplayMetrics;
import android.util.Log;
import com.bumptech.glide.load.DecodeFormat;
import com.bumptech.glide.load.ImageHeaderParser;
import com.bumptech.glide.load.Option;
import com.bumptech.glide.load.Options;
import com.bumptech.glide.load.PreferredColorSpace;
import com.bumptech.glide.load.data.ParcelFileDescriptorRewinder;
import com.bumptech.glide.load.engine.Resource;
import com.bumptech.glide.load.engine.bitmap_recycle.ArrayPool;
import com.bumptech.glide.load.engine.bitmap_recycle.BitmapPool;
import com.bumptech.glide.util.LogTime;
import com.bumptech.glide.util.Preconditions;
import com.bumptech.glide.util.Util;
import java.io.IOException;
import java.io.InputStream;
import java.nio.ByteBuffer;
import java.util.Arrays;
import java.util.Collections;
import java.util.EnumSet;
import java.util.HashSet;
import java.util.List;
import java.util.Queue;
import java.util.Set;

public final class Downsampler {
  public static final Option<Boolean> ALLOW_HARDWARE_CONFIG;
  
  public static final Option<DecodeFormat> DECODE_FORMAT = Option.memory("com.bumptech.glide.load.resource.bitmap.Downsampler.DecodeFormat", DecodeFormat.DEFAULT);
  
  @Deprecated
  public static final Option<DownsampleStrategy> DOWNSAMPLE_STRATEGY;
  
  private static final DecodeCallbacks EMPTY_CALLBACKS;
  
  public static final Option<Boolean> FIX_BITMAP_SIZE_TO_REQUESTED_DIMENSIONS;
  
  private static final String ICO_MIME_TYPE = "image/x-ico";
  
  private static final Set<String> NO_DOWNSAMPLE_PRE_N_MIME_TYPES;
  
  private static final Queue<BitmapFactory.Options> OPTIONS_QUEUE;
  
  public static final Option<PreferredColorSpace> PREFERRED_COLOR_SPACE = Option.memory("com.bumptech.glide.load.resource.bitmap.Downsampler.PreferredColorSpace", PreferredColorSpace.SRGB);
  
  static final String TAG = "Downsampler";
  
  private static final Set<ImageHeaderParser.ImageType> TYPES_THAT_USE_POOL_PRE_KITKAT;
  
  private static final String WBMP_MIME_TYPE = "image/vnd.wap.wbmp";
  
  private final BitmapPool bitmapPool;
  
  private final ArrayPool byteArrayPool;
  
  private final DisplayMetrics displayMetrics;
  
  private final HardwareConfigState hardwareConfigState = HardwareConfigState.getInstance();
  
  private final List<ImageHeaderParser> parsers;
  
  static {
    DOWNSAMPLE_STRATEGY = DownsampleStrategy.OPTION;
    Boolean bool = Boolean.valueOf(false);
    FIX_BITMAP_SIZE_TO_REQUESTED_DIMENSIONS = Option.memory("com.bumptech.glide.load.resource.bitmap.Downsampler.FixBitmapSize", bool);
    ALLOW_HARDWARE_CONFIG = Option.memory("com.bumptech.glide.load.resource.bitmap.Downsampler.AllowHardwareDecode", bool);
    NO_DOWNSAMPLE_PRE_N_MIME_TYPES = Collections.unmodifiableSet(new HashSet<>(Arrays.asList(new String[] { "image/vnd.wap.wbmp", "image/x-ico" })));
    EMPTY_CALLBACKS = new DecodeCallbacks() {
        public void onDecodeComplete(BitmapPool param1BitmapPool, Bitmap param1Bitmap) {}
        
        public void onObtainBounds() {}
      };
    TYPES_THAT_USE_POOL_PRE_KITKAT = Collections.unmodifiableSet(EnumSet.of(ImageHeaderParser.ImageType.JPEG, ImageHeaderParser.ImageType.PNG_A, ImageHeaderParser.ImageType.PNG));
    OPTIONS_QUEUE = Util.createQueue(0);
  }
  
  public Downsampler(List<ImageHeaderParser> paramList, DisplayMetrics paramDisplayMetrics, BitmapPool paramBitmapPool, ArrayPool paramArrayPool) {
    this.parsers = paramList;
    this.displayMetrics = (DisplayMetrics)Preconditions.checkNotNull(paramDisplayMetrics);
    this.bitmapPool = (BitmapPool)Preconditions.checkNotNull(paramBitmapPool);
    this.byteArrayPool = (ArrayPool)Preconditions.checkNotNull(paramArrayPool);
  }
  
  private static int adjustTargetDensityForError(double paramDouble) {
    int i = getDensityMultiplier(paramDouble);
    int j = round(i * paramDouble);
    return round(paramDouble / (j / i) * j);
  }
  
  private void calculateConfig(ImageReader paramImageReader, DecodeFormat paramDecodeFormat, boolean paramBoolean1, boolean paramBoolean2, BitmapFactory.Options paramOptions, int paramInt1, int paramInt2) {
    if (this.hardwareConfigState.setHardwareConfigIfAllowed(paramInt1, paramInt2, paramOptions, paramBoolean1, paramBoolean2))
      return; 
    if (paramDecodeFormat != DecodeFormat.PREFER_ARGB_8888) {
      Bitmap.Config config;
      try {
        paramBoolean1 = paramImageReader.getImageType().hasAlpha();
      } catch (IOException iOException) {
        if (Log.isLoggable("Downsampler", 3))
          Log.d("Downsampler", "Cannot determine whether the image has alpha or not from header, format " + paramDecodeFormat, iOException); 
        paramBoolean1 = false;
      } 
      if (paramBoolean1) {
        config = Bitmap.Config.ARGB_8888;
      } else {
        config = Bitmap.Config.RGB_565;
      } 
      paramOptions.inPreferredConfig = config;
      if (paramOptions.inPreferredConfig == Bitmap.Config.RGB_565)
        paramOptions.inDither = true; 
      return;
    } 
    paramOptions.inPreferredConfig = Bitmap.Config.ARGB_8888;
  }
  
  private static void calculateScaling(ImageHeaderParser.ImageType paramImageType, ImageReader paramImageReader, DecodeCallbacks paramDecodeCallbacks, BitmapPool paramBitmapPool, DownsampleStrategy paramDownsampleStrategy, int paramInt1, int paramInt2, int paramInt3, int paramInt4, int paramInt5, BitmapFactory.Options paramOptions) throws IOException {
    int i;
    int j;
    if (paramInt2 <= 0 || paramInt3 <= 0) {
      if (Log.isLoggable("Downsampler", 3))
        Log.d("Downsampler", "Unable to determine dimensions for: " + paramImageType + " with target [" + paramInt4 + "x" + paramInt5 + "]"); 
      return;
    } 
    if (isRotationRequired(paramInt1)) {
      i = paramInt2;
      j = paramInt3;
    } else {
      j = paramInt2;
      i = paramInt3;
    } 
    float f = paramDownsampleStrategy.getScaleFactor(j, i, paramInt4, paramInt5);
    if (f > 0.0F) {
      DownsampleStrategy.SampleSizeRounding sampleSizeRounding = paramDownsampleStrategy.getSampleSizeRounding(j, i, paramInt4, paramInt5);
      if (sampleSizeRounding != null) {
        float f1 = j;
        int m = round((f * f1));
        float f2 = i;
        int k = round((f * f2));
        m = j / m;
        k = i / k;
        if (sampleSizeRounding == DownsampleStrategy.SampleSizeRounding.MEMORY) {
          k = Math.max(m, k);
        } else {
          k = Math.min(m, k);
        } 
        m = Math.max(1, Integer.highestOneBit(k));
        k = m;
        if (sampleSizeRounding == DownsampleStrategy.SampleSizeRounding.MEMORY) {
          k = m;
          if (m < 1.0F / f)
            k = m << 1; 
        } 
        paramOptions.inSampleSize = k;
        if (paramImageType == ImageHeaderParser.ImageType.JPEG) {
          float f3 = Math.min(k, 8);
          int n = (int)Math.ceil((f1 / f3));
          m = (int)Math.ceil((f2 / f3));
          int i1 = k / 8;
          i = m;
          j = n;
          if (i1 > 0) {
            j = n / i1;
            i = m / i1;
          } 
        } else if (paramImageType == ImageHeaderParser.ImageType.PNG || paramImageType == ImageHeaderParser.ImageType.PNG_A) {
          float f3 = k;
          j = (int)Math.floor((f1 / f3));
          i = (int)Math.floor((f2 / f3));
        } else if (paramImageType == ImageHeaderParser.ImageType.WEBP || paramImageType == ImageHeaderParser.ImageType.WEBP_A) {
          float f3 = k;
          j = Math.round(f1 / f3);
          i = Math.round(f2 / f3);
        } else if (j % k != 0 || i % k != 0) {
          int[] arrayOfInt = getDimensions(paramImageReader, paramOptions, paramDecodeCallbacks, paramBitmapPool);
          j = arrayOfInt[0];
          i = arrayOfInt[1];
        } else {
          j /= k;
          i /= k;
        } 
        double d = paramDownsampleStrategy.getScaleFactor(j, i, paramInt4, paramInt5);
        paramOptions.inTargetDensity = adjustTargetDensityForError(d);
        paramOptions.inDensity = getDensityMultiplier(d);
        if (isScaling(paramOptions)) {
          paramOptions.inScaled = true;
        } else {
          paramOptions.inTargetDensity = 0;
          paramOptions.inDensity = 0;
        } 
        if (Log.isLoggable("Downsampler", 2))
          Log.v("Downsampler", "Calculate scaling, source: [" + paramInt2 + "x" + paramInt3 + "], degreesToRotate: " + paramInt1 + ", target: [" + paramInt4 + "x" + paramInt5 + "], power of two scaled: [" + j + "x" + i + "], exact scale factor: " + f + ", power of 2 sample size: " + k + ", adjusted scale factor: " + d + ", target density: " + paramOptions.inTargetDensity + ", density: " + paramOptions.inDensity); 
        return;
      } 
      throw new IllegalArgumentException("Cannot round with null rounding");
    } 
    throw new IllegalArgumentException("Cannot scale with factor: " + f + " from: " + paramDownsampleStrategy + ", source: [" + paramInt2 + "x" + paramInt3 + "], target: [" + paramInt4 + "x" + paramInt5 + "]");
  }
  
  private Resource<Bitmap> decode(ImageReader paramImageReader, int paramInt1, int paramInt2, Options paramOptions, DecodeCallbacks paramDecodeCallbacks) throws IOException {
    boolean bool;
    byte[] arrayOfByte = (byte[])this.byteArrayPool.get(65536, byte[].class);
    BitmapFactory.Options options = getDefaultOptions();
    options.inTempStorage = arrayOfByte;
    DecodeFormat decodeFormat = (DecodeFormat)paramOptions.get(DECODE_FORMAT);
    PreferredColorSpace preferredColorSpace = (PreferredColorSpace)paramOptions.get(PREFERRED_COLOR_SPACE);
    DownsampleStrategy downsampleStrategy = (DownsampleStrategy)paramOptions.get(DownsampleStrategy.OPTION);
    boolean bool1 = ((Boolean)paramOptions.get(FIX_BITMAP_SIZE_TO_REQUESTED_DIMENSIONS)).booleanValue();
    Option<Boolean> option = ALLOW_HARDWARE_CONFIG;
    if (paramOptions.get(option) != null && ((Boolean)paramOptions.get(option)).booleanValue()) {
      bool = true;
    } else {
      bool = false;
    } 
    try {
      return BitmapResource.obtain(decodeFromWrappedStreams(paramImageReader, options, downsampleStrategy, decodeFormat, preferredColorSpace, bool, paramInt1, paramInt2, bool1, paramDecodeCallbacks), this.bitmapPool);
    } finally {
      releaseOptions(options);
      this.byteArrayPool.put(arrayOfByte);
    } 
  }
  
  private Bitmap decodeFromWrappedStreams(ImageReader paramImageReader, BitmapFactory.Options paramOptions, DownsampleStrategy paramDownsampleStrategy, DecodeFormat paramDecodeFormat, PreferredColorSpace paramPreferredColorSpace, boolean paramBoolean1, int paramInt1, int paramInt2, boolean paramBoolean2, DecodeCallbacks paramDecodeCallbacks) throws IOException {
    int i;
    int j;
    long l = LogTime.getLogTime();
    int[] arrayOfInt = getDimensions(paramImageReader, paramOptions, paramDecodeCallbacks, this.bitmapPool);
    int m = arrayOfInt[0];
    int k = arrayOfInt[1];
    String str = paramOptions.outMimeType;
    if (m == -1 || k == -1)
      paramBoolean1 = false; 
    int i1 = paramImageReader.getImageOrientation();
    int n = TransformationUtils.getExifOrientationDegrees(i1);
    boolean bool = TransformationUtils.isExifOrientationRequired(i1);
    if (paramInt1 == Integer.MIN_VALUE) {
      if (isRotationRequired(n)) {
        i = k;
      } else {
        i = m;
      } 
    } else {
      i = paramInt1;
    } 
    if (paramInt2 == Integer.MIN_VALUE) {
      if (isRotationRequired(n)) {
        j = m;
      } else {
        j = k;
      } 
    } else {
      j = paramInt2;
    } 
    ImageHeaderParser.ImageType imageType = paramImageReader.getImageType();
    calculateScaling(imageType, paramImageReader, paramDecodeCallbacks, this.bitmapPool, paramDownsampleStrategy, n, m, k, i, j, paramOptions);
    calculateConfig(paramImageReader, paramDecodeFormat, paramBoolean1, bool, paramOptions, i, j);
    n = paramOptions.inSampleSize;
    if (shouldUsePool(imageType)) {
      if (m < 0 || k < 0 || !paramBoolean2) {
        float f1;
        if (isScaling(paramOptions)) {
          f1 = paramOptions.inTargetDensity / paramOptions.inDensity;
        } else {
          f1 = 1.0F;
        } 
        int i3 = paramOptions.inSampleSize;
        float f2 = m;
        float f3 = i3;
        j = (int)Math.ceil((f2 / f3));
        i = (int)Math.ceil((k / f3));
        n = Math.round(j * f1);
        int i2 = Math.round(i * f1);
        i = n;
        j = i2;
        if (Log.isLoggable("Downsampler", 2)) {
          Log.v("Downsampler", "Calculated target [" + n + "x" + i2 + "] for source [" + m + "x" + k + "], sampleSize: " + i3 + ", targetDensity: " + paramOptions.inTargetDensity + ", density: " + paramOptions.inDensity + ", density multiplier: " + f1);
          j = i2;
          i = n;
        } 
      } 
      if (i > 0 && j > 0)
        setInBitmap(paramOptions, this.bitmapPool, i, j); 
    } 
    if (Build.VERSION.SDK_INT >= 28) {
      ColorSpace.Named named;
      if (paramPreferredColorSpace == PreferredColorSpace.DISPLAY_P3 && paramOptions.outColorSpace != null && paramOptions.outColorSpace.isWideGamut()) {
        named = ColorSpace.Named.DISPLAY_P3;
      } else {
        named = ColorSpace.Named.SRGB;
      } 
      paramOptions.inPreferredColorSpace = ColorSpace.get(named);
    } else {
      paramOptions.inPreferredColorSpace = ColorSpace.get(ColorSpace.Named.SRGB);
    } 
    Bitmap bitmap = decodeStream(paramImageReader, paramOptions, paramDecodeCallbacks, this.bitmapPool);
    paramDecodeCallbacks.onDecodeComplete(this.bitmapPool, bitmap);
    if (Log.isLoggable("Downsampler", 2))
      logDecode(m, k, str, paramOptions, bitmap, paramInt1, paramInt2, l); 
    if (bitmap != null) {
      bitmap.setDensity(this.displayMetrics.densityDpi);
      Bitmap bitmap2 = TransformationUtils.rotateImageExif(this.bitmapPool, bitmap, i1);
      Bitmap bitmap1 = bitmap2;
      if (!bitmap.equals(bitmap2)) {
        this.bitmapPool.put(bitmap);
        bitmap1 = bitmap2;
      } 
    } else {
      paramImageReader = null;
    } 
    return (Bitmap)paramImageReader;
  }
  
  private static Bitmap decodeStream(ImageReader paramImageReader, BitmapFactory.Options paramOptions, DecodeCallbacks paramDecodeCallbacks, BitmapPool paramBitmapPool) throws IOException {
    if (!paramOptions.inJustDecodeBounds) {
      paramDecodeCallbacks.onObtainBounds();
      paramImageReader.stopGrowingBuffers();
    } 
    int i = paramOptions.outWidth;
    int j = paramOptions.outHeight;
    String str = paramOptions.outMimeType;
    TransformationUtils.getBitmapDrawableLock().lock();
    try {
      Bitmap bitmap = paramImageReader.decodeBitmap(paramOptions);
      TransformationUtils.getBitmapDrawableLock().unlock();
      return bitmap;
    } catch (IllegalArgumentException illegalArgumentException) {
      IOException iOException = newIoExceptionForInBitmapAssertion(illegalArgumentException, i, j, str, paramOptions);
      if (Log.isLoggable("Downsampler", 3))
        Log.d("Downsampler", "Failed to decode with inBitmap, trying again without Bitmap re-use", iOException); 
      Bitmap bitmap = paramOptions.inBitmap;
      if (bitmap != null)
        try {
          paramBitmapPool.put(paramOptions.inBitmap);
          paramOptions.inBitmap = null;
          Bitmap bitmap1 = decodeStream(paramImageReader, paramOptions, paramDecodeCallbacks, paramBitmapPool);
          TransformationUtils.getBitmapDrawableLock().unlock();
          return bitmap1;
        } catch (IOException iOException1) {
          throw iOException;
        }  
      throw iOException;
    } finally {}
    TransformationUtils.getBitmapDrawableLock().unlock();
    throw paramImageReader;
  }
  
  private static String getBitmapString(Bitmap paramBitmap) {
    if (paramBitmap == null)
      return null; 
    String str = " (" + paramBitmap.getAllocationByteCount() + ")";
    return "[" + paramBitmap.getWidth() + "x" + paramBitmap.getHeight() + "] " + paramBitmap.getConfig() + str;
  }
  
  private static BitmapFactory.Options getDefaultOptions() {
    // Byte code:
    //   0: ldc com/bumptech/glide/load/resource/bitmap/Downsampler
    //   2: monitorenter
    //   3: getstatic com/bumptech/glide/load/resource/bitmap/Downsampler.OPTIONS_QUEUE : Ljava/util/Queue;
    //   6: astore_0
    //   7: aload_0
    //   8: monitorenter
    //   9: aload_0
    //   10: invokeinterface poll : ()Ljava/lang/Object;
    //   15: checkcast android/graphics/BitmapFactory$Options
    //   18: astore_1
    //   19: aload_0
    //   20: monitorexit
    //   21: aload_1
    //   22: astore_0
    //   23: aload_1
    //   24: ifnonnull -> 39
    //   27: new android/graphics/BitmapFactory$Options
    //   30: astore_0
    //   31: aload_0
    //   32: invokespecial <init> : ()V
    //   35: aload_0
    //   36: invokestatic resetOptions : (Landroid/graphics/BitmapFactory$Options;)V
    //   39: ldc com/bumptech/glide/load/resource/bitmap/Downsampler
    //   41: monitorexit
    //   42: aload_0
    //   43: areturn
    //   44: astore_1
    //   45: aload_0
    //   46: monitorexit
    //   47: aload_1
    //   48: athrow
    //   49: astore_0
    //   50: ldc com/bumptech/glide/load/resource/bitmap/Downsampler
    //   52: monitorexit
    //   53: aload_0
    //   54: athrow
    // Exception table:
    //   from	to	target	type
    //   3	9	49	finally
    //   9	21	44	finally
    //   27	39	49	finally
    //   45	47	44	finally
    //   47	49	49	finally
    //   50	53	49	finally
  }
  
  private static int getDensityMultiplier(double paramDouble) {
    if (paramDouble > 1.0D)
      paramDouble = 1.0D / paramDouble; 
    return (int)Math.round(paramDouble * 2.147483647E9D);
  }
  
  private static int[] getDimensions(ImageReader paramImageReader, BitmapFactory.Options paramOptions, DecodeCallbacks paramDecodeCallbacks, BitmapPool paramBitmapPool) throws IOException {
    paramOptions.inJustDecodeBounds = true;
    decodeStream(paramImageReader, paramOptions, paramDecodeCallbacks, paramBitmapPool);
    paramOptions.inJustDecodeBounds = false;
    return new int[] { paramOptions.outWidth, paramOptions.outHeight };
  }
  
  private static String getInBitmapString(BitmapFactory.Options paramOptions) {
    return getBitmapString(paramOptions.inBitmap);
  }
  
  private static boolean isRotationRequired(int paramInt) {
    return (paramInt == 90 || paramInt == 270);
  }
  
  private static boolean isScaling(BitmapFactory.Options paramOptions) {
    boolean bool;
    if (paramOptions.inTargetDensity > 0 && paramOptions.inDensity > 0 && paramOptions.inTargetDensity != paramOptions.inDensity) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  private static void logDecode(int paramInt1, int paramInt2, String paramString, BitmapFactory.Options paramOptions, Bitmap paramBitmap, int paramInt3, int paramInt4, long paramLong) {
    Log.v("Downsampler", "Decoded " + getBitmapString(paramBitmap) + " from [" + paramInt1 + "x" + paramInt2 + "] " + paramString + " with inBitmap " + getInBitmapString(paramOptions) + " for [" + paramInt3 + "x" + paramInt4 + "], sample size: " + paramOptions.inSampleSize + ", density: " + paramOptions.inDensity + ", target density: " + paramOptions.inTargetDensity + ", thread: " + Thread.currentThread().getName() + ", duration: " + LogTime.getElapsedMillis(paramLong));
  }
  
  private static IOException newIoExceptionForInBitmapAssertion(IllegalArgumentException paramIllegalArgumentException, int paramInt1, int paramInt2, String paramString, BitmapFactory.Options paramOptions) {
    return new IOException("Exception decoding bitmap, outWidth: " + paramInt1 + ", outHeight: " + paramInt2 + ", outMimeType: " + paramString + ", inBitmap: " + getInBitmapString(paramOptions), paramIllegalArgumentException);
  }
  
  private static void releaseOptions(BitmapFactory.Options paramOptions) {
    resetOptions(paramOptions);
    synchronized (OPTIONS_QUEUE) {
      null.offer(paramOptions);
      return;
    } 
  }
  
  private static void resetOptions(BitmapFactory.Options paramOptions) {
    paramOptions.inTempStorage = null;
    paramOptions.inDither = false;
    paramOptions.inScaled = false;
    paramOptions.inSampleSize = 1;
    paramOptions.inPreferredConfig = null;
    paramOptions.inJustDecodeBounds = false;
    paramOptions.inDensity = 0;
    paramOptions.inTargetDensity = 0;
    paramOptions.inPreferredColorSpace = null;
    paramOptions.outColorSpace = null;
    paramOptions.outConfig = null;
    paramOptions.outWidth = 0;
    paramOptions.outHeight = 0;
    paramOptions.outMimeType = null;
    paramOptions.inBitmap = null;
    paramOptions.inMutable = true;
  }
  
  private static int round(double paramDouble) {
    return (int)(paramDouble + 0.5D);
  }
  
  private static void setInBitmap(BitmapFactory.Options paramOptions, BitmapPool paramBitmapPool, int paramInt1, int paramInt2) {
    if (paramOptions.inPreferredConfig == Bitmap.Config.HARDWARE)
      return; 
    Bitmap.Config config2 = paramOptions.outConfig;
    Bitmap.Config config1 = config2;
    if (config2 == null)
      config1 = paramOptions.inPreferredConfig; 
    paramOptions.inBitmap = paramBitmapPool.getDirty(paramInt1, paramInt2, config1);
  }
  
  private boolean shouldUsePool(ImageHeaderParser.ImageType paramImageType) {
    return true;
  }
  
  public Resource<Bitmap> decode(ParcelFileDescriptor paramParcelFileDescriptor, int paramInt1, int paramInt2, Options paramOptions) throws IOException {
    return decode(new ImageReader.ParcelFileDescriptorImageReader(paramParcelFileDescriptor, this.parsers, this.byteArrayPool), paramInt1, paramInt2, paramOptions, EMPTY_CALLBACKS);
  }
  
  public Resource<Bitmap> decode(InputStream paramInputStream, int paramInt1, int paramInt2, Options paramOptions) throws IOException {
    return decode(paramInputStream, paramInt1, paramInt2, paramOptions, EMPTY_CALLBACKS);
  }
  
  public Resource<Bitmap> decode(InputStream paramInputStream, int paramInt1, int paramInt2, Options paramOptions, DecodeCallbacks paramDecodeCallbacks) throws IOException {
    return decode(new ImageReader.InputStreamImageReader(paramInputStream, this.parsers, this.byteArrayPool), paramInt1, paramInt2, paramOptions, paramDecodeCallbacks);
  }
  
  public boolean handles(ParcelFileDescriptor paramParcelFileDescriptor) {
    return ParcelFileDescriptorRewinder.isSupported();
  }
  
  public boolean handles(InputStream paramInputStream) {
    return true;
  }
  
  public boolean handles(ByteBuffer paramByteBuffer) {
    return true;
  }
  
  public static interface DecodeCallbacks {
    void onDecodeComplete(BitmapPool param1BitmapPool, Bitmap param1Bitmap) throws IOException;
    
    void onObtainBounds();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\bumptech\glide\load\resource\bitmap\Downsampler.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */