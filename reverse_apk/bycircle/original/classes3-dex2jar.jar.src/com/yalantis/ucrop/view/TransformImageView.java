package com.yalantis.ucrop.view;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Matrix;
import android.graphics.RectF;
import android.graphics.drawable.Drawable;
import android.net.Uri;
import android.util.AttributeSet;
import android.util.Log;
import android.widget.ImageView;
import androidx.appcompat.widget.AppCompatImageView;
import com.yalantis.ucrop.UCropDevelopConfig;
import com.yalantis.ucrop.UCropImageEngine;
import com.yalantis.ucrop.callback.BitmapLoadCallback;
import com.yalantis.ucrop.model.ExifInfo;
import com.yalantis.ucrop.util.BitmapLoadUtils;
import com.yalantis.ucrop.util.FastBitmapDrawable;
import com.yalantis.ucrop.util.FileUtils;
import com.yalantis.ucrop.util.RectUtils;

public class TransformImageView extends AppCompatImageView {
  private static final int MATRIX_VALUES_COUNT = 9;
  
  private static final int RECT_CENTER_POINT_COORDS = 2;
  
  private static final int RECT_CORNER_POINTS_COORDS = 8;
  
  private static final String TAG = "TransformImageView";
  
  protected boolean mBitmapDecoded = false;
  
  protected boolean mBitmapLaidOut = false;
  
  protected final float[] mCurrentImageCenter = new float[2];
  
  protected final float[] mCurrentImageCorners = new float[8];
  
  protected Matrix mCurrentImageMatrix = new Matrix();
  
  private ExifInfo mExifInfo;
  
  private String mImageInputPath;
  
  private Uri mImageInputUri;
  
  private String mImageOutputPath;
  
  private Uri mImageOutputUri;
  
  private float[] mInitialImageCenter;
  
  private float[] mInitialImageCorners;
  
  private final float[] mMatrixValues = new float[9];
  
  private int mMaxBitmapSize = 0;
  
  protected int mThisHeight;
  
  protected int mThisWidth;
  
  protected TransformImageListener mTransformImageListener;
  
  public TransformImageView(Context paramContext) {
    this(paramContext, (AttributeSet)null);
  }
  
  public TransformImageView(Context paramContext, AttributeSet paramAttributeSet) {
    this(paramContext, paramAttributeSet, 0);
  }
  
  public TransformImageView(Context paramContext, AttributeSet paramAttributeSet, int paramInt) {
    super(paramContext, paramAttributeSet, paramInt);
    init();
  }
  
  private void updateCurrentImagePoints() {
    this.mCurrentImageMatrix.mapPoints(this.mCurrentImageCorners, this.mInitialImageCorners);
    this.mCurrentImageMatrix.mapPoints(this.mCurrentImageCenter, this.mInitialImageCenter);
  }
  
  private void useCustomLoaderCrop(final Uri imageUri, final Uri outputUri) {
    int[] arrayOfInt = BitmapLoadUtils.getMaxImageSize(getContext(), imageUri);
    if (arrayOfInt[0] > 0 && arrayOfInt[1] > 0) {
      UCropDevelopConfig.imageEngine.loadImage(getContext(), imageUri, arrayOfInt[0], arrayOfInt[1], new UCropImageEngine.OnCallbackListener<Bitmap>() {
            final TransformImageView this$0;
            
            final Uri val$imageUri;
            
            final Uri val$outputUri;
            
            public void onCall(Bitmap param1Bitmap) {
              if (param1Bitmap == null) {
                TransformImageView.this.useDefaultLoaderCrop(imageUri, outputUri);
              } else {
                param1Bitmap = param1Bitmap.copy(param1Bitmap.getConfig(), true);
                TransformImageView.this.setBitmapLoadedResult(param1Bitmap, new ExifInfo(0, 0, 0), imageUri, outputUri);
              } 
            }
          });
    } else {
      useDefaultLoaderCrop(imageUri, outputUri);
    } 
  }
  
  private void useDefaultLoaderCrop(Uri paramUri1, Uri paramUri2) {
    int i = getMaxBitmapSize();
    BitmapLoadUtils.decodeBitmapInBackground(getContext(), paramUri1, paramUri2, i, i, new BitmapLoadCallback() {
          final TransformImageView this$0;
          
          public void onBitmapLoaded(Bitmap param1Bitmap, ExifInfo param1ExifInfo, Uri param1Uri1, Uri param1Uri2) {
            TransformImageView.this.setBitmapLoadedResult(param1Bitmap, param1ExifInfo, param1Uri1, param1Uri2);
          }
          
          public void onFailure(Exception param1Exception) {
            Log.e("TransformImageView", "onFailure: setImageUri", param1Exception);
            if (TransformImageView.this.mTransformImageListener != null)
              TransformImageView.this.mTransformImageListener.onLoadFailure(param1Exception); 
          }
        });
  }
  
  public float getCurrentAngle() {
    return getMatrixAngle(this.mCurrentImageMatrix);
  }
  
  public float getCurrentScale() {
    return getMatrixScale(this.mCurrentImageMatrix);
  }
  
  public ExifInfo getExifInfo() {
    return this.mExifInfo;
  }
  
  public String getImageInputPath() {
    return this.mImageInputPath;
  }
  
  public Uri getImageInputUri() {
    return this.mImageInputUri;
  }
  
  public String getImageOutputPath() {
    return this.mImageOutputPath;
  }
  
  public Uri getImageOutputUri() {
    return this.mImageOutputUri;
  }
  
  public float getMatrixAngle(Matrix paramMatrix) {
    return (float)-(Math.atan2(getMatrixValue(paramMatrix, 1), getMatrixValue(paramMatrix, 0)) * 57.29577951308232D);
  }
  
  public float getMatrixScale(Matrix paramMatrix) {
    return (float)Math.sqrt(Math.pow(getMatrixValue(paramMatrix, 0), 2.0D) + Math.pow(getMatrixValue(paramMatrix, 3), 2.0D));
  }
  
  protected float getMatrixValue(Matrix paramMatrix, int paramInt) {
    paramMatrix.getValues(this.mMatrixValues);
    return this.mMatrixValues[paramInt];
  }
  
  public int getMaxBitmapSize() {
    if (this.mMaxBitmapSize <= 0)
      this.mMaxBitmapSize = BitmapLoadUtils.calculateMaxBitmapSize(getContext()); 
    return this.mMaxBitmapSize;
  }
  
  public Bitmap getViewBitmap() {
    return (getDrawable() == null || !(getDrawable() instanceof FastBitmapDrawable)) ? null : ((FastBitmapDrawable)getDrawable()).getBitmap();
  }
  
  protected void init() {
    setScaleType(ImageView.ScaleType.MATRIX);
  }
  
  protected void onImageLaidOut() {
    Drawable drawable = getDrawable();
    if (drawable == null)
      return; 
    float f1 = drawable.getIntrinsicWidth();
    float f2 = drawable.getIntrinsicHeight();
    Log.d("TransformImageView", String.format("Image size: [%d:%d]", new Object[] { Integer.valueOf((int)f1), Integer.valueOf((int)f2) }));
    RectF rectF = new RectF(0.0F, 0.0F, f1, f2);
    this.mInitialImageCorners = RectUtils.getCornersFromRect(rectF);
    this.mInitialImageCenter = RectUtils.getCenterFromRect(rectF);
    this.mBitmapLaidOut = true;
    TransformImageListener transformImageListener = this.mTransformImageListener;
    if (transformImageListener != null)
      transformImageListener.onLoadComplete(); 
  }
  
  protected void onLayout(boolean paramBoolean, int paramInt1, int paramInt2, int paramInt3, int paramInt4) {
    super.onLayout(paramBoolean, paramInt1, paramInt2, paramInt3, paramInt4);
    if (paramBoolean || (this.mBitmapDecoded && !this.mBitmapLaidOut)) {
      paramInt2 = getPaddingLeft();
      paramInt3 = getPaddingTop();
      paramInt1 = getWidth();
      paramInt4 = getPaddingRight();
      int j = getHeight();
      int i = getPaddingBottom();
      this.mThisWidth = paramInt1 - paramInt4 - paramInt2;
      this.mThisHeight = j - i - paramInt3;
      onImageLaidOut();
    } 
  }
  
  public void postRotate(float paramFloat1, float paramFloat2, float paramFloat3) {
    if (paramFloat1 != 0.0F) {
      this.mCurrentImageMatrix.postRotate(paramFloat1, paramFloat2, paramFloat3);
      setImageMatrix(this.mCurrentImageMatrix);
      TransformImageListener transformImageListener = this.mTransformImageListener;
      if (transformImageListener != null)
        transformImageListener.onRotate(getMatrixAngle(this.mCurrentImageMatrix)); 
    } 
  }
  
  public void postScale(float paramFloat1, float paramFloat2, float paramFloat3) {
    if (paramFloat1 != 0.0F) {
      this.mCurrentImageMatrix.postScale(paramFloat1, paramFloat1, paramFloat2, paramFloat3);
      setImageMatrix(this.mCurrentImageMatrix);
      TransformImageListener transformImageListener = this.mTransformImageListener;
      if (transformImageListener != null)
        transformImageListener.onScale(getMatrixScale(this.mCurrentImageMatrix)); 
    } 
  }
  
  public void postTranslate(float paramFloat1, float paramFloat2) {
    if (paramFloat1 != 0.0F || paramFloat2 != 0.0F) {
      this.mCurrentImageMatrix.postTranslate(paramFloat1, paramFloat2);
      setImageMatrix(this.mCurrentImageMatrix);
    } 
  }
  
  protected void printMatrix(String paramString, Matrix paramMatrix) {
    float f1 = getMatrixValue(paramMatrix, 2);
    float f2 = getMatrixValue(paramMatrix, 5);
    float f4 = getMatrixScale(paramMatrix);
    float f3 = getMatrixAngle(paramMatrix);
    Log.d("TransformImageView", paramString + ": matrix: { x: " + f1 + ", y: " + f2 + ", scale: " + f4 + ", angle: " + f3 + " }");
  }
  
  public void setBitmapLoadedResult(Bitmap paramBitmap, ExifInfo paramExifInfo, Uri paramUri1, Uri paramUri2) {
    String str;
    this.mImageInputUri = paramUri1;
    this.mImageOutputUri = paramUri2;
    if (FileUtils.isContent(paramUri1.toString())) {
      str = paramUri1.toString();
    } else {
      str = str.getPath();
    } 
    this.mImageInputPath = str;
    if (paramUri2 != null) {
      if (FileUtils.isContent(paramUri2.toString())) {
        str = paramUri2.toString();
      } else {
        str = paramUri2.getPath();
      } 
    } else {
      str = null;
    } 
    this.mImageOutputPath = str;
    this.mExifInfo = paramExifInfo;
    this.mBitmapDecoded = true;
    setImageBitmap(paramBitmap);
  }
  
  public void setImageBitmap(Bitmap paramBitmap) {
    setImageDrawable((Drawable)new FastBitmapDrawable(paramBitmap));
  }
  
  public void setImageMatrix(Matrix paramMatrix) {
    super.setImageMatrix(paramMatrix);
    this.mCurrentImageMatrix.set(paramMatrix);
    updateCurrentImagePoints();
  }
  
  public void setImageUri(Uri paramUri1, Uri paramUri2, boolean paramBoolean) {
    if (UCropDevelopConfig.imageEngine != null && paramBoolean) {
      useCustomLoaderCrop(paramUri1, paramUri2);
    } else {
      useDefaultLoaderCrop(paramUri1, paramUri2);
    } 
  }
  
  public void setMaxBitmapSize(int paramInt) {
    this.mMaxBitmapSize = paramInt;
  }
  
  public void setScaleType(ImageView.ScaleType paramScaleType) {
    if (paramScaleType == ImageView.ScaleType.MATRIX) {
      super.setScaleType(paramScaleType);
    } else {
      Log.w("TransformImageView", "Invalid ScaleType. Only ScaleType.MATRIX can be used");
    } 
  }
  
  public void setTransformImageListener(TransformImageListener paramTransformImageListener) {
    this.mTransformImageListener = paramTransformImageListener;
  }
  
  public static interface TransformImageListener {
    void onLoadComplete();
    
    void onLoadFailure(Exception param1Exception);
    
    void onRotate(float param1Float);
    
    void onScale(float param1Float);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\yalanti\\ucrop\view\TransformImageView.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */