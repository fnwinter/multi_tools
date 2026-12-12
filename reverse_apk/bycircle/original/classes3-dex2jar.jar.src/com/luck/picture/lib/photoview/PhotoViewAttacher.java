package com.luck.picture.lib.photoview;

import android.content.Context;
import android.graphics.Matrix;
import android.graphics.RectF;
import android.graphics.drawable.Drawable;
import android.view.GestureDetector;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewParent;
import android.view.animation.AccelerateDecelerateInterpolator;
import android.view.animation.Interpolator;
import android.widget.ImageView;
import android.widget.OverScroller;

public class PhotoViewAttacher implements View.OnTouchListener, View.OnLayoutChangeListener {
  private static final float DEFAULT_MAX_SCALE = 3.0F;
  
  private static final float DEFAULT_MID_SCALE = 1.75F;
  
  private static final float DEFAULT_MIN_SCALE = 1.0F;
  
  private static final int DEFAULT_ZOOM_DURATION = 200;
  
  private static final int HORIZONTAL_EDGE_BOTH = 2;
  
  private static final int HORIZONTAL_EDGE_LEFT = 0;
  
  private static final int HORIZONTAL_EDGE_NONE = -1;
  
  private static final int HORIZONTAL_EDGE_RIGHT = 1;
  
  private static final int SINGLE_TOUCH = 1;
  
  private static final int VERTICAL_EDGE_BOTH = 2;
  
  private static final int VERTICAL_EDGE_BOTTOM = 1;
  
  private static final int VERTICAL_EDGE_NONE = -1;
  
  private static final int VERTICAL_EDGE_TOP = 0;
  
  private boolean mAllowParentInterceptOnEdge = true;
  
  private final Matrix mBaseMatrix = new Matrix();
  
  private float mBaseRotation;
  
  private boolean mBlockParentIntercept = false;
  
  private FlingRunnable mCurrentFlingRunnable;
  
  private final RectF mDisplayRect = new RectF();
  
  private final Matrix mDrawMatrix = new Matrix();
  
  private GestureDetector mGestureDetector;
  
  private int mHorizontalScrollEdge = 2;
  
  private final ImageView mImageView;
  
  private Interpolator mInterpolator = (Interpolator)new AccelerateDecelerateInterpolator();
  
  private View.OnLongClickListener mLongClickListener;
  
  private OnMatrixChangedListener mMatrixChangeListener;
  
  private final float[] mMatrixValues = new float[9];
  
  private float mMaxScale = 3.0F;
  
  private float mMidScale = 1.75F;
  
  private float mMinScale = 1.0F;
  
  private View.OnClickListener mOnClickListener;
  
  private OnViewDragListener mOnViewDragListener;
  
  private OnOutsidePhotoTapListener mOutsidePhotoTapListener;
  
  private OnPhotoTapListener mPhotoTapListener;
  
  private OnScaleChangedListener mScaleChangeListener;
  
  private CustomGestureDetector mScaleDragDetector;
  
  private ImageView.ScaleType mScaleType = ImageView.ScaleType.FIT_CENTER;
  
  private OnSingleFlingListener mSingleFlingListener;
  
  private final Matrix mSuppMatrix = new Matrix();
  
  private int mVerticalScrollEdge = 2;
  
  private OnViewTapListener mViewTapListener;
  
  private int mZoomDuration = 200;
  
  private boolean mZoomEnabled = true;
  
  private final OnGestureListener onGestureListener;
  
  public PhotoViewAttacher(ImageView paramImageView) {
    OnGestureListener onGestureListener = new OnGestureListener() {
        final PhotoViewAttacher this$0;
        
        public void onDrag(float param1Float1, float param1Float2) {
          if (PhotoViewAttacher.this.mScaleDragDetector.isScaling())
            return; 
          if (PhotoViewAttacher.this.mOnViewDragListener != null)
            PhotoViewAttacher.this.mOnViewDragListener.onDrag(param1Float1, param1Float2); 
          PhotoViewAttacher.this.mSuppMatrix.postTranslate(param1Float1, param1Float2);
          PhotoViewAttacher.this.checkAndDisplayMatrix();
          ViewParent viewParent = PhotoViewAttacher.this.mImageView.getParent();
          if (PhotoViewAttacher.this.mAllowParentInterceptOnEdge && !PhotoViewAttacher.this.mScaleDragDetector.isScaling() && !PhotoViewAttacher.this.mBlockParentIntercept) {
            if ((PhotoViewAttacher.this.mHorizontalScrollEdge == 2 || (PhotoViewAttacher.this.mHorizontalScrollEdge == 0 && param1Float1 >= 1.0F) || (PhotoViewAttacher.this.mHorizontalScrollEdge == 1 && param1Float1 <= -1.0F) || (PhotoViewAttacher.this.mVerticalScrollEdge == 0 && param1Float2 >= 1.0F) || (PhotoViewAttacher.this.mVerticalScrollEdge == 1 && param1Float2 <= -1.0F)) && viewParent != null)
              viewParent.requestDisallowInterceptTouchEvent(false); 
          } else if (viewParent != null) {
            viewParent.requestDisallowInterceptTouchEvent(true);
          } 
        }
        
        public void onFling(float param1Float1, float param1Float2, float param1Float3, float param1Float4) {
          PhotoViewAttacher photoViewAttacher1 = PhotoViewAttacher.this;
          PhotoViewAttacher photoViewAttacher2 = PhotoViewAttacher.this;
          PhotoViewAttacher.access$902(photoViewAttacher1, new PhotoViewAttacher.FlingRunnable(photoViewAttacher2.mImageView.getContext()));
          PhotoViewAttacher.FlingRunnable flingRunnable = PhotoViewAttacher.this.mCurrentFlingRunnable;
          photoViewAttacher2 = PhotoViewAttacher.this;
          int i = photoViewAttacher2.getImageViewWidth(photoViewAttacher2.mImageView);
          photoViewAttacher2 = PhotoViewAttacher.this;
          flingRunnable.fling(i, photoViewAttacher2.getImageViewHeight(photoViewAttacher2.mImageView), (int)param1Float3, (int)param1Float4);
          PhotoViewAttacher.this.mImageView.post(PhotoViewAttacher.this.mCurrentFlingRunnable);
        }
        
        public void onScale(float param1Float1, float param1Float2, float param1Float3) {
          onScale(param1Float1, param1Float2, param1Float3, 0.0F, 0.0F);
        }
        
        public void onScale(float param1Float1, float param1Float2, float param1Float3, float param1Float4, float param1Float5) {
          if (PhotoViewAttacher.this.getScale() < PhotoViewAttacher.this.mMaxScale || param1Float1 < 1.0F) {
            if (PhotoViewAttacher.this.mScaleChangeListener != null)
              PhotoViewAttacher.this.mScaleChangeListener.onScaleChange(param1Float1, param1Float2, param1Float3); 
            PhotoViewAttacher.this.mSuppMatrix.postScale(param1Float1, param1Float1, param1Float2, param1Float3);
            PhotoViewAttacher.this.mSuppMatrix.postTranslate(param1Float4, param1Float5);
            PhotoViewAttacher.this.checkAndDisplayMatrix();
          } 
        }
      };
    this.onGestureListener = onGestureListener;
    this.mImageView = paramImageView;
    paramImageView.setOnTouchListener(this);
    paramImageView.addOnLayoutChangeListener(this);
    if (paramImageView.isInEditMode())
      return; 
    this.mBaseRotation = 0.0F;
    this.mScaleDragDetector = new CustomGestureDetector(paramImageView.getContext(), onGestureListener);
    GestureDetector gestureDetector = new GestureDetector(paramImageView.getContext(), (GestureDetector.OnGestureListener)new GestureDetector.SimpleOnGestureListener() {
          final PhotoViewAttacher this$0;
          
          public boolean onFling(MotionEvent param1MotionEvent1, MotionEvent param1MotionEvent2, float param1Float1, float param1Float2) {
            if (PhotoViewAttacher.this.mSingleFlingListener != null) {
              if (PhotoViewAttacher.this.getScale() > 1.0F)
                return false; 
              if (param1MotionEvent1.getPointerCount() <= 1 && param1MotionEvent2.getPointerCount() <= 1)
                return PhotoViewAttacher.this.mSingleFlingListener.onFling(param1MotionEvent1, param1MotionEvent2, param1Float1, param1Float2); 
            } 
            return false;
          }
          
          public void onLongPress(MotionEvent param1MotionEvent) {
            if (PhotoViewAttacher.this.mLongClickListener != null)
              PhotoViewAttacher.this.mLongClickListener.onLongClick((View)PhotoViewAttacher.this.mImageView); 
          }
        });
    this.mGestureDetector = gestureDetector;
    gestureDetector.setOnDoubleTapListener(new GestureDetector.OnDoubleTapListener() {
          final PhotoViewAttacher this$0;
          
          public boolean onDoubleTap(MotionEvent param1MotionEvent) {
            try {
              float f2 = PhotoViewAttacher.this.getScale();
              float f3 = param1MotionEvent.getX();
              float f1 = param1MotionEvent.getY();
              if (f2 < PhotoViewAttacher.this.getMediumScale()) {
                PhotoViewAttacher photoViewAttacher = PhotoViewAttacher.this;
                photoViewAttacher.setScale(photoViewAttacher.getMediumScale(), f3, f1, true);
              } else if (f2 >= PhotoViewAttacher.this.getMediumScale() && f2 < PhotoViewAttacher.this.getMaximumScale()) {
                PhotoViewAttacher photoViewAttacher = PhotoViewAttacher.this;
                photoViewAttacher.setScale(photoViewAttacher.getMaximumScale(), f3, f1, true);
              } else {
                PhotoViewAttacher photoViewAttacher = PhotoViewAttacher.this;
                photoViewAttacher.setScale(photoViewAttacher.getMinimumScale(), f3, f1, true);
              } 
            } catch (ArrayIndexOutOfBoundsException arrayIndexOutOfBoundsException) {}
            return true;
          }
          
          public boolean onDoubleTapEvent(MotionEvent param1MotionEvent) {
            return false;
          }
          
          public boolean onSingleTapConfirmed(MotionEvent param1MotionEvent) {
            if (PhotoViewAttacher.this.mOnClickListener != null)
              PhotoViewAttacher.this.mOnClickListener.onClick((View)PhotoViewAttacher.this.mImageView); 
            RectF rectF = PhotoViewAttacher.this.getDisplayRect();
            float f1 = param1MotionEvent.getX();
            float f2 = param1MotionEvent.getY();
            if (PhotoViewAttacher.this.mViewTapListener != null)
              PhotoViewAttacher.this.mViewTapListener.onViewTap((View)PhotoViewAttacher.this.mImageView, f1, f2); 
            if (rectF != null) {
              if (rectF.contains(f1, f2)) {
                f1 = (f1 - rectF.left) / rectF.width();
                f2 = (f2 - rectF.top) / rectF.height();
                if (PhotoViewAttacher.this.mPhotoTapListener != null)
                  PhotoViewAttacher.this.mPhotoTapListener.onPhotoTap(PhotoViewAttacher.this.mImageView, f1, f2); 
                return true;
              } 
              if (PhotoViewAttacher.this.mOutsidePhotoTapListener != null)
                PhotoViewAttacher.this.mOutsidePhotoTapListener.onOutsidePhotoTap(PhotoViewAttacher.this.mImageView); 
            } 
            return false;
          }
        });
  }
  
  private void cancelFling() {
    FlingRunnable flingRunnable = this.mCurrentFlingRunnable;
    if (flingRunnable != null) {
      flingRunnable.cancelFling();
      this.mCurrentFlingRunnable = null;
    } 
  }
  
  private void checkAndDisplayMatrix() {
    if (checkMatrixBounds())
      setImageViewMatrix(getDrawMatrix()); 
  }
  
  private boolean checkMatrixBounds() {
    RectF rectF = getDisplayRect(getDrawMatrix());
    if (rectF == null)
      return false; 
    float f2 = rectF.height();
    float f4 = rectF.width();
    float f1 = getImageViewHeight(this.mImageView);
    float f3 = 0.0F;
    if (f2 <= f1) {
      int i = null.$SwitchMap$android$widget$ImageView$ScaleType[this.mScaleType.ordinal()];
      if (i != 2) {
        if (i != 3) {
          f1 = (f1 - f2) / 2.0F;
          f2 = rectF.top;
        } else {
          f1 -= f2;
          f2 = rectF.top;
        } 
        f1 -= f2;
      } else {
        f1 = -rectF.top;
      } 
      this.mVerticalScrollEdge = 2;
    } else if (rectF.top > 0.0F) {
      this.mVerticalScrollEdge = 0;
      f1 = -rectF.top;
    } else if (rectF.bottom < f1) {
      this.mVerticalScrollEdge = 1;
      f1 -= rectF.bottom;
    } else {
      this.mVerticalScrollEdge = -1;
      f1 = 0.0F;
    } 
    f2 = getImageViewWidth(this.mImageView);
    if (f4 <= f2) {
      int i = null.$SwitchMap$android$widget$ImageView$ScaleType[this.mScaleType.ordinal()];
      if (i != 2) {
        if (i != 3) {
          f3 = (f2 - f4) / 2.0F;
          f2 = rectF.left;
        } else {
          f3 = f2 - f4;
          f2 = rectF.left;
        } 
        f2 = f3 - f2;
      } else {
        f2 = -rectF.left;
      } 
      this.mHorizontalScrollEdge = 2;
    } else if (rectF.left > 0.0F) {
      this.mHorizontalScrollEdge = 0;
      f2 = -rectF.left;
    } else if (rectF.right < f2) {
      f2 -= rectF.right;
      this.mHorizontalScrollEdge = 1;
    } else {
      this.mHorizontalScrollEdge = -1;
      f2 = f3;
    } 
    this.mSuppMatrix.postTranslate(f2, f1);
    return true;
  }
  
  private RectF getDisplayRect(Matrix paramMatrix) {
    Drawable drawable = this.mImageView.getDrawable();
    if (drawable != null) {
      this.mDisplayRect.set(0.0F, 0.0F, drawable.getIntrinsicWidth(), drawable.getIntrinsicHeight());
      paramMatrix.mapRect(this.mDisplayRect);
      return this.mDisplayRect;
    } 
    return null;
  }
  
  private Matrix getDrawMatrix() {
    this.mDrawMatrix.set(this.mBaseMatrix);
    this.mDrawMatrix.postConcat(this.mSuppMatrix);
    return this.mDrawMatrix;
  }
  
  private int getImageViewHeight(ImageView paramImageView) {
    return paramImageView.getHeight() - paramImageView.getPaddingTop() - paramImageView.getPaddingBottom();
  }
  
  private int getImageViewWidth(ImageView paramImageView) {
    return paramImageView.getWidth() - paramImageView.getPaddingLeft() - paramImageView.getPaddingRight();
  }
  
  private float getValue(Matrix paramMatrix, int paramInt) {
    paramMatrix.getValues(this.mMatrixValues);
    return this.mMatrixValues[paramInt];
  }
  
  private void resetMatrix() {
    this.mSuppMatrix.reset();
    setRotationBy(this.mBaseRotation);
    setImageViewMatrix(getDrawMatrix());
    checkMatrixBounds();
  }
  
  private void setImageViewMatrix(Matrix paramMatrix) {
    this.mImageView.setImageMatrix(paramMatrix);
    if (this.mMatrixChangeListener != null) {
      RectF rectF = getDisplayRect(paramMatrix);
      if (rectF != null)
        this.mMatrixChangeListener.onMatrixChanged(rectF); 
    } 
  }
  
  private void updateBaseMatrix(Drawable paramDrawable) {
    if (paramDrawable == null)
      return; 
    float f1 = getImageViewWidth(this.mImageView);
    float f2 = getImageViewHeight(this.mImageView);
    int i = paramDrawable.getIntrinsicWidth();
    int j = paramDrawable.getIntrinsicHeight();
    this.mBaseMatrix.reset();
    float f3 = i;
    float f5 = f1 / f3;
    float f4 = j;
    float f6 = f2 / f4;
    if (this.mScaleType == ImageView.ScaleType.CENTER) {
      this.mBaseMatrix.postTranslate((f1 - f3) / 2.0F, (f2 - f4) / 2.0F);
    } else if (this.mScaleType == ImageView.ScaleType.CENTER_CROP) {
      f5 = Math.max(f5, f6);
      this.mBaseMatrix.postScale(f5, f5);
      this.mBaseMatrix.postTranslate((f1 - f3 * f5) / 2.0F, (f2 - f4 * f5) / 2.0F);
    } else if (this.mScaleType == ImageView.ScaleType.CENTER_INSIDE) {
      f5 = Math.min(1.0F, Math.min(f5, f6));
      this.mBaseMatrix.postScale(f5, f5);
      this.mBaseMatrix.postTranslate((f1 - f3 * f5) / 2.0F, (f2 - f4 * f5) / 2.0F);
    } else {
      RectF rectF1 = new RectF(0.0F, 0.0F, f3, f4);
      RectF rectF2 = new RectF(0.0F, 0.0F, f1, f2);
      if ((int)this.mBaseRotation % 180 != 0)
        rectF1 = new RectF(0.0F, 0.0F, f4, f3); 
      i = null.$SwitchMap$android$widget$ImageView$ScaleType[this.mScaleType.ordinal()];
      if (i != 1) {
        if (i != 2) {
          if (i != 3) {
            if (i == 4)
              this.mBaseMatrix.setRectToRect(rectF1, rectF2, Matrix.ScaleToFit.FILL); 
          } else {
            this.mBaseMatrix.setRectToRect(rectF1, rectF2, Matrix.ScaleToFit.END);
          } 
        } else {
          this.mBaseMatrix.setRectToRect(rectF1, rectF2, Matrix.ScaleToFit.START);
        } 
      } else {
        this.mBaseMatrix.setRectToRect(rectF1, rectF2, Matrix.ScaleToFit.CENTER);
      } 
    } 
    resetMatrix();
  }
  
  public void getDisplayMatrix(Matrix paramMatrix) {
    paramMatrix.set(getDrawMatrix());
  }
  
  public RectF getDisplayRect() {
    checkMatrixBounds();
    return getDisplayRect(getDrawMatrix());
  }
  
  public Matrix getImageMatrix() {
    return this.mDrawMatrix;
  }
  
  public float getMaximumScale() {
    return this.mMaxScale;
  }
  
  public float getMediumScale() {
    return this.mMidScale;
  }
  
  public float getMinimumScale() {
    return this.mMinScale;
  }
  
  public float getScale() {
    return (float)Math.sqrt(((float)Math.pow(getValue(this.mSuppMatrix, 0), 2.0D) + (float)Math.pow(getValue(this.mSuppMatrix, 3), 2.0D)));
  }
  
  public ImageView.ScaleType getScaleType() {
    return this.mScaleType;
  }
  
  public void getSuppMatrix(Matrix paramMatrix) {
    paramMatrix.set(this.mSuppMatrix);
  }
  
  @Deprecated
  public boolean isZoomEnabled() {
    return this.mZoomEnabled;
  }
  
  public boolean isZoomable() {
    return this.mZoomEnabled;
  }
  
  public void onLayoutChange(View paramView, int paramInt1, int paramInt2, int paramInt3, int paramInt4, int paramInt5, int paramInt6, int paramInt7, int paramInt8) {
    if (paramInt1 != paramInt5 || paramInt2 != paramInt6 || paramInt3 != paramInt7 || paramInt4 != paramInt8)
      updateBaseMatrix(this.mImageView.getDrawable()); 
  }
  
  public boolean onTouch(View paramView, MotionEvent paramMotionEvent) {
    // Byte code:
    //   0: aload_0
    //   1: getfield mZoomEnabled : Z
    //   4: istore #8
    //   6: iconst_0
    //   7: istore #7
    //   9: iconst_0
    //   10: istore #6
    //   12: iload #7
    //   14: istore #5
    //   16: iload #8
    //   18: ifeq -> 342
    //   21: iload #7
    //   23: istore #5
    //   25: aload_1
    //   26: checkcast android/widget/ImageView
    //   29: invokestatic hasDrawable : (Landroid/widget/ImageView;)Z
    //   32: ifeq -> 342
    //   35: aload_2
    //   36: invokevirtual getAction : ()I
    //   39: istore_3
    //   40: iload_3
    //   41: ifeq -> 174
    //   44: iload_3
    //   45: iconst_1
    //   46: if_icmpeq -> 57
    //   49: iload_3
    //   50: iconst_3
    //   51: if_icmpeq -> 57
    //   54: goto -> 194
    //   57: aload_0
    //   58: invokevirtual getScale : ()F
    //   61: aload_0
    //   62: getfield mMinScale : F
    //   65: fcmpg
    //   66: ifge -> 114
    //   69: aload_0
    //   70: invokevirtual getDisplayRect : ()Landroid/graphics/RectF;
    //   73: astore #9
    //   75: aload #9
    //   77: ifnull -> 194
    //   80: aload_1
    //   81: new com/luck/picture/lib/photoview/PhotoViewAttacher$AnimatedZoomRunnable
    //   84: dup
    //   85: aload_0
    //   86: aload_0
    //   87: invokevirtual getScale : ()F
    //   90: aload_0
    //   91: getfield mMinScale : F
    //   94: aload #9
    //   96: invokevirtual centerX : ()F
    //   99: aload #9
    //   101: invokevirtual centerY : ()F
    //   104: invokespecial <init> : (Lcom/luck/picture/lib/photoview/PhotoViewAttacher;FFFF)V
    //   107: invokevirtual post : (Ljava/lang/Runnable;)Z
    //   110: pop
    //   111: goto -> 168
    //   114: aload_0
    //   115: invokevirtual getScale : ()F
    //   118: aload_0
    //   119: getfield mMaxScale : F
    //   122: fcmpl
    //   123: ifle -> 194
    //   126: aload_0
    //   127: invokevirtual getDisplayRect : ()Landroid/graphics/RectF;
    //   130: astore #9
    //   132: aload #9
    //   134: ifnull -> 194
    //   137: aload_1
    //   138: new com/luck/picture/lib/photoview/PhotoViewAttacher$AnimatedZoomRunnable
    //   141: dup
    //   142: aload_0
    //   143: aload_0
    //   144: invokevirtual getScale : ()F
    //   147: aload_0
    //   148: getfield mMaxScale : F
    //   151: aload #9
    //   153: invokevirtual centerX : ()F
    //   156: aload #9
    //   158: invokevirtual centerY : ()F
    //   161: invokespecial <init> : (Lcom/luck/picture/lib/photoview/PhotoViewAttacher;FFFF)V
    //   164: invokevirtual post : (Ljava/lang/Runnable;)Z
    //   167: pop
    //   168: iconst_1
    //   169: istore #5
    //   171: goto -> 197
    //   174: aload_1
    //   175: invokevirtual getParent : ()Landroid/view/ViewParent;
    //   178: astore_1
    //   179: aload_1
    //   180: ifnull -> 190
    //   183: aload_1
    //   184: iconst_1
    //   185: invokeinterface requestDisallowInterceptTouchEvent : (Z)V
    //   190: aload_0
    //   191: invokespecial cancelFling : ()V
    //   194: iconst_0
    //   195: istore #5
    //   197: aload_0
    //   198: getfield mScaleDragDetector : Lcom/luck/picture/lib/photoview/CustomGestureDetector;
    //   201: astore_1
    //   202: aload_1
    //   203: ifnull -> 310
    //   206: aload_1
    //   207: invokevirtual isScaling : ()Z
    //   210: istore #5
    //   212: aload_0
    //   213: getfield mScaleDragDetector : Lcom/luck/picture/lib/photoview/CustomGestureDetector;
    //   216: invokevirtual isDragging : ()Z
    //   219: istore #8
    //   221: aload_0
    //   222: getfield mScaleDragDetector : Lcom/luck/picture/lib/photoview/CustomGestureDetector;
    //   225: aload_2
    //   226: invokevirtual onTouchEvent : (Landroid/view/MotionEvent;)Z
    //   229: istore #7
    //   231: iload #5
    //   233: ifne -> 251
    //   236: aload_0
    //   237: getfield mScaleDragDetector : Lcom/luck/picture/lib/photoview/CustomGestureDetector;
    //   240: invokevirtual isScaling : ()Z
    //   243: ifne -> 251
    //   246: iconst_1
    //   247: istore_3
    //   248: goto -> 253
    //   251: iconst_0
    //   252: istore_3
    //   253: iload #8
    //   255: ifne -> 274
    //   258: aload_0
    //   259: getfield mScaleDragDetector : Lcom/luck/picture/lib/photoview/CustomGestureDetector;
    //   262: invokevirtual isDragging : ()Z
    //   265: ifne -> 274
    //   268: iconst_1
    //   269: istore #4
    //   271: goto -> 277
    //   274: iconst_0
    //   275: istore #4
    //   277: iload #6
    //   279: istore #5
    //   281: iload_3
    //   282: ifeq -> 297
    //   285: iload #6
    //   287: istore #5
    //   289: iload #4
    //   291: ifeq -> 297
    //   294: iconst_1
    //   295: istore #5
    //   297: aload_0
    //   298: iload #5
    //   300: putfield mBlockParentIntercept : Z
    //   303: iload #7
    //   305: istore #6
    //   307: goto -> 314
    //   310: iload #5
    //   312: istore #6
    //   314: aload_0
    //   315: getfield mGestureDetector : Landroid/view/GestureDetector;
    //   318: astore_1
    //   319: iload #6
    //   321: istore #5
    //   323: aload_1
    //   324: ifnull -> 342
    //   327: iload #6
    //   329: istore #5
    //   331: aload_1
    //   332: aload_2
    //   333: invokevirtual onTouchEvent : (Landroid/view/MotionEvent;)Z
    //   336: ifeq -> 342
    //   339: iconst_1
    //   340: istore #5
    //   342: iload #5
    //   344: ireturn
  }
  
  public void setAllowParentInterceptOnEdge(boolean paramBoolean) {
    this.mAllowParentInterceptOnEdge = paramBoolean;
  }
  
  public void setBaseRotation(float paramFloat) {
    this.mBaseRotation = paramFloat % 360.0F;
    update();
    setRotationBy(this.mBaseRotation);
    checkAndDisplayMatrix();
  }
  
  public boolean setDisplayMatrix(Matrix paramMatrix) {
    if (paramMatrix != null) {
      if (this.mImageView.getDrawable() == null)
        return false; 
      this.mSuppMatrix.set(paramMatrix);
      checkAndDisplayMatrix();
      return true;
    } 
    throw new IllegalArgumentException("Matrix cannot be null");
  }
  
  public void setMaximumScale(float paramFloat) {
    Util.checkZoomLevels(this.mMinScale, this.mMidScale, paramFloat);
    this.mMaxScale = paramFloat;
  }
  
  public void setMediumScale(float paramFloat) {
    Util.checkZoomLevels(this.mMinScale, paramFloat, this.mMaxScale);
    this.mMidScale = paramFloat;
  }
  
  public void setMinimumScale(float paramFloat) {
    Util.checkZoomLevels(paramFloat, this.mMidScale, this.mMaxScale);
    this.mMinScale = paramFloat;
  }
  
  public void setOnClickListener(View.OnClickListener paramOnClickListener) {
    this.mOnClickListener = paramOnClickListener;
  }
  
  public void setOnDoubleTapListener(GestureDetector.OnDoubleTapListener paramOnDoubleTapListener) {
    this.mGestureDetector.setOnDoubleTapListener(paramOnDoubleTapListener);
  }
  
  public void setOnLongClickListener(View.OnLongClickListener paramOnLongClickListener) {
    this.mLongClickListener = paramOnLongClickListener;
  }
  
  public void setOnMatrixChangeListener(OnMatrixChangedListener paramOnMatrixChangedListener) {
    this.mMatrixChangeListener = paramOnMatrixChangedListener;
  }
  
  public void setOnOutsidePhotoTapListener(OnOutsidePhotoTapListener paramOnOutsidePhotoTapListener) {
    this.mOutsidePhotoTapListener = paramOnOutsidePhotoTapListener;
  }
  
  public void setOnPhotoTapListener(OnPhotoTapListener paramOnPhotoTapListener) {
    this.mPhotoTapListener = paramOnPhotoTapListener;
  }
  
  public void setOnScaleChangeListener(OnScaleChangedListener paramOnScaleChangedListener) {
    this.mScaleChangeListener = paramOnScaleChangedListener;
  }
  
  public void setOnSingleFlingListener(OnSingleFlingListener paramOnSingleFlingListener) {
    this.mSingleFlingListener = paramOnSingleFlingListener;
  }
  
  public void setOnViewDragListener(OnViewDragListener paramOnViewDragListener) {
    this.mOnViewDragListener = paramOnViewDragListener;
  }
  
  public void setOnViewTapListener(OnViewTapListener paramOnViewTapListener) {
    this.mViewTapListener = paramOnViewTapListener;
  }
  
  public void setRotationBy(float paramFloat) {
    this.mSuppMatrix.postRotate(paramFloat % 360.0F);
    checkAndDisplayMatrix();
  }
  
  public void setRotationTo(float paramFloat) {
    this.mSuppMatrix.setRotate(paramFloat % 360.0F);
    checkAndDisplayMatrix();
  }
  
  public void setScale(float paramFloat) {
    setScale(paramFloat, false);
  }
  
  public void setScale(float paramFloat1, float paramFloat2, float paramFloat3, boolean paramBoolean) {
    if (paramFloat1 >= this.mMinScale && paramFloat1 <= this.mMaxScale) {
      if (paramBoolean) {
        this.mImageView.post(new AnimatedZoomRunnable(getScale(), paramFloat1, paramFloat2, paramFloat3));
      } else {
        this.mSuppMatrix.setScale(paramFloat1, paramFloat1, paramFloat2, paramFloat3);
        checkAndDisplayMatrix();
      } 
      return;
    } 
    throw new IllegalArgumentException("Scale must be within the range of minScale and maxScale");
  }
  
  public void setScale(float paramFloat, boolean paramBoolean) {
    setScale(paramFloat, (this.mImageView.getRight() / 2), (this.mImageView.getBottom() / 2), paramBoolean);
  }
  
  public void setScaleLevels(float paramFloat1, float paramFloat2, float paramFloat3) {
    Util.checkZoomLevels(paramFloat1, paramFloat2, paramFloat3);
    this.mMinScale = paramFloat1;
    this.mMidScale = paramFloat2;
    this.mMaxScale = paramFloat3;
  }
  
  public void setScaleType(ImageView.ScaleType paramScaleType) {
    if (Util.isSupportedScaleType(paramScaleType) && paramScaleType != this.mScaleType) {
      this.mScaleType = paramScaleType;
      update();
    } 
  }
  
  public void setZoomInterpolator(Interpolator paramInterpolator) {
    this.mInterpolator = paramInterpolator;
  }
  
  public void setZoomTransitionDuration(int paramInt) {
    this.mZoomDuration = paramInt;
  }
  
  public void setZoomable(boolean paramBoolean) {
    this.mZoomEnabled = paramBoolean;
    update();
  }
  
  public void update() {
    if (this.mZoomEnabled) {
      updateBaseMatrix(this.mImageView.getDrawable());
    } else {
      resetMatrix();
    } 
  }
  
  private class AnimatedZoomRunnable implements Runnable {
    private final float mFocalX;
    
    private final float mFocalY;
    
    private final long mStartTime;
    
    private final float mZoomEnd;
    
    private final float mZoomStart;
    
    final PhotoViewAttacher this$0;
    
    public AnimatedZoomRunnable(float param1Float1, float param1Float2, float param1Float3, float param1Float4) {
      this.mFocalX = param1Float3;
      this.mFocalY = param1Float4;
      this.mStartTime = System.currentTimeMillis();
      this.mZoomStart = param1Float1;
      this.mZoomEnd = param1Float2;
    }
    
    private float interpolate() {
      float f = Math.min(1.0F, (float)(System.currentTimeMillis() - this.mStartTime) * 1.0F / PhotoViewAttacher.this.mZoomDuration);
      return PhotoViewAttacher.this.mInterpolator.getInterpolation(f);
    }
    
    public void run() {
      float f1 = interpolate();
      float f2 = this.mZoomStart;
      f2 = (f2 + (this.mZoomEnd - f2) * f1) / PhotoViewAttacher.this.getScale();
      PhotoViewAttacher.this.onGestureListener.onScale(f2, this.mFocalX, this.mFocalY);
      if (f1 < 1.0F)
        Compat.postOnAnimation((View)PhotoViewAttacher.this.mImageView, this); 
    }
  }
  
  private class FlingRunnable implements Runnable {
    private int mCurrentX;
    
    private int mCurrentY;
    
    private final OverScroller mScroller;
    
    final PhotoViewAttacher this$0;
    
    public FlingRunnable(Context param1Context) {
      this.mScroller = new OverScroller(param1Context);
    }
    
    public void cancelFling() {
      this.mScroller.forceFinished(true);
    }
    
    public void fling(int param1Int1, int param1Int2, int param1Int3, int param1Int4) {
      int i;
      int j;
      RectF rectF = PhotoViewAttacher.this.getDisplayRect();
      if (rectF == null)
        return; 
      int k = Math.round(-rectF.left);
      float f = param1Int1;
      if (f < rectF.width()) {
        j = Math.round(rectF.width() - f);
        i = 0;
      } else {
        param1Int1 = k;
        j = param1Int1;
        i = param1Int1;
      } 
      int m = Math.round(-rectF.top);
      f = param1Int2;
      if (f < rectF.height()) {
        param1Int2 = Math.round(rectF.height() - f);
        param1Int1 = 0;
      } else {
        param1Int1 = m;
        param1Int2 = param1Int1;
      } 
      this.mCurrentX = k;
      this.mCurrentY = m;
      if (k != j || m != param1Int2)
        this.mScroller.fling(k, m, param1Int3, param1Int4, i, j, param1Int1, param1Int2, 0, 0); 
    }
    
    public void run() {
      if (this.mScroller.isFinished())
        return; 
      if (this.mScroller.computeScrollOffset()) {
        int j = this.mScroller.getCurrX();
        int i = this.mScroller.getCurrY();
        PhotoViewAttacher.this.mSuppMatrix.postTranslate((this.mCurrentX - j), (this.mCurrentY - i));
        PhotoViewAttacher.this.checkAndDisplayMatrix();
        this.mCurrentX = j;
        this.mCurrentY = i;
        Compat.postOnAnimation((View)PhotoViewAttacher.this.mImageView, this);
      } 
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\luck\picture\lib\photoview\PhotoViewAttacher.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */