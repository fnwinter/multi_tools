package com.yalantis.ucrop.view;

import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.Bitmap;
import android.graphics.Matrix;
import android.graphics.RectF;
import android.graphics.drawable.Drawable;
import android.os.AsyncTask;
import android.util.AttributeSet;
import com.yalantis.ucrop.R;
import com.yalantis.ucrop.callback.BitmapCropCallback;
import com.yalantis.ucrop.callback.CropBoundsChangeListener;
import com.yalantis.ucrop.model.CropParameters;
import com.yalantis.ucrop.model.ImageState;
import com.yalantis.ucrop.task.BitmapCropTask;
import com.yalantis.ucrop.util.CubicEasing;
import com.yalantis.ucrop.util.RectUtils;
import java.lang.ref.WeakReference;
import java.util.Arrays;

public class CropImageView extends TransformImageView {
  public static final float DEFAULT_ASPECT_RATIO = 0.0F;
  
  public static final int DEFAULT_IMAGE_TO_CROP_BOUNDS_ANIM_DURATION = 500;
  
  public static final int DEFAULT_MAX_BITMAP_SIZE = 0;
  
  public static final float DEFAULT_MAX_SCALE_MULTIPLIER = 10.0F;
  
  public static final float SOURCE_IMAGE_ASPECT_RATIO = 0.0F;
  
  private CropBoundsChangeListener mCropBoundsChangeListener;
  
  private final RectF mCropRect = new RectF();
  
  private long mImageToWrapCropBoundsAnimDuration = 500L;
  
  private int mMaxResultImageSizeX = 0;
  
  private int mMaxResultImageSizeY = 0;
  
  private float mMaxScale;
  
  private float mMaxScaleMultiplier = 10.0F;
  
  private float mMinScale;
  
  private float mTargetAspectRatio;
  
  private final Matrix mTempMatrix = new Matrix();
  
  private Runnable mWrapCropBoundsRunnable;
  
  private Runnable mZoomImageToPositionRunnable = null;
  
  public CropImageView(Context paramContext) {
    this(paramContext, (AttributeSet)null);
  }
  
  public CropImageView(Context paramContext, AttributeSet paramAttributeSet) {
    this(paramContext, paramAttributeSet, 0);
  }
  
  public CropImageView(Context paramContext, AttributeSet paramAttributeSet, int paramInt) {
    super(paramContext, paramAttributeSet, paramInt);
  }
  
  private float[] calculateImageIndents() {
    this.mTempMatrix.reset();
    this.mTempMatrix.setRotate(-getCurrentAngle());
    float[] arrayOfFloat2 = Arrays.copyOf(this.mCurrentImageCorners, this.mCurrentImageCorners.length);
    float[] arrayOfFloat3 = RectUtils.getCornersFromRect(this.mCropRect);
    this.mTempMatrix.mapPoints(arrayOfFloat2);
    this.mTempMatrix.mapPoints(arrayOfFloat3);
    RectF rectF1 = RectUtils.trapToRect(arrayOfFloat2);
    RectF rectF2 = RectUtils.trapToRect(arrayOfFloat3);
    float f1 = rectF1.left - rectF2.left;
    float f2 = rectF1.top - rectF2.top;
    float f3 = rectF1.right - rectF2.right;
    float f4 = rectF1.bottom - rectF2.bottom;
    if (f1 <= 0.0F)
      f1 = 0.0F; 
    if (f2 <= 0.0F)
      f2 = 0.0F; 
    if (f3 >= 0.0F)
      f3 = 0.0F; 
    if (f4 >= 0.0F)
      f4 = 0.0F; 
    float[] arrayOfFloat1 = new float[4];
    arrayOfFloat1[0] = f1;
    arrayOfFloat1[1] = f2;
    arrayOfFloat1[2] = f3;
    arrayOfFloat1[3] = f4;
    this.mTempMatrix.reset();
    this.mTempMatrix.setRotate(getCurrentAngle());
    this.mTempMatrix.mapPoints(arrayOfFloat1);
    return arrayOfFloat1;
  }
  
  private void calculateImageScaleBounds() {
    Drawable drawable = getDrawable();
    if (drawable == null)
      return; 
    calculateImageScaleBounds(drawable.getIntrinsicWidth(), drawable.getIntrinsicHeight());
  }
  
  private void calculateImageScaleBounds(float paramFloat1, float paramFloat2) {
    paramFloat1 = Math.min(Math.min(this.mCropRect.width() / paramFloat1, this.mCropRect.width() / paramFloat2), Math.min(this.mCropRect.height() / paramFloat2, this.mCropRect.height() / paramFloat1));
    this.mMinScale = paramFloat1;
    this.mMaxScale = paramFloat1 * this.mMaxScaleMultiplier;
  }
  
  private void setupInitialImagePosition(float paramFloat1, float paramFloat2) {
    float f2 = this.mCropRect.width();
    float f3 = this.mCropRect.height();
    float f1 = Math.max(this.mCropRect.width() / paramFloat1, this.mCropRect.height() / paramFloat2);
    paramFloat1 = (f2 - paramFloat1 * f1) / 2.0F;
    f2 = this.mCropRect.left;
    paramFloat2 = (f3 - paramFloat2 * f1) / 2.0F;
    f3 = this.mCropRect.top;
    this.mCurrentImageMatrix.reset();
    this.mCurrentImageMatrix.postScale(f1, f1);
    this.mCurrentImageMatrix.postTranslate(paramFloat1 + f2, paramFloat2 + f3);
    setImageMatrix(this.mCurrentImageMatrix);
  }
  
  public void cancelAllAnimations() {
    removeCallbacks(this.mWrapCropBoundsRunnable);
    removeCallbacks(this.mZoomImageToPositionRunnable);
  }
  
  public void cropAndSaveImage(Bitmap.CompressFormat paramCompressFormat, int paramInt, BitmapCropCallback paramBitmapCropCallback) {
    cancelAllAnimations();
    setImageToWrapCropBounds(false);
    ImageState imageState = new ImageState(this.mCropRect, RectUtils.trapToRect(this.mCurrentImageCorners), getCurrentScale(), getCurrentAngle());
    CropParameters cropParameters = new CropParameters(this.mMaxResultImageSizeX, this.mMaxResultImageSizeY, paramCompressFormat, paramInt, getImageInputPath(), getImageOutputPath(), getExifInfo());
    cropParameters.setContentImageInputUri(getImageInputUri());
    cropParameters.setContentImageOutputUri(getImageOutputUri());
    (new BitmapCropTask(getContext(), getViewBitmap(), imageState, cropParameters, paramBitmapCropCallback)).executeOnExecutor(AsyncTask.THREAD_POOL_EXECUTOR, (Object[])new Void[0]);
  }
  
  public CropBoundsChangeListener getCropBoundsChangeListener() {
    return this.mCropBoundsChangeListener;
  }
  
  public float getMaxScale() {
    return this.mMaxScale;
  }
  
  public float getMinScale() {
    return this.mMinScale;
  }
  
  public float getTargetAspectRatio() {
    return this.mTargetAspectRatio;
  }
  
  protected boolean isImageWrapCropBounds() {
    return isImageWrapCropBounds(this.mCurrentImageCorners);
  }
  
  protected boolean isImageWrapCropBounds(float[] paramArrayOffloat) {
    this.mTempMatrix.reset();
    this.mTempMatrix.setRotate(-getCurrentAngle());
    float[] arrayOfFloat = Arrays.copyOf(paramArrayOffloat, paramArrayOffloat.length);
    this.mTempMatrix.mapPoints(arrayOfFloat);
    paramArrayOffloat = RectUtils.getCornersFromRect(this.mCropRect);
    this.mTempMatrix.mapPoints(paramArrayOffloat);
    return RectUtils.trapToRect(arrayOfFloat).contains(RectUtils.trapToRect(paramArrayOffloat));
  }
  
  protected void onImageLaidOut() {
    super.onImageLaidOut();
    Drawable drawable = getDrawable();
    if (drawable == null)
      return; 
    float f2 = drawable.getIntrinsicWidth();
    float f1 = drawable.getIntrinsicHeight();
    if (this.mTargetAspectRatio == 0.0F)
      this.mTargetAspectRatio = f2 / f1; 
    int i = (int)(this.mThisWidth / this.mTargetAspectRatio);
    if (i > this.mThisHeight) {
      int j = (int)(this.mThisHeight * this.mTargetAspectRatio);
      i = (this.mThisWidth - j) / 2;
      this.mCropRect.set(i, 0.0F, (j + i), this.mThisHeight);
    } else {
      int j = (this.mThisHeight - i) / 2;
      this.mCropRect.set(0.0F, j, this.mThisWidth, (i + j));
    } 
    calculateImageScaleBounds(f2, f1);
    setupInitialImagePosition(f2, f1);
    CropBoundsChangeListener cropBoundsChangeListener = this.mCropBoundsChangeListener;
    if (cropBoundsChangeListener != null)
      cropBoundsChangeListener.onCropAspectRatioChanged(this.mTargetAspectRatio); 
    if (this.mTransformImageListener != null) {
      this.mTransformImageListener.onScale(getCurrentScale());
      this.mTransformImageListener.onRotate(getCurrentAngle());
    } 
  }
  
  public void postRotate(float paramFloat) {
    postRotate(paramFloat, this.mCropRect.centerX(), this.mCropRect.centerY());
  }
  
  public void postScale(float paramFloat1, float paramFloat2, float paramFloat3) {
    if (paramFloat1 > 1.0F && getCurrentScale() * paramFloat1 <= getMaxScale()) {
      super.postScale(paramFloat1, paramFloat2, paramFloat3);
    } else if (paramFloat1 < 1.0F && getCurrentScale() * paramFloat1 >= getMinScale()) {
      super.postScale(paramFloat1, paramFloat2, paramFloat3);
    } 
  }
  
  protected void processStyledAttributes(TypedArray paramTypedArray) {
    float f2 = Math.abs(paramTypedArray.getFloat(R.styleable.ucrop_UCropView_ucrop_aspect_ratio_x, 0.0F));
    float f1 = Math.abs(paramTypedArray.getFloat(R.styleable.ucrop_UCropView_ucrop_aspect_ratio_y, 0.0F));
    if (f2 == 0.0F || f1 == 0.0F) {
      this.mTargetAspectRatio = 0.0F;
      return;
    } 
    this.mTargetAspectRatio = f2 / f1;
  }
  
  public void setCropBoundsChangeListener(CropBoundsChangeListener paramCropBoundsChangeListener) {
    this.mCropBoundsChangeListener = paramCropBoundsChangeListener;
  }
  
  public void setCropRect(RectF paramRectF) {
    this.mTargetAspectRatio = paramRectF.width() / paramRectF.height();
    this.mCropRect.set(paramRectF.left - getPaddingLeft(), paramRectF.top - getPaddingTop(), paramRectF.right - getPaddingRight(), paramRectF.bottom - getPaddingBottom());
    calculateImageScaleBounds();
    setImageToWrapCropBounds();
  }
  
  public void setImageToWrapCropBounds() {
    setImageToWrapCropBounds(true);
  }
  
  public void setImageToWrapCropBounds(boolean paramBoolean) {
    if (this.mBitmapLaidOut && !isImageWrapCropBounds()) {
      float f3;
      float f5 = this.mCurrentImageCenter[0];
      float f4 = this.mCurrentImageCenter[1];
      float f6 = getCurrentScale();
      float f1 = this.mCropRect.centerX() - f5;
      float f2 = this.mCropRect.centerY() - f4;
      this.mTempMatrix.reset();
      this.mTempMatrix.setTranslate(f1, f2);
      float[] arrayOfFloat = Arrays.copyOf(this.mCurrentImageCorners, this.mCurrentImageCorners.length);
      this.mTempMatrix.mapPoints(arrayOfFloat);
      boolean bool = isImageWrapCropBounds(arrayOfFloat);
      if (bool) {
        arrayOfFloat = calculateImageIndents();
        f1 = -(arrayOfFloat[0] + arrayOfFloat[2]);
        f2 = -(arrayOfFloat[1] + arrayOfFloat[3]);
        f3 = 0.0F;
      } else {
        RectF rectF = new RectF(this.mCropRect);
        this.mTempMatrix.reset();
        this.mTempMatrix.setRotate(getCurrentAngle());
        this.mTempMatrix.mapRect(rectF);
        float[] arrayOfFloat1 = RectUtils.getRectSidesFromCorners(this.mCurrentImageCorners);
        f3 = Math.max(rectF.width() / arrayOfFloat1[0], rectF.height() / arrayOfFloat1[1]);
        f3 = f3 * f6 - f6;
      } 
      if (paramBoolean) {
        WrapCropBoundsRunnable wrapCropBoundsRunnable = new WrapCropBoundsRunnable(this, this.mImageToWrapCropBoundsAnimDuration, f5, f4, f1, f2, f6, f3, bool);
        this.mWrapCropBoundsRunnable = wrapCropBoundsRunnable;
        post(wrapCropBoundsRunnable);
      } else {
        postTranslate(f1, f2);
        if (!bool)
          zoomInImage(f6 + f3, this.mCropRect.centerX(), this.mCropRect.centerY()); 
      } 
    } 
  }
  
  public void setImageToWrapCropBoundsAnimDuration(long paramLong) {
    if (paramLong > 0L) {
      this.mImageToWrapCropBoundsAnimDuration = paramLong;
      return;
    } 
    throw new IllegalArgumentException("Animation duration cannot be negative value.");
  }
  
  public void setMaxResultImageSizeX(int paramInt) {
    this.mMaxResultImageSizeX = paramInt;
  }
  
  public void setMaxResultImageSizeY(int paramInt) {
    this.mMaxResultImageSizeY = paramInt;
  }
  
  public void setMaxScaleMultiplier(float paramFloat) {
    this.mMaxScaleMultiplier = paramFloat;
  }
  
  public void setTargetAspectRatio(float paramFloat) {
    Drawable drawable = getDrawable();
    if (drawable == null) {
      this.mTargetAspectRatio = paramFloat;
      return;
    } 
    if (paramFloat == 0.0F) {
      this.mTargetAspectRatio = drawable.getIntrinsicWidth() / drawable.getIntrinsicHeight();
    } else {
      this.mTargetAspectRatio = paramFloat;
    } 
    CropBoundsChangeListener cropBoundsChangeListener = this.mCropBoundsChangeListener;
    if (cropBoundsChangeListener != null)
      cropBoundsChangeListener.onCropAspectRatioChanged(this.mTargetAspectRatio); 
  }
  
  protected void zoomImageToPosition(float paramFloat1, float paramFloat2, float paramFloat3, long paramLong) {
    float f = paramFloat1;
    if (paramFloat1 > getMaxScale())
      f = getMaxScale(); 
    paramFloat1 = getCurrentScale();
    ZoomImageToPosition zoomImageToPosition = new ZoomImageToPosition(this, paramLong, paramFloat1, f - paramFloat1, paramFloat2, paramFloat3);
    this.mZoomImageToPositionRunnable = zoomImageToPosition;
    post(zoomImageToPosition);
  }
  
  public void zoomInImage(float paramFloat) {
    zoomInImage(paramFloat, this.mCropRect.centerX(), this.mCropRect.centerY());
  }
  
  public void zoomInImage(float paramFloat1, float paramFloat2, float paramFloat3) {
    if (paramFloat1 <= getMaxScale())
      postScale(paramFloat1 / getCurrentScale(), paramFloat2, paramFloat3); 
  }
  
  public void zoomOutImage(float paramFloat) {
    zoomOutImage(paramFloat, this.mCropRect.centerX(), this.mCropRect.centerY());
  }
  
  public void zoomOutImage(float paramFloat1, float paramFloat2, float paramFloat3) {
    if (paramFloat1 >= getMinScale())
      postScale(paramFloat1 / getCurrentScale(), paramFloat2, paramFloat3); 
  }
  
  private static class WrapCropBoundsRunnable implements Runnable {
    private final float mCenterDiffX;
    
    private final float mCenterDiffY;
    
    private final WeakReference<CropImageView> mCropImageView;
    
    private final float mDeltaScale;
    
    private final long mDurationMs;
    
    private final float mOldScale;
    
    private final float mOldX;
    
    private final float mOldY;
    
    private final long mStartTime;
    
    private final boolean mWillBeImageInBoundsAfterTranslate;
    
    public WrapCropBoundsRunnable(CropImageView param1CropImageView, long param1Long, float param1Float1, float param1Float2, float param1Float3, float param1Float4, float param1Float5, float param1Float6, boolean param1Boolean) {
      this.mCropImageView = new WeakReference<>(param1CropImageView);
      this.mDurationMs = param1Long;
      this.mStartTime = System.currentTimeMillis();
      this.mOldX = param1Float1;
      this.mOldY = param1Float2;
      this.mCenterDiffX = param1Float3;
      this.mCenterDiffY = param1Float4;
      this.mOldScale = param1Float5;
      this.mDeltaScale = param1Float6;
      this.mWillBeImageInBoundsAfterTranslate = param1Boolean;
    }
    
    public void run() {
      CropImageView cropImageView = this.mCropImageView.get();
      if (cropImageView == null)
        return; 
      long l = System.currentTimeMillis();
      float f2 = (float)Math.min(this.mDurationMs, l - this.mStartTime);
      float f4 = CubicEasing.easeOut(f2, 0.0F, this.mCenterDiffX, (float)this.mDurationMs);
      float f1 = CubicEasing.easeOut(f2, 0.0F, this.mCenterDiffY, (float)this.mDurationMs);
      float f3 = CubicEasing.easeInOut(f2, 0.0F, this.mDeltaScale, (float)this.mDurationMs);
      if (f2 < (float)this.mDurationMs) {
        cropImageView.postTranslate(f4 - cropImageView.mCurrentImageCenter[0] - this.mOldX, f1 - cropImageView.mCurrentImageCenter[1] - this.mOldY);
        if (!this.mWillBeImageInBoundsAfterTranslate)
          cropImageView.zoomInImage(this.mOldScale + f3, cropImageView.mCropRect.centerX(), cropImageView.mCropRect.centerY()); 
        if (!cropImageView.isImageWrapCropBounds())
          cropImageView.post(this); 
      } 
    }
  }
  
  private static class ZoomImageToPosition implements Runnable {
    private final WeakReference<CropImageView> mCropImageView;
    
    private final float mDeltaScale;
    
    private final float mDestX;
    
    private final float mDestY;
    
    private final long mDurationMs;
    
    private final float mOldScale;
    
    private final long mStartTime;
    
    public ZoomImageToPosition(CropImageView param1CropImageView, long param1Long, float param1Float1, float param1Float2, float param1Float3, float param1Float4) {
      this.mCropImageView = new WeakReference<>(param1CropImageView);
      this.mStartTime = System.currentTimeMillis();
      this.mDurationMs = param1Long;
      this.mOldScale = param1Float1;
      this.mDeltaScale = param1Float2;
      this.mDestX = param1Float3;
      this.mDestY = param1Float4;
    }
    
    public void run() {
      CropImageView cropImageView = this.mCropImageView.get();
      if (cropImageView == null)
        return; 
      long l = System.currentTimeMillis();
      float f1 = (float)Math.min(this.mDurationMs, l - this.mStartTime);
      float f2 = CubicEasing.easeInOut(f1, 0.0F, this.mDeltaScale, (float)this.mDurationMs);
      if (f1 < (float)this.mDurationMs) {
        cropImageView.zoomInImage(this.mOldScale + f2, this.mDestX, this.mDestY);
        cropImageView.post(this);
      } else {
        cropImageView.setImageToWrapCropBounds();
      } 
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\yalanti\\ucrop\view\CropImageView.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */