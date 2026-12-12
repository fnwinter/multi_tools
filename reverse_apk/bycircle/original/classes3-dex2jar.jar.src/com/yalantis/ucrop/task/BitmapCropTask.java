package com.yalantis.ucrop.task;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Matrix;
import android.graphics.RectF;
import android.net.Uri;
import android.os.AsyncTask;
import android.os.Build;
import android.util.Log;
import androidx.exifinterface.media.ExifInterface;
import com.yalantis.ucrop.callback.BitmapCropCallback;
import com.yalantis.ucrop.model.CropParameters;
import com.yalantis.ucrop.model.ExifInfo;
import com.yalantis.ucrop.model.ImageState;
import com.yalantis.ucrop.util.BitmapLoadUtils;
import com.yalantis.ucrop.util.FileUtils;
import com.yalantis.ucrop.util.ImageHeaderParser;
import java.io.ByteArrayOutputStream;
import java.io.Closeable;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.OutputStream;
import java.lang.ref.WeakReference;

public class BitmapCropTask extends AsyncTask<Void, Void, Throwable> {
  private static final String CONTENT_SCHEME = "content";
  
  private static final int MIN_CROPPED_HEIGHT = 1;
  
  private static final String TAG = "BitmapCropTask";
  
  private int cropOffsetX;
  
  private int cropOffsetY;
  
  private final Bitmap.CompressFormat mCompressFormat;
  
  private final int mCompressQuality;
  
  private final WeakReference<Context> mContext;
  
  private final BitmapCropCallback mCropCallback;
  
  private final RectF mCropRect;
  
  private int mCroppedImageHeight;
  
  private int mCroppedImageWidth;
  
  private float mCurrentAngle;
  
  private final RectF mCurrentImageRect;
  
  private float mCurrentScale;
  
  private final ExifInfo mExifInfo;
  
  private final String mImageInputPath;
  
  private final Uri mImageInputUri;
  
  private final String mImageOutputPath;
  
  private final Uri mImageOutputUri;
  
  private final int mMaxResultImageSizeX;
  
  private final int mMaxResultImageSizeY;
  
  private Bitmap mViewBitmap;
  
  public BitmapCropTask(Context paramContext, Bitmap paramBitmap, ImageState paramImageState, CropParameters paramCropParameters, BitmapCropCallback paramBitmapCropCallback) {
    this.mContext = new WeakReference<>(paramContext);
    this.mViewBitmap = paramBitmap;
    this.mCropRect = paramImageState.getCropRect();
    this.mCurrentImageRect = paramImageState.getCurrentImageRect();
    this.mCurrentScale = paramImageState.getCurrentScale();
    this.mCurrentAngle = paramImageState.getCurrentAngle();
    this.mMaxResultImageSizeX = paramCropParameters.getMaxResultImageSizeX();
    this.mMaxResultImageSizeY = paramCropParameters.getMaxResultImageSizeY();
    this.mCompressFormat = paramCropParameters.getCompressFormat();
    this.mCompressQuality = paramCropParameters.getCompressQuality();
    this.mImageInputPath = paramCropParameters.getImageInputPath();
    this.mImageOutputPath = paramCropParameters.getImageOutputPath();
    this.mImageInputUri = paramCropParameters.getContentImageInputUri();
    this.mImageOutputUri = paramCropParameters.getContentImageOutputUri();
    this.mExifInfo = paramCropParameters.getExifInfo();
    this.mCropCallback = paramBitmapCropCallback;
  }
  
  private void checkValidityCropBounds() {
    if (this.cropOffsetX < 0) {
      this.cropOffsetX = 0;
      this.mCroppedImageWidth = this.mViewBitmap.getWidth();
    } 
    if (this.cropOffsetY < 0) {
      this.cropOffsetY = 0;
      this.mCroppedImageHeight = this.mViewBitmap.getHeight();
    } 
  }
  
  private void copyExifForOutputFile(Context paramContext) throws IOException {
    boolean bool2 = BitmapLoadUtils.hasContentScheme(this.mImageInputUri);
    boolean bool1 = BitmapLoadUtils.hasContentScheme(this.mImageOutputUri);
    if (bool2 && bool1) {
      ImageHeaderParser.copyExif(paramContext, this.mCroppedImageWidth, this.mCroppedImageHeight, this.mImageInputUri, this.mImageOutputUri);
    } else if (bool2) {
      ImageHeaderParser.copyExif(paramContext, this.mCroppedImageWidth, this.mCroppedImageHeight, this.mImageInputUri, this.mImageOutputPath);
    } else if (bool1) {
      ImageHeaderParser.copyExif(paramContext, new ExifInterface(this.mImageInputPath), this.mCroppedImageWidth, this.mCroppedImageHeight, this.mImageOutputUri);
    } else {
      ImageHeaderParser.copyExif(new ExifInterface(this.mImageInputPath), this.mCroppedImageWidth, this.mCroppedImageHeight, this.mImageOutputPath);
    } 
  }
  
  private boolean crop() throws IOException {
    Context context = this.mContext.get();
    if (context == null)
      return false; 
    if (this.mMaxResultImageSizeX > 0 && this.mMaxResultImageSizeY > 0) {
      float f1 = this.mCropRect.width() / this.mCurrentScale;
      float f2 = this.mCropRect.height() / this.mCurrentScale;
      int j = this.mMaxResultImageSizeX;
      if (f1 > j || f2 > this.mMaxResultImageSizeY) {
        f1 = Math.min(j / f1, this.mMaxResultImageSizeY / f2);
        Bitmap bitmap1 = this.mViewBitmap;
        bitmap1 = Bitmap.createScaledBitmap(bitmap1, Math.round(bitmap1.getWidth() * f1), Math.round(this.mViewBitmap.getHeight() * f1), false);
        Bitmap bitmap2 = this.mViewBitmap;
        if (bitmap2 != bitmap1)
          bitmap2.recycle(); 
        this.mViewBitmap = bitmap1;
        this.mCurrentScale /= f1;
      } 
    } 
    if (this.mCurrentAngle != 0.0F) {
      Matrix matrix = new Matrix();
      matrix.setRotate(this.mCurrentAngle, (this.mViewBitmap.getWidth() / 2), (this.mViewBitmap.getHeight() / 2));
      Bitmap bitmap1 = this.mViewBitmap;
      Bitmap bitmap2 = Bitmap.createBitmap(bitmap1, 0, 0, bitmap1.getWidth(), this.mViewBitmap.getHeight(), matrix, true);
      bitmap1 = this.mViewBitmap;
      if (bitmap1 != bitmap2)
        bitmap1.recycle(); 
      this.mViewBitmap = bitmap2;
    } 
    this.cropOffsetX = Math.round((this.mCropRect.left - this.mCurrentImageRect.left) / this.mCurrentScale);
    this.cropOffsetY = Math.round((this.mCropRect.top - this.mCurrentImageRect.top) / this.mCurrentScale);
    this.mCroppedImageWidth = Math.round(this.mCropRect.width() / this.mCurrentScale);
    int i = Math.round(this.mCropRect.height() / this.mCurrentScale);
    this.mCroppedImageHeight = i;
    boolean bool = shouldCrop(this.mCroppedImageWidth, i);
    Log.i("BitmapCropTask", "Should crop: " + bool);
    if (bool) {
      checkValidityCropBounds();
      saveImage(Bitmap.createBitmap(this.mViewBitmap, this.cropOffsetX, this.cropOffsetY, this.mCroppedImageWidth, this.mCroppedImageHeight));
      if (this.mCompressFormat.equals(Bitmap.CompressFormat.JPEG))
        copyExifForOutputFile(context); 
      return true;
    } 
    if (Build.VERSION.SDK_INT >= 29 && FileUtils.isContent(this.mImageInputPath)) {
      FileUtils.writeFileFromIS(context.getContentResolver().openInputStream(Uri.parse(this.mImageInputPath)), new FileOutputStream(this.mImageOutputPath));
    } else {
      FileUtils.copyFile(this.mImageInputPath, this.mImageOutputPath);
    } 
    return false;
  }
  
  private void saveImage(Bitmap paramBitmap) {
    IOException iOException1;
    Bitmap bitmap;
    Context context = this.mContext.get();
    if (context == null)
      return; 
    OutputStream outputStream = null;
    ByteArrayOutputStream byteArrayOutputStream = null;
    try {
      Bitmap bitmap2;
    } catch (IOException iOException2) {
    
    } finally {
      context = null;
      paramBitmap = null;
      iOException1 = iOException2;
    } 
    try {
      Log.e("BitmapCropTask", bitmap.getLocalizedMessage());
      BitmapLoadUtils.close((Closeable)iOException1);
      return;
    } finally {
      context = null;
    } 
  }
  
  private boolean shouldCrop(int paramInt1, int paramInt2) {
    // Byte code:
    //   0: iload_1
    //   1: iload_2
    //   2: invokestatic max : (II)I
    //   5: i2f
    //   6: ldc_w 1000.0
    //   9: fdiv
    //   10: invokestatic round : (F)I
    //   13: istore_1
    //   14: iconst_1
    //   15: istore #6
    //   17: aload_0
    //   18: getfield mMaxResultImageSizeX : I
    //   21: ifle -> 35
    //   24: iload #6
    //   26: istore #5
    //   28: aload_0
    //   29: getfield mMaxResultImageSizeY : I
    //   32: ifgt -> 171
    //   35: aload_0
    //   36: getfield mCropRect : Landroid/graphics/RectF;
    //   39: getfield left : F
    //   42: aload_0
    //   43: getfield mCurrentImageRect : Landroid/graphics/RectF;
    //   46: getfield left : F
    //   49: fsub
    //   50: invokestatic abs : (F)F
    //   53: fstore #4
    //   55: iload_1
    //   56: iconst_1
    //   57: iadd
    //   58: i2f
    //   59: fstore_3
    //   60: iload #6
    //   62: istore #5
    //   64: fload #4
    //   66: fload_3
    //   67: fcmpl
    //   68: ifgt -> 171
    //   71: iload #6
    //   73: istore #5
    //   75: aload_0
    //   76: getfield mCropRect : Landroid/graphics/RectF;
    //   79: getfield top : F
    //   82: aload_0
    //   83: getfield mCurrentImageRect : Landroid/graphics/RectF;
    //   86: getfield top : F
    //   89: fsub
    //   90: invokestatic abs : (F)F
    //   93: fload_3
    //   94: fcmpl
    //   95: ifgt -> 171
    //   98: iload #6
    //   100: istore #5
    //   102: aload_0
    //   103: getfield mCropRect : Landroid/graphics/RectF;
    //   106: getfield bottom : F
    //   109: aload_0
    //   110: getfield mCurrentImageRect : Landroid/graphics/RectF;
    //   113: getfield bottom : F
    //   116: fsub
    //   117: invokestatic abs : (F)F
    //   120: fload_3
    //   121: fcmpl
    //   122: ifgt -> 171
    //   125: iload #6
    //   127: istore #5
    //   129: aload_0
    //   130: getfield mCropRect : Landroid/graphics/RectF;
    //   133: getfield right : F
    //   136: aload_0
    //   137: getfield mCurrentImageRect : Landroid/graphics/RectF;
    //   140: getfield right : F
    //   143: fsub
    //   144: invokestatic abs : (F)F
    //   147: fload_3
    //   148: fcmpl
    //   149: ifgt -> 171
    //   152: aload_0
    //   153: getfield mCurrentAngle : F
    //   156: fconst_0
    //   157: fcmpl
    //   158: ifeq -> 168
    //   161: iload #6
    //   163: istore #5
    //   165: goto -> 171
    //   168: iconst_0
    //   169: istore #5
    //   171: iload #5
    //   173: ireturn
  }
  
  protected Throwable doInBackground(Void... paramVarArgs) {
    Bitmap bitmap = this.mViewBitmap;
    if (bitmap == null)
      return new NullPointerException("ViewBitmap is null"); 
    if (bitmap.isRecycled())
      return new NullPointerException("ViewBitmap is recycled"); 
    if (this.mCurrentImageRect.isEmpty())
      return new NullPointerException("CurrentImageRect is empty"); 
    if (this.mImageOutputUri == null)
      return new NullPointerException("ImageOutputUri is null"); 
    try {
      crop();
      this.mViewBitmap = null;
      return null;
    } finally {}
  }
  
  protected void onPostExecute(Throwable paramThrowable) {
    BitmapCropCallback bitmapCropCallback = this.mCropCallback;
    if (bitmapCropCallback != null) {
      Uri uri;
      if (paramThrowable == null) {
        if (BitmapLoadUtils.hasContentScheme(this.mImageOutputUri)) {
          uri = this.mImageOutputUri;
        } else {
          uri = Uri.fromFile(new File(this.mImageOutputPath));
        } 
        this.mCropCallback.onBitmapCropped(uri, this.cropOffsetX, this.cropOffsetY, this.mCroppedImageWidth, this.mCroppedImageHeight);
      } else {
        bitmapCropCallback.onCropFailure((Throwable)uri);
      } 
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\yalanti\\ucrop\task\BitmapCropTask.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */