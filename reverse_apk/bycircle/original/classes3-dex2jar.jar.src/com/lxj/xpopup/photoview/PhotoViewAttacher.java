package com.lxj.xpopup.photoview;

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
  private static float DEFAULT_MAX_SCALE = 4.0F;
  
  private static float DEFAULT_MID_SCALE = 2.5F;
  
  private static float DEFAULT_MIN_SCALE = 1.0F;
  
  private static int DEFAULT_ZOOM_DURATION = 200;
  
  private static final int HORIZONTAL_EDGE_BOTH = 2;
  
  private static final int HORIZONTAL_EDGE_LEFT = 0;
  
  private static final int HORIZONTAL_EDGE_NONE = -1;
  
  private static final int HORIZONTAL_EDGE_RIGHT = 1;
  
  private static int SINGLE_TOUCH = 1;
  
  private static final int VERTICAL_EDGE_BOTH = 2;
  
  private static final int VERTICAL_EDGE_BOTTOM = 1;
  
  private static final int VERTICAL_EDGE_NONE = -1;
  
  private static final int VERTICAL_EDGE_TOP = 0;
  
  public boolean isBottomEnd;
  
  public boolean isHorizontal;
  
  public boolean isLeftEnd;
  
  private boolean isLongImage = false;
  
  public boolean isRightEnd = false;
  
  public boolean isTopEnd;
  
  public boolean isVertical;
  
  private boolean mAllowParentInterceptOnEdge = true;
  
  private final Matrix mBaseMatrix = new Matrix();
  
  private float mBaseRotation;
  
  private boolean mBlockParentIntercept = false;
  
  private FlingRunnable mCurrentFlingRunnable;
  
  private final RectF mDisplayRect = new RectF();
  
  private final Matrix mDrawMatrix = new Matrix();
  
  private GestureDetector mGestureDetector;
  
  private int mHorizontalScrollEdge = 2;
  
  private ImageView mImageView;
  
  private Interpolator mInterpolator = (Interpolator)new AccelerateDecelerateInterpolator();
  
  private View.OnLongClickListener mLongClickListener;
  
  private OnMatrixChangedListener mMatrixChangeListener;
  
  private final float[] mMatrixValues = new float[9];
  
  private float mMaxScale = DEFAULT_MAX_SCALE;
  
  private float mMidScale = DEFAULT_MID_SCALE;
  
  private float mMinScale = DEFAULT_MIN_SCALE;
  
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
  
  private int mZoomDuration = DEFAULT_ZOOM_DURATION;
  
  private boolean mZoomEnabled = true;
  
  private OnGestureListener onGestureListener = new OnGestureListener() {
      final PhotoViewAttacher this$0;
      
      public void onDrag(float param1Float1, float param1Float2) {
        boolean bool;
        if (PhotoViewAttacher.this.mScaleDragDetector.isScaling())
          return; 
        if (PhotoViewAttacher.this.mOnViewDragListener != null)
          PhotoViewAttacher.this.mOnViewDragListener.onDrag(param1Float1, param1Float2); 
        PhotoViewAttacher.this.mSuppMatrix.postTranslate(param1Float1, param1Float2);
        PhotoViewAttacher.this.checkAndDisplayMatrix();
        PhotoViewAttacher photoViewAttacher = PhotoViewAttacher.this;
        if (photoViewAttacher.mVerticalScrollEdge == 0 && PhotoViewAttacher.this.getScale() != 1.0F) {
          bool = true;
        } else {
          bool = false;
        } 
        photoViewAttacher.isTopEnd = bool;
        photoViewAttacher = PhotoViewAttacher.this;
        if (photoViewAttacher.mVerticalScrollEdge == 1 && PhotoViewAttacher.this.getScale() != 1.0F) {
          bool = true;
        } else {
          bool = false;
        } 
        photoViewAttacher.isBottomEnd = bool;
        photoViewAttacher = PhotoViewAttacher.this;
        if (photoViewAttacher.mHorizontalScrollEdge == 0 && PhotoViewAttacher.this.getScale() != 1.0F) {
          bool = true;
        } else {
          bool = false;
        } 
        photoViewAttacher.isLeftEnd = bool;
        photoViewAttacher = PhotoViewAttacher.this;
        if (photoViewAttacher.mHorizontalScrollEdge == 1 && PhotoViewAttacher.this.getScale() != 1.0F) {
          bool = true;
        } else {
          bool = false;
        } 
        photoViewAttacher.isRightEnd = bool;
        ViewParent viewParent = PhotoViewAttacher.this.mImageView.getParent();
        if (viewParent == null)
          return; 
        if (PhotoViewAttacher.this.mAllowParentInterceptOnEdge && !PhotoViewAttacher.this.mScaleDragDetector.isScaling() && !PhotoViewAttacher.this.mBlockParentIntercept) {
          if ((PhotoViewAttacher.this.mHorizontalScrollEdge == 2 && !PhotoViewAttacher.this.isLongImage) || (PhotoViewAttacher.this.mHorizontalScrollEdge == 0 && param1Float1 >= 0.0F && PhotoViewAttacher.this.isHorizontal) || (PhotoViewAttacher.this.mHorizontalScrollEdge == 1 && param1Float1 <= 0.0F && PhotoViewAttacher.this.isHorizontal)) {
            viewParent.requestDisallowInterceptTouchEvent(false);
          } else if ((PhotoViewAttacher.this.mVerticalScrollEdge == 2 && PhotoViewAttacher.this.isVertical) || (PhotoViewAttacher.this.isTopEnd && param1Float2 > 0.0F && PhotoViewAttacher.this.isVertical) || (PhotoViewAttacher.this.isBottomEnd && param1Float2 < 0.0F && PhotoViewAttacher.this.isVertical)) {
            viewParent.requestDisallowInterceptTouchEvent(false);
          } else if (PhotoViewAttacher.this.isLongImage && ((PhotoViewAttacher.this.mVerticalScrollEdge == 0 && param1Float2 > 0.0F && PhotoViewAttacher.this.isVertical) || (PhotoViewAttacher.this.mVerticalScrollEdge == 1 && param1Float2 < 0.0F && PhotoViewAttacher.this.isVertical))) {
            viewParent.requestDisallowInterceptTouchEvent(false);
          } 
        } else if (PhotoViewAttacher.this.mHorizontalScrollEdge == 2 && PhotoViewAttacher.this.isLongImage && PhotoViewAttacher.this.isHorizontal) {
          viewParent.requestDisallowInterceptTouchEvent(false);
        } else if ((PhotoViewAttacher.this.mHorizontalScrollEdge == 1 || PhotoViewAttacher.this.mHorizontalScrollEdge == 0) && !PhotoViewAttacher.this.isLongImage && !PhotoViewAttacher.this.isHorizontal) {
          viewParent.requestDisallowInterceptTouchEvent(false);
        } else {
          viewParent.requestDisallowInterceptTouchEvent(true);
        } 
      }
      
      public void onFling(float param1Float1, float param1Float2, float param1Float3, float param1Float4) {
        PhotoViewAttacher photoViewAttacher2 = PhotoViewAttacher.this;
        PhotoViewAttacher photoViewAttacher1 = PhotoViewAttacher.this;
        PhotoViewAttacher.access$1002(photoViewAttacher2, new PhotoViewAttacher.FlingRunnable(photoViewAttacher1.mImageView.getContext()));
        PhotoViewAttacher.FlingRunnable flingRunnable = PhotoViewAttacher.this.mCurrentFlingRunnable;
        photoViewAttacher2 = PhotoViewAttacher.this;
        int i = photoViewAttacher2.getImageViewWidth(photoViewAttacher2.mImageView);
        photoViewAttacher2 = PhotoViewAttacher.this;
        flingRunnable.fling(i, photoViewAttacher2.getImageViewHeight(photoViewAttacher2.mImageView), (int)param1Float3, (int)param1Float4);
        PhotoViewAttacher.this.mImageView.post(PhotoViewAttacher.this.mCurrentFlingRunnable);
      }
      
      public void onScale(float param1Float1, float param1Float2, float param1Float3) {
        if (PhotoViewAttacher.this.getScale() < PhotoViewAttacher.this.mMaxScale || param1Float1 < 1.0F) {
          if (PhotoViewAttacher.this.mScaleChangeListener != null)
            PhotoViewAttacher.this.mScaleChangeListener.onScaleChange(param1Float1, param1Float2, param1Float3); 
          PhotoViewAttacher.this.mSuppMatrix.postScale(param1Float1, param1Float1, param1Float2, param1Float3);
          PhotoViewAttacher.this.checkAndDisplayMatrix();
        } 
      }
    };
  
  float x;
  
  float y;
  
  public PhotoViewAttacher(ImageView paramImageView) {
    this.mImageView = paramImageView;
    paramImageView.setOnTouchListener(this);
    paramImageView.addOnLayoutChangeListener(this);
    if (paramImageView.isInEditMode())
      return; 
    this.mBaseRotation = 0.0F;
    this.mScaleDragDetector = new CustomGestureDetector(paramImageView.getContext(), this.onGestureListener);
    GestureDetector gestureDetector = new GestureDetector(paramImageView.getContext(), (GestureDetector.OnGestureListener)new GestureDetector.SimpleOnGestureListener() {
          final PhotoViewAttacher this$0;
          
          public boolean onFling(MotionEvent param1MotionEvent1, MotionEvent param1MotionEvent2, float param1Float1, float param1Float2) {
            if (PhotoViewAttacher.this.mSingleFlingListener != null) {
              if (PhotoViewAttacher.this.getScale() > PhotoViewAttacher.DEFAULT_MIN_SCALE)
                return false; 
              if (param1MotionEvent1.getPointerCount() <= PhotoViewAttacher.SINGLE_TOUCH && param1MotionEvent2.getPointerCount() <= PhotoViewAttacher.SINGLE_TOUCH)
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
              float f3 = PhotoViewAttacher.this.getScale();
              float f1 = param1MotionEvent.getX();
              float f2 = param1MotionEvent.getY();
              if (f3 < PhotoViewAttacher.this.getMediumScale()) {
                PhotoViewAttacher photoViewAttacher = PhotoViewAttacher.this;
                photoViewAttacher.setScale(photoViewAttacher.getMediumScale(), f1, f2, true);
              } else if (f3 >= PhotoViewAttacher.this.getMediumScale() && f3 < PhotoViewAttacher.this.getMaximumScale()) {
                PhotoViewAttacher photoViewAttacher = PhotoViewAttacher.this;
                photoViewAttacher.setScale(photoViewAttacher.getMaximumScale(), f1, f2, true);
              } else {
                PhotoViewAttacher photoViewAttacher = PhotoViewAttacher.this;
                photoViewAttacher.setScale(photoViewAttacher.getMinimumScale(), f1, f2, true);
              } 
            } catch (ArrayIndexOutOfBoundsException arrayIndexOutOfBoundsException) {}
            return true;
          }
          
          public boolean onDoubleTapEvent(MotionEvent param1MotionEvent) {
            return true;
          }
          
          public boolean onSingleTapConfirmed(MotionEvent param1MotionEvent) {
            if (PhotoViewAttacher.this.mOnClickListener != null)
              PhotoViewAttacher.this.mOnClickListener.onClick((View)PhotoViewAttacher.this.mImageView); 
            RectF rectF = PhotoViewAttacher.this.getDisplayRect();
            float f2 = param1MotionEvent.getX();
            float f1 = param1MotionEvent.getY();
            if (PhotoViewAttacher.this.mViewTapListener != null)
              PhotoViewAttacher.this.mViewTapListener.onViewTap((View)PhotoViewAttacher.this.mImageView, f2, f1); 
            if (rectF != null) {
              if (rectF.contains(f2, f1)) {
                f2 = (f2 - rectF.left) / rectF.width();
                f1 = (f1 - rectF.top) / rectF.height();
                if (PhotoViewAttacher.this.mPhotoTapListener != null)
                  PhotoViewAttacher.this.mPhotoTapListener.onPhotoTap(PhotoViewAttacher.this.mImageView, f2, f1); 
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
    if (f2 <= f1 && rectF.top >= 0.0F) {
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
    } else if (rectF.top >= 0.0F) {
      this.mVerticalScrollEdge = 0;
      f1 = -rectF.top;
    } else if (rectF.bottom <= f1) {
      this.mVerticalScrollEdge = 1;
      f1 -= rectF.bottom;
    } else {
      this.mVerticalScrollEdge = -1;
      f1 = 0.0F;
    } 
    f2 = getImageViewWidth(this.mImageView);
    if (f4 <= f2 && rectF.left >= 0.0F) {
      int i = null.$SwitchMap$android$widget$ImageView$ScaleType[this.mScaleType.ordinal()];
      if (i != 2) {
        if (i != 3) {
          f2 = (f2 - f4) / 2.0F;
          f3 = rectF.left;
        } else {
          f2 -= f4;
          f3 = rectF.left;
        } 
        f2 -= f3;
      } else {
        f2 = -rectF.left;
      } 
      this.mHorizontalScrollEdge = 2;
    } else if (rectF.left >= 0.0F) {
      this.mHorizontalScrollEdge = 0;
      f2 = -rectF.left;
    } else if (rectF.right <= f2) {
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
    return paramImageView.getWidth() - paramImageView.getPaddingStart() - paramImageView.getPaddingEnd();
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
    float f3 = getImageViewHeight(this.mImageView);
    int j = paramDrawable.getIntrinsicWidth();
    int i = paramDrawable.getIntrinsicHeight();
    this.mBaseMatrix.reset();
    float f4 = j;
    float f5 = f1 / f4;
    float f2 = i;
    float f6 = f3 / f2;
    if (this.mScaleType == ImageView.ScaleType.CENTER) {
      this.mBaseMatrix.postTranslate((f1 - f4) / 2.0F, (f3 - f2) / 2.0F);
    } else if (this.mScaleType == ImageView.ScaleType.CENTER_CROP) {
      f5 = Math.max(f5, f6);
      this.mBaseMatrix.postScale(f5, f5);
      this.mBaseMatrix.postTranslate((f1 - f4 * f5) / 2.0F, (f3 - f2 * f5) / 2.0F);
    } else if (this.mScaleType == ImageView.ScaleType.CENTER_INSIDE) {
      f5 = Math.min(1.0F, Math.min(f5, f6));
      this.mBaseMatrix.postScale(f5, f5);
      this.mBaseMatrix.postTranslate((f1 - f4 * f5) / 2.0F, (f3 - f2 * f5) / 2.0F);
    } else {
      RectF rectF1 = new RectF(0.0F, 0.0F, f4, f2);
      RectF rectF2 = new RectF(0.0F, 0.0F, f1, f3);
      if ((int)this.mBaseRotation % 180 != 0)
        rectF1 = new RectF(0.0F, 0.0F, f2, f4); 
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
      } else if (f2 * 1.0F / f4 > f3 * 1.0F / f1) {
        this.isLongImage = true;
        this.mBaseMatrix.setRectToRect(rectF1, new RectF(0.0F, 0.0F, f1, f2 * f5), Matrix.ScaleToFit.START);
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
  
  public float getValue(Matrix paramMatrix, int paramInt) {
    paramMatrix.getValues(this.mMatrixValues);
    return this.mMatrixValues[paramInt];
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
    //   4: istore #10
    //   6: iconst_0
    //   7: istore #9
    //   9: iconst_0
    //   10: istore #8
    //   12: iload #9
    //   14: istore #7
    //   16: iload #10
    //   18: ifeq -> 528
    //   21: iload #9
    //   23: istore #7
    //   25: aload_1
    //   26: checkcast android/widget/ImageView
    //   29: invokestatic hasDrawable : (Landroid/widget/ImageView;)Z
    //   32: ifeq -> 528
    //   35: aload_2
    //   36: invokevirtual getAction : ()I
    //   39: istore #5
    //   41: iload #5
    //   43: ifeq -> 341
    //   46: iload #5
    //   48: iconst_1
    //   49: if_icmpeq -> 219
    //   52: iload #5
    //   54: iconst_2
    //   55: if_icmpeq -> 67
    //   58: iload #5
    //   60: iconst_3
    //   61: if_icmpeq -> 219
    //   64: goto -> 377
    //   67: aload_2
    //   68: invokevirtual getX : ()F
    //   71: aload_0
    //   72: getfield x : F
    //   75: fsub
    //   76: invokestatic abs : (F)F
    //   79: fstore_3
    //   80: aload_2
    //   81: invokevirtual getY : ()F
    //   84: aload_0
    //   85: getfield y : F
    //   88: fsub
    //   89: invokestatic abs : (F)F
    //   92: fstore #4
    //   94: aload_0
    //   95: getfield isLongImage : Z
    //   98: ifeq -> 150
    //   101: fload #4
    //   103: fload_3
    //   104: fcmpl
    //   105: ifle -> 114
    //   108: iconst_1
    //   109: istore #7
    //   111: goto -> 117
    //   114: iconst_0
    //   115: istore #7
    //   117: aload_0
    //   118: iload #7
    //   120: putfield isVertical : Z
    //   123: fload_3
    //   124: fload #4
    //   126: fconst_2
    //   127: fmul
    //   128: fcmpl
    //   129: ifle -> 138
    //   132: iconst_1
    //   133: istore #7
    //   135: goto -> 141
    //   138: iconst_0
    //   139: istore #7
    //   141: aload_0
    //   142: iload #7
    //   144: putfield isHorizontal : Z
    //   147: goto -> 377
    //   150: aload_0
    //   151: invokevirtual getScale : ()F
    //   154: f2d
    //   155: dconst_1
    //   156: dcmpl
    //   157: ifeq -> 173
    //   160: fload #4
    //   162: fload_3
    //   163: fcmpl
    //   164: ifle -> 173
    //   167: iconst_1
    //   168: istore #7
    //   170: goto -> 176
    //   173: iconst_0
    //   174: istore #7
    //   176: aload_0
    //   177: iload #7
    //   179: putfield isVertical : Z
    //   182: aload_0
    //   183: invokevirtual getScale : ()F
    //   186: f2d
    //   187: dconst_1
    //   188: dcmpl
    //   189: ifeq -> 207
    //   192: fload_3
    //   193: fload #4
    //   195: fconst_2
    //   196: fmul
    //   197: fcmpl
    //   198: ifle -> 207
    //   201: iconst_1
    //   202: istore #7
    //   204: goto -> 210
    //   207: iconst_0
    //   208: istore #7
    //   210: aload_0
    //   211: iload #7
    //   213: putfield isHorizontal : Z
    //   216: goto -> 377
    //   219: aload_0
    //   220: iconst_0
    //   221: putfield isTopEnd : Z
    //   224: aload_0
    //   225: invokevirtual getScale : ()F
    //   228: aload_0
    //   229: getfield mMinScale : F
    //   232: fcmpg
    //   233: ifge -> 284
    //   236: aload_0
    //   237: invokevirtual getDisplayRect : ()Landroid/graphics/RectF;
    //   240: astore #11
    //   242: aload #11
    //   244: ifnull -> 377
    //   247: aload_1
    //   248: new com/lxj/xpopup/photoview/PhotoViewAttacher$AnimatedZoomRunnable
    //   251: dup
    //   252: aload_0
    //   253: aload_0
    //   254: invokevirtual getScale : ()F
    //   257: aload_0
    //   258: getfield mMinScale : F
    //   261: aload #11
    //   263: invokevirtual centerX : ()F
    //   266: aload #11
    //   268: invokevirtual centerY : ()F
    //   271: invokespecial <init> : (Lcom/lxj/xpopup/photoview/PhotoViewAttacher;FFFF)V
    //   274: invokevirtual post : (Ljava/lang/Runnable;)Z
    //   277: pop
    //   278: iconst_1
    //   279: istore #7
    //   281: goto -> 380
    //   284: aload_0
    //   285: invokevirtual getScale : ()F
    //   288: aload_0
    //   289: getfield mMaxScale : F
    //   292: fcmpl
    //   293: ifle -> 377
    //   296: aload_0
    //   297: invokevirtual getDisplayRect : ()Landroid/graphics/RectF;
    //   300: astore #11
    //   302: aload #11
    //   304: ifnull -> 377
    //   307: aload_1
    //   308: new com/lxj/xpopup/photoview/PhotoViewAttacher$AnimatedZoomRunnable
    //   311: dup
    //   312: aload_0
    //   313: aload_0
    //   314: invokevirtual getScale : ()F
    //   317: aload_0
    //   318: getfield mMaxScale : F
    //   321: aload #11
    //   323: invokevirtual centerX : ()F
    //   326: aload #11
    //   328: invokevirtual centerY : ()F
    //   331: invokespecial <init> : (Lcom/lxj/xpopup/photoview/PhotoViewAttacher;FFFF)V
    //   334: invokevirtual post : (Ljava/lang/Runnable;)Z
    //   337: pop
    //   338: goto -> 278
    //   341: aload_0
    //   342: aload_2
    //   343: invokevirtual getX : ()F
    //   346: putfield x : F
    //   349: aload_0
    //   350: aload_2
    //   351: invokevirtual getY : ()F
    //   354: putfield y : F
    //   357: aload_1
    //   358: invokevirtual getParent : ()Landroid/view/ViewParent;
    //   361: astore_1
    //   362: aload_0
    //   363: invokespecial cancelFling : ()V
    //   366: aload_1
    //   367: ifnull -> 377
    //   370: aload_1
    //   371: iconst_1
    //   372: invokeinterface requestDisallowInterceptTouchEvent : (Z)V
    //   377: iconst_0
    //   378: istore #7
    //   380: aload_0
    //   381: getfield mScaleDragDetector : Lcom/lxj/xpopup/photoview/CustomGestureDetector;
    //   384: astore_1
    //   385: aload_1
    //   386: ifnull -> 496
    //   389: aload_1
    //   390: invokevirtual isScaling : ()Z
    //   393: istore #10
    //   395: aload_0
    //   396: getfield mScaleDragDetector : Lcom/lxj/xpopup/photoview/CustomGestureDetector;
    //   399: invokevirtual isDragging : ()Z
    //   402: istore #7
    //   404: aload_0
    //   405: getfield mScaleDragDetector : Lcom/lxj/xpopup/photoview/CustomGestureDetector;
    //   408: aload_2
    //   409: invokevirtual onTouchEvent : (Landroid/view/MotionEvent;)Z
    //   412: istore #9
    //   414: iload #10
    //   416: ifne -> 435
    //   419: aload_0
    //   420: getfield mScaleDragDetector : Lcom/lxj/xpopup/photoview/CustomGestureDetector;
    //   423: invokevirtual isScaling : ()Z
    //   426: ifne -> 435
    //   429: iconst_1
    //   430: istore #5
    //   432: goto -> 438
    //   435: iconst_0
    //   436: istore #5
    //   438: iload #7
    //   440: ifne -> 459
    //   443: aload_0
    //   444: getfield mScaleDragDetector : Lcom/lxj/xpopup/photoview/CustomGestureDetector;
    //   447: invokevirtual isDragging : ()Z
    //   450: ifne -> 459
    //   453: iconst_1
    //   454: istore #6
    //   456: goto -> 462
    //   459: iconst_0
    //   460: istore #6
    //   462: iload #8
    //   464: istore #7
    //   466: iload #5
    //   468: ifeq -> 483
    //   471: iload #8
    //   473: istore #7
    //   475: iload #6
    //   477: ifeq -> 483
    //   480: iconst_1
    //   481: istore #7
    //   483: aload_0
    //   484: iload #7
    //   486: putfield mBlockParentIntercept : Z
    //   489: iload #9
    //   491: istore #8
    //   493: goto -> 500
    //   496: iload #7
    //   498: istore #8
    //   500: aload_0
    //   501: getfield mGestureDetector : Landroid/view/GestureDetector;
    //   504: astore_1
    //   505: iload #8
    //   507: istore #7
    //   509: aload_1
    //   510: ifnull -> 528
    //   513: iload #8
    //   515: istore #7
    //   517: aload_1
    //   518: aload_2
    //   519: invokevirtual onTouchEvent : (Landroid/view/MotionEvent;)Z
    //   522: ifeq -> 528
    //   525: iconst_1
    //   526: istore #7
    //   528: iload #7
    //   530: ireturn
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
    if (paramBoolean) {
      this.mImageView.post(new AnimatedZoomRunnable(getScale(), paramFloat1, paramFloat2, paramFloat3));
    } else {
      this.mSuppMatrix.setScale(paramFloat1, paramFloat1, paramFloat2, paramFloat3);
      checkAndDisplayMatrix();
    } 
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
        int i = this.mScroller.getCurrX();
        int j = this.mScroller.getCurrY();
        PhotoViewAttacher.this.mSuppMatrix.postTranslate((this.mCurrentX - i), (this.mCurrentY - j));
        PhotoViewAttacher.this.checkAndDisplayMatrix();
        this.mCurrentX = i;
        this.mCurrentY = j;
        Compat.postOnAnimation((View)PhotoViewAttacher.this.mImageView, this);
      } 
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\lxj\xpopup\photoview\PhotoViewAttacher.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */