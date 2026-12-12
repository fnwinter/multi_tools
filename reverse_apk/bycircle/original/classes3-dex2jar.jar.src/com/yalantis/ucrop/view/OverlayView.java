package com.yalantis.ucrop.view;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.TimeInterpolator;
import android.animation.ValueAnimator;
import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.Point;
import android.graphics.RectF;
import android.graphics.Region;
import android.util.AttributeSet;
import android.view.MotionEvent;
import android.view.View;
import android.view.animation.OvershootInterpolator;
import com.yalantis.ucrop.R;
import com.yalantis.ucrop.callback.OverlayViewChangeListener;
import com.yalantis.ucrop.util.DensityUtil;
import com.yalantis.ucrop.util.RectUtils;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;

public class OverlayView extends View {
  public static final boolean DEFAULT_CIRCLE_DIMMED_LAYER = false;
  
  public static final int DEFAULT_CROP_GRID_COLUMN_COUNT = 2;
  
  public static final int DEFAULT_CROP_GRID_ROW_COUNT = 2;
  
  public static final int DEFAULT_FREESTYLE_CROP_MODE = 0;
  
  public static final boolean DEFAULT_SHOW_CROP_FRAME = true;
  
  public static final boolean DEFAULT_SHOW_CROP_GRID = true;
  
  public static final int FREESTYLE_CROP_MODE_DISABLE = 0;
  
  public static final int FREESTYLE_CROP_MODE_ENABLE = 1;
  
  public static final int FREESTYLE_CROP_MODE_ENABLE_WITH_PASS_THROUGH = 2;
  
  private static final long SMOOTH_CENTER_DURATION = 1000L;
  
  private boolean isDragCenter;
  
  private OverlayViewChangeListener mCallback;
  
  private boolean mCircleDimmedLayer;
  
  private Path mCircularPath = new Path();
  
  private Paint mCropFrameCornersPaint = new Paint(1);
  
  private Paint mCropFramePaint = new Paint(1);
  
  protected float[] mCropGridCenter;
  
  private int mCropGridColumnCount;
  
  protected float[] mCropGridCorners;
  
  private Paint mCropGridPaint = new Paint(1);
  
  private int mCropGridRowCount;
  
  private int mCropRectCornerTouchAreaLineLength = getResources().getDimensionPixelSize(R.dimen.ucrop_default_crop_rect_corner_touch_area_line_length);
  
  private int mCropRectMinSize = getResources().getDimensionPixelSize(R.dimen.ucrop_default_crop_rect_min_size);
  
  private final RectF mCropViewRect = new RectF();
  
  private int mCurrentTouchCornerIndex = -1;
  
  private int mDimmedColor;
  
  private Paint mDimmedStrokePaint = new Paint(1);
  
  private int mFreestyleCropMode = 0;
  
  private float[] mGridPoints = null;
  
  private float mPreviousTouchX = -1.0F;
  
  private float mPreviousTouchY = -1.0F;
  
  private boolean mShouldSetupCropBounds;
  
  private boolean mShowCropFrame;
  
  private boolean mShowCropGrid;
  
  private float mTargetAspectRatio;
  
  private final RectF mTempRect = new RectF();
  
  protected int mThisHeight;
  
  protected int mThisWidth;
  
  private int mTouchPointThreshold = getResources().getDimensionPixelSize(R.dimen.ucrop_default_crop_rect_corner_touch_threshold);
  
  private ValueAnimator smoothAnimator;
  
  public OverlayView(Context paramContext) {
    this(paramContext, (AttributeSet)null);
  }
  
  public OverlayView(Context paramContext, AttributeSet paramAttributeSet) {
    this(paramContext, paramAttributeSet, 0);
  }
  
  public OverlayView(Context paramContext, AttributeSet paramAttributeSet, int paramInt) {
    super(paramContext, paramAttributeSet, paramInt);
    init();
  }
  
  private int getCurrentTouchIndex(float paramFloat1, float paramFloat2) {
    double d = this.mTouchPointThreshold;
    int i = -1;
    byte b = 0;
    while (b < 8) {
      double d2 = Math.sqrt(Math.pow((paramFloat1 - this.mCropGridCorners[b]), 2.0D) + Math.pow((paramFloat2 - this.mCropGridCorners[b + 1]), 2.0D));
      double d1 = d;
      if (d2 < d) {
        i = b / 2;
        d1 = d2;
      } 
      b += 2;
      d = d1;
    } 
    return (this.mFreestyleCropMode == 1 && i < 0 && this.mCropViewRect.contains(paramFloat1, paramFloat2)) ? 4 : i;
  }
  
  private void initCropFrameStyle(TypedArray paramTypedArray) {
    int i = paramTypedArray.getDimensionPixelSize(R.styleable.ucrop_UCropView_ucrop_frame_stroke_size, getResources().getDimensionPixelSize(R.dimen.ucrop_default_crop_frame_stoke_width));
    int j = paramTypedArray.getColor(R.styleable.ucrop_UCropView_ucrop_frame_color, getResources().getColor(R.color.ucrop_color_default_crop_frame));
    this.mCropFramePaint.setStrokeWidth(i);
    this.mCropFramePaint.setColor(j);
    this.mCropFramePaint.setStyle(Paint.Style.STROKE);
    this.mCropFrameCornersPaint.setStrokeWidth((i * 3));
    this.mCropFrameCornersPaint.setColor(j);
    this.mCropFrameCornersPaint.setStyle(Paint.Style.STROKE);
  }
  
  private void initCropGridStyle(TypedArray paramTypedArray) {
    int j = paramTypedArray.getDimensionPixelSize(R.styleable.ucrop_UCropView_ucrop_grid_stroke_size, getResources().getDimensionPixelSize(R.dimen.ucrop_default_crop_grid_stoke_width));
    int i = paramTypedArray.getColor(R.styleable.ucrop_UCropView_ucrop_grid_color, getResources().getColor(R.color.ucrop_color_default_crop_grid));
    this.mCropGridPaint.setStrokeWidth(j);
    this.mCropGridPaint.setColor(i);
    this.mCropGridRowCount = paramTypedArray.getInt(R.styleable.ucrop_UCropView_ucrop_grid_row_count, 2);
    this.mCropGridColumnCount = paramTypedArray.getInt(R.styleable.ucrop_UCropView_ucrop_grid_column_count, 2);
  }
  
  private void smoothToCenter() {
    Point point = new Point((getRight() + getLeft()) / 2, (getTop() + getBottom()) / 2);
    final int offsetY = (int)(point.y - this.mCropViewRect.centerY());
    final int offsetX = (int)(point.x - this.mCropViewRect.centerX());
    final RectF before = new RectF(this.mCropViewRect);
    (new RectF(this.mCropViewRect)).offset(j, i);
    ValueAnimator valueAnimator = this.smoothAnimator;
    if (valueAnimator != null)
      valueAnimator.cancel(); 
    valueAnimator = ValueAnimator.ofFloat(new float[] { 0.0F, 1.0F });
    this.smoothAnimator = valueAnimator;
    valueAnimator.setDuration(1000L);
    this.smoothAnimator.setInterpolator((TimeInterpolator)new OvershootInterpolator(1.0F));
    this.smoothAnimator.addListener((Animator.AnimatorListener)new AnimatorListenerAdapter() {
          final OverlayView this$0;
          
          public void onAnimationEnd(Animator param1Animator) {
            if (OverlayView.this.mCallback != null)
              OverlayView.this.mCallback.onCropRectUpdated(OverlayView.this.mCropViewRect); 
          }
        });
    this.smoothAnimator.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
          float lastAnimationValue = 0.0F;
          
          final OverlayView this$0;
          
          final RectF val$before;
          
          final int val$offsetX;
          
          final int val$offsetY;
          
          public void onAnimationUpdate(ValueAnimator param1ValueAnimator) {
            float f2 = offsetX * ((Float)param1ValueAnimator.getAnimatedValue()).floatValue();
            float f1 = offsetY * ((Float)param1ValueAnimator.getAnimatedValue()).floatValue();
            OverlayView.this.mCropViewRect.set(new RectF(before.left + f2, before.top + f1, before.right + f2, before.bottom + f1));
            OverlayView.this.updateGridPoints();
            OverlayView.this.postInvalidate();
            if (OverlayView.this.mCallback != null)
              OverlayView.this.mCallback.postTranslate(offsetX * (((Float)param1ValueAnimator.getAnimatedValue()).floatValue() - this.lastAnimationValue), offsetY * (((Float)param1ValueAnimator.getAnimatedValue()).floatValue() - this.lastAnimationValue)); 
            this.lastAnimationValue = ((Float)param1ValueAnimator.getAnimatedValue()).floatValue();
          }
        });
    this.smoothAnimator.start();
  }
  
  private void updateCropViewRect(float paramFloat1, float paramFloat2) {
    RectF rectF1;
    this.mTempRect.set(this.mCropViewRect);
    int i = this.mCurrentTouchCornerIndex;
    boolean bool = true;
    if (i != 0) {
      if (i != 1) {
        if (i != 2) {
          if (i != 3) {
            if (i == 4) {
              this.mTempRect.offset(paramFloat1 - this.mPreviousTouchX, paramFloat2 - this.mPreviousTouchY);
              if (this.mTempRect.left > getLeft() && this.mTempRect.top > getTop() && this.mTempRect.right < getRight() && this.mTempRect.bottom < getBottom()) {
                this.mCropViewRect.set(this.mTempRect);
                updateGridPoints();
                postInvalidate();
              } 
              return;
            } 
          } else {
            this.mTempRect.set(paramFloat1, this.mCropViewRect.top, this.mCropViewRect.right, paramFloat2);
          } 
        } else {
          this.mTempRect.set(this.mCropViewRect.left, this.mCropViewRect.top, paramFloat1, paramFloat2);
        } 
      } else {
        this.mTempRect.set(this.mCropViewRect.left, paramFloat2, paramFloat1, this.mCropViewRect.bottom);
      } 
    } else {
      this.mTempRect.set(paramFloat1, paramFloat2, this.mCropViewRect.right, this.mCropViewRect.bottom);
    } 
    if (this.mTempRect.height() >= this.mCropRectMinSize) {
      i = 1;
    } else {
      i = 0;
    } 
    if (this.mTempRect.width() < this.mCropRectMinSize)
      bool = false; 
    RectF rectF2 = this.mCropViewRect;
    if (bool) {
      paramFloat1 = this.mTempRect.left;
    } else {
      paramFloat1 = rectF2.left;
    } 
    if (i != 0) {
      rectF1 = this.mTempRect;
    } else {
      rectF1 = this.mCropViewRect;
    } 
    paramFloat2 = rectF1.top;
    if (bool) {
      rectF1 = this.mTempRect;
    } else {
      rectF1 = this.mCropViewRect;
    } 
    float f = rectF1.right;
    if (i != 0) {
      rectF1 = this.mTempRect;
    } else {
      rectF1 = this.mCropViewRect;
    } 
    rectF2.set(paramFloat1, paramFloat2, f, rectF1.bottom);
    if (i != 0 || bool) {
      updateGridPoints();
      postInvalidate();
    } 
  }
  
  private void updateGridPoints() {
    this.mCropGridCorners = RectUtils.getCornersFromRect(this.mCropViewRect);
    this.mCropGridCenter = RectUtils.getCenterFromRect(this.mCropViewRect);
    this.mGridPoints = null;
    this.mCircularPath.reset();
    this.mCircularPath.addCircle(this.mCropViewRect.centerX(), this.mCropViewRect.centerY(), Math.min(this.mCropViewRect.width(), this.mCropViewRect.height()) / 2.0F, Path.Direction.CW);
  }
  
  protected void drawCropGrid(Canvas paramCanvas) {
    if (this.mShowCropGrid) {
      if (this.mGridPoints == null && !this.mCropViewRect.isEmpty()) {
        byte b1;
        this.mGridPoints = new float[this.mCropGridRowCount * 4 + this.mCropGridColumnCount * 4];
        byte b2 = 0;
        int j = 0;
        int i = 0;
        while (true) {
          int k = i;
          b1 = b2;
          i = k;
          if (j < this.mCropGridRowCount) {
            this.mGridPoints[k] = this.mCropViewRect.left;
            float[] arrayOfFloat1 = this.mGridPoints;
            float f2 = this.mCropViewRect.height();
            float f1 = j + 1.0F;
            arrayOfFloat1[k + 1] = f2 * f1 / (this.mCropGridRowCount + 1) + this.mCropViewRect.top;
            this.mGridPoints[k + 2] = this.mCropViewRect.right;
            arrayOfFloat1 = this.mGridPoints;
            i = k + 4;
            arrayOfFloat1[k + 3] = this.mCropViewRect.height() * f1 / (this.mCropGridRowCount + 1) + this.mCropViewRect.top;
            j++;
            continue;
          } 
          break;
        } 
        while (true) {
          j = i;
          if (b1 < this.mCropGridColumnCount) {
            float[] arrayOfFloat1 = this.mGridPoints;
            float f1 = this.mCropViewRect.width();
            float f2 = b1 + 1.0F;
            arrayOfFloat1[j] = f1 * f2 / (this.mCropGridColumnCount + 1) + this.mCropViewRect.left;
            this.mGridPoints[j + 1] = this.mCropViewRect.top;
            this.mGridPoints[j + 2] = this.mCropViewRect.width() * f2 / (this.mCropGridColumnCount + 1) + this.mCropViewRect.left;
            arrayOfFloat1 = this.mGridPoints;
            i = j + 4;
            arrayOfFloat1[j + 3] = this.mCropViewRect.bottom;
            b1++;
            continue;
          } 
          break;
        } 
      } 
      float[] arrayOfFloat = this.mGridPoints;
      if (arrayOfFloat != null)
        paramCanvas.drawLines(arrayOfFloat, this.mCropGridPaint); 
    } 
    if (this.mShowCropFrame)
      paramCanvas.drawRect(this.mCropViewRect, this.mCropFramePaint); 
    if (this.mFreestyleCropMode != 0) {
      paramCanvas.save();
      this.mTempRect.set(this.mCropViewRect);
      RectF rectF = this.mTempRect;
      int i = this.mCropRectCornerTouchAreaLineLength;
      rectF.inset(i, -i);
      paramCanvas.clipRect(this.mTempRect, Region.Op.DIFFERENCE);
      this.mTempRect.set(this.mCropViewRect);
      rectF = this.mTempRect;
      i = this.mCropRectCornerTouchAreaLineLength;
      rectF.inset(-i, i);
      paramCanvas.clipRect(this.mTempRect, Region.Op.DIFFERENCE);
      paramCanvas.drawRect(this.mCropViewRect, this.mCropFrameCornersPaint);
      paramCanvas.restore();
    } 
  }
  
  protected void drawDimmedLayer(Canvas paramCanvas) {
    paramCanvas.save();
    if (this.mCircleDimmedLayer) {
      paramCanvas.clipPath(this.mCircularPath, Region.Op.DIFFERENCE);
    } else {
      paramCanvas.clipRect(this.mCropViewRect, Region.Op.DIFFERENCE);
    } 
    paramCanvas.drawColor(this.mDimmedColor);
    paramCanvas.restore();
    if (this.mCircleDimmedLayer)
      paramCanvas.drawCircle(this.mCropViewRect.centerX(), this.mCropViewRect.centerY(), Math.min(this.mCropViewRect.width(), this.mCropViewRect.height()) / 2.0F, this.mDimmedStrokePaint); 
  }
  
  public RectF getCropViewRect() {
    return this.mCropViewRect;
  }
  
  public int getFreestyleCropMode() {
    return this.mFreestyleCropMode;
  }
  
  public OverlayViewChangeListener getOverlayViewChangeListener() {
    return this.mCallback;
  }
  
  protected void init() {}
  
  @Deprecated
  public boolean isFreestyleCropEnabled() {
    int i = this.mFreestyleCropMode;
    boolean bool = true;
    if (i != 1)
      bool = false; 
    return bool;
  }
  
  protected void onDraw(Canvas paramCanvas) {
    super.onDraw(paramCanvas);
    drawDimmedLayer(paramCanvas);
    drawCropGrid(paramCanvas);
  }
  
  protected void onLayout(boolean paramBoolean, int paramInt1, int paramInt2, int paramInt3, int paramInt4) {
    super.onLayout(paramBoolean, paramInt1, paramInt2, paramInt3, paramInt4);
    if (paramBoolean) {
      paramInt4 = getPaddingLeft();
      int i = getPaddingTop();
      int j = getWidth();
      paramInt1 = getPaddingRight();
      paramInt2 = getHeight();
      paramInt3 = getPaddingBottom();
      this.mThisWidth = j - paramInt1 - paramInt4;
      this.mThisHeight = paramInt2 - paramInt3 - i;
      if (this.mShouldSetupCropBounds) {
        this.mShouldSetupCropBounds = false;
        setTargetAspectRatio(this.mTargetAspectRatio);
      } 
    } 
  }
  
  public boolean onTouchEvent(MotionEvent paramMotionEvent) {
    boolean bool1 = this.mCropViewRect.isEmpty();
    boolean bool = false;
    if (!bool1 && this.mFreestyleCropMode != 0) {
      float f1 = paramMotionEvent.getX();
      float f2 = paramMotionEvent.getY();
      if ((paramMotionEvent.getAction() & 0xFF) == 0) {
        int i = getCurrentTouchIndex(f1, f2);
        this.mCurrentTouchCornerIndex = i;
        if (i != -1)
          bool = true; 
        if (!bool) {
          this.mPreviousTouchX = -1.0F;
          this.mPreviousTouchY = -1.0F;
        } else if (this.mPreviousTouchX < 0.0F) {
          this.mPreviousTouchX = f1;
          this.mPreviousTouchY = f2;
        } 
        return bool;
      } 
      if ((paramMotionEvent.getAction() & 0xFF) == 2 && paramMotionEvent.getPointerCount() == 1 && this.mCurrentTouchCornerIndex != -1) {
        f1 = Math.min(Math.max(f1, getPaddingLeft()), (getWidth() - getPaddingRight()));
        f2 = Math.min(Math.max(f2, getPaddingTop()), (getHeight() - getPaddingBottom()));
        updateCropViewRect(f1, f2);
        this.mPreviousTouchX = f1;
        this.mPreviousTouchY = f2;
        return true;
      } 
      if ((paramMotionEvent.getAction() & 0xFF) == 1) {
        this.mPreviousTouchX = -1.0F;
        this.mPreviousTouchY = -1.0F;
        this.mCurrentTouchCornerIndex = -1;
        OverlayViewChangeListener overlayViewChangeListener = this.mCallback;
        if (overlayViewChangeListener != null)
          overlayViewChangeListener.onCropRectUpdated(this.mCropViewRect); 
        if (this.isDragCenter)
          smoothToCenter(); 
      } 
    } 
    return false;
  }
  
  protected void processStyledAttributes(TypedArray paramTypedArray) {
    this.mCircleDimmedLayer = paramTypedArray.getBoolean(R.styleable.ucrop_UCropView_ucrop_circle_dimmed_layer, false);
    int i = paramTypedArray.getColor(R.styleable.ucrop_UCropView_ucrop_dimmed_color, getResources().getColor(R.color.ucrop_color_default_dimmed));
    this.mDimmedColor = i;
    this.mDimmedStrokePaint.setColor(i);
    this.mDimmedStrokePaint.setStyle(Paint.Style.STROKE);
    this.mDimmedStrokePaint.setStrokeWidth(DensityUtil.dip2px(getContext(), 1.0F));
    initCropFrameStyle(paramTypedArray);
    this.mShowCropFrame = paramTypedArray.getBoolean(R.styleable.ucrop_UCropView_ucrop_show_frame, true);
    initCropGridStyle(paramTypedArray);
    this.mShowCropGrid = paramTypedArray.getBoolean(R.styleable.ucrop_UCropView_ucrop_show_grid, true);
  }
  
  public void setCircleDimmedLayer(boolean paramBoolean) {
    this.mCircleDimmedLayer = paramBoolean;
  }
  
  public void setCircleStrokeColor(int paramInt) {
    this.mDimmedStrokePaint.setColor(paramInt);
  }
  
  public void setCropFrameColor(int paramInt) {
    this.mCropFramePaint.setColor(paramInt);
  }
  
  public void setCropFrameStrokeWidth(int paramInt) {
    this.mCropFramePaint.setStrokeWidth(paramInt);
  }
  
  public void setCropGridColor(int paramInt) {
    this.mCropGridPaint.setColor(paramInt);
  }
  
  public void setCropGridColumnCount(int paramInt) {
    this.mCropGridColumnCount = paramInt;
    this.mGridPoints = null;
  }
  
  public void setCropGridRowCount(int paramInt) {
    this.mCropGridRowCount = paramInt;
    this.mGridPoints = null;
  }
  
  public void setCropGridStrokeWidth(int paramInt) {
    this.mCropGridPaint.setStrokeWidth(paramInt);
  }
  
  public void setDimmedColor(int paramInt) {
    this.mDimmedColor = paramInt;
  }
  
  public void setDimmedStrokeWidth(int paramInt) {
    this.mDimmedStrokePaint.setStrokeWidth(paramInt);
  }
  
  public void setDragSmoothToCenter(boolean paramBoolean) {
    this.isDragCenter = paramBoolean;
  }
  
  @Deprecated
  public void setFreestyleCropEnabled(boolean paramBoolean) {
    this.mFreestyleCropMode = paramBoolean;
  }
  
  public void setFreestyleCropMode(int paramInt) {
    this.mFreestyleCropMode = paramInt;
    postInvalidate();
  }
  
  public void setOverlayViewChangeListener(OverlayViewChangeListener paramOverlayViewChangeListener) {
    this.mCallback = paramOverlayViewChangeListener;
  }
  
  public void setShowCropFrame(boolean paramBoolean) {
    this.mShowCropFrame = paramBoolean;
  }
  
  public void setShowCropGrid(boolean paramBoolean) {
    this.mShowCropGrid = paramBoolean;
  }
  
  public void setTargetAspectRatio(float paramFloat) {
    this.mTargetAspectRatio = paramFloat;
    if (this.mThisWidth > 0) {
      setupCropBounds();
      postInvalidate();
    } else {
      this.mShouldSetupCropBounds = true;
    } 
  }
  
  public void setupCropBounds() {
    int i = this.mThisWidth;
    float f1 = i;
    float f2 = this.mTargetAspectRatio;
    int j = (int)(f1 / f2);
    int k = this.mThisHeight;
    if (j > k) {
      j = (int)(k * f2);
      i = (i - j) / 2;
      this.mCropViewRect.set((getPaddingLeft() + i), getPaddingTop(), (getPaddingLeft() + j + i), (getPaddingTop() + this.mThisHeight));
    } else {
      i = (k - j) / 2;
      this.mCropViewRect.set(getPaddingLeft(), (getPaddingTop() + i), (getPaddingLeft() + this.mThisWidth), (getPaddingTop() + j + i));
    } 
    OverlayViewChangeListener overlayViewChangeListener = this.mCallback;
    if (overlayViewChangeListener != null)
      overlayViewChangeListener.onCropRectUpdated(this.mCropViewRect); 
    updateGridPoints();
  }
  
  @Retention(RetentionPolicy.SOURCE)
  public static @interface FreestyleMode {}
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\yalanti\\ucrop\view\OverlayView.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */