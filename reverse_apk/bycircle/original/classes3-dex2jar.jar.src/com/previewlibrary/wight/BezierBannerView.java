package com.previewlibrary.wight;

import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import android.util.AttributeSet;
import android.util.Log;
import android.view.View;
import android.view.animation.AccelerateDecelerateInterpolator;
import android.view.animation.Interpolator;
import androidx.viewpager.widget.ViewPager;
import com.previewlibrary.R;

public class BezierBannerView extends View implements ViewPager.OnPageChangeListener {
  public static int DIRECTION_LEFT = 1;
  
  public static int DIRECTION_RIGHT = 2;
  
  private static final String TAG = "com.previewlibrary.wight.BezierBannerView";
  
  private int MOVE_STEP_ONE = 1;
  
  private int MOVE_STEP_TWO = 2;
  
  Interpolator accelerateinterpolator = (Interpolator)new AccelerateDecelerateInterpolator();
  
  private boolean autoMove = false;
  
  float controlPointX;
  
  float controlPointY;
  
  private int count;
  
  private float distance = 80.0F;
  
  float endPointX;
  
  float endPointY;
  
  float mCenterPointX;
  
  float mCenterPointY;
  
  private float mChangeBgRadius;
  
  private float mChangeRadius;
  
  private Paint mCirclePaint;
  
  private Paint mCirclePaint2;
  
  private int mDrection;
  
  private float mNomarlRadius = 20.0F;
  
  private float mOriginProgress;
  
  private Path mPath = new Path();
  
  private Path mPath2 = new Path();
  
  private float mProgress = 0.0F;
  
  private float mProgress2 = 0.0F;
  
  private float mRadius = 30.0F;
  
  private int mSelectedColor;
  
  private int mSelectedIndex = 0;
  
  float mStartX;
  
  float mStartY;
  
  private float mSupportChangeRadius;
  
  float mSupportCircleX;
  
  float mSupportCircleY;
  
  private float mSupport_Next_ChangeRadius;
  
  float mSupport_next_centerX;
  
  float mSupport_next_centerY;
  
  private int mUnSelectedColor;
  
  float mbgNextPointX;
  
  float mbgNextPointY;
  
  public BezierBannerView(Context paramContext) {
    this(paramContext, (AttributeSet)null);
  }
  
  public BezierBannerView(Context paramContext, AttributeSet paramAttributeSet) {
    this(paramContext, paramAttributeSet, 0);
  }
  
  public BezierBannerView(Context paramContext, AttributeSet paramAttributeSet, int paramInt) {
    super(paramContext, paramAttributeSet, paramInt);
    initattrs(paramAttributeSet);
    initPaint();
  }
  
  private float getCenterPointAt(int paramInt) {
    if (paramInt == 0)
      return this.mRadius; 
    float f1 = paramInt;
    float f3 = this.distance;
    float f2 = this.mNomarlRadius;
    return f1 * (f3 + 2.0F * f2) + f2 + this.mRadius - f2;
  }
  
  private void initPaint() {
    Paint paint = new Paint(1);
    paint.setColor(this.mSelectedColor);
    paint.setStyle(Paint.Style.FILL);
    paint.setAntiAlias(true);
    paint.setDither(true);
    this.mCirclePaint = paint;
    paint = new Paint(1);
    paint.setColor(this.mUnSelectedColor);
    paint.setStyle(Paint.Style.FILL);
    paint.setAntiAlias(true);
    paint.setDither(true);
    this.mCirclePaint2 = paint;
  }
  
  private void initattrs(AttributeSet paramAttributeSet) {
    TypedArray typedArray = getContext().obtainStyledAttributes(paramAttributeSet, R.styleable.BezierBannerView);
    this.mSelectedColor = typedArray.getColor(R.styleable.BezierBannerView_selectedColor, -1);
    this.mUnSelectedColor = typedArray.getColor(R.styleable.BezierBannerView_unSelectedColor, -5592406);
    this.mRadius = typedArray.getDimension(R.styleable.BezierBannerView_selectedRaduis, this.mRadius);
    this.mNomarlRadius = typedArray.getDimension(R.styleable.BezierBannerView_unSelectedRaduis, this.mNomarlRadius);
    this.distance = typedArray.getDimension(R.styleable.BezierBannerView_spacing, this.distance);
    typedArray.recycle();
  }
  
  private void moveToNext() {
    this.mPath.reset();
    this.mPath2.reset();
    float f2 = this.accelerateinterpolator.getInterpolation(this.mOriginProgress);
    this.mCenterPointX = getValue(getCenterPointAt(this.mSelectedIndex), getCenterPointAt(this.mSelectedIndex + 1) - this.mRadius, this.MOVE_STEP_TWO);
    float f1 = this.mRadius;
    this.mCenterPointY = f1;
    this.mChangeRadius = getValue(f1, 0.0F, f2);
    double d = Math.toRadians(getValue(45.0F, 0.0F, this.MOVE_STEP_ONE));
    float f3 = (float)(Math.sin(d) * this.mChangeRadius);
    f1 = (float)(Math.cos(d) * this.mChangeRadius);
    this.mSupportCircleX = getValue(getCenterPointAt(this.mSelectedIndex) + this.mRadius, getCenterPointAt(this.mSelectedIndex + 1), this.MOVE_STEP_ONE);
    float f4 = this.mRadius;
    this.mSupportCircleY = f4;
    this.mSupportChangeRadius = getValue(0.0F, f4, f2);
    d = Math.toRadians(getValue(0.0F, 45.0F, this.MOVE_STEP_TWO));
    f4 = (float)(Math.sin(d) * this.mSupportChangeRadius);
    float f5 = (float)(Math.cos(d) * this.mSupportChangeRadius);
    this.mStartX = this.mCenterPointX + f3;
    this.mStartY = this.mCenterPointY - f1;
    this.endPointX = this.mSupportCircleX - f4;
    this.endPointY = this.mRadius - f5;
    this.controlPointX = getValueForAll(getCenterPointAt(this.mSelectedIndex) + this.mRadius, getCenterPointAt(this.mSelectedIndex + 1) - this.mRadius);
    this.controlPointY = this.mRadius;
    this.mPath.moveTo(this.mStartX, this.mStartY);
    this.mPath.quadTo(this.controlPointX, this.controlPointY, this.endPointX, this.endPointY);
    this.mPath.lineTo(this.endPointX, this.mRadius + f5);
    this.mPath.quadTo(this.controlPointX, this.mRadius, this.mStartX, this.mStartY + f1 * 2.0F);
    this.mPath.lineTo(this.mStartX, this.mStartY);
    this.mbgNextPointX = getValue(getCenterPointAt(this.mSelectedIndex + 1), getCenterPointAt(this.mSelectedIndex) + this.mNomarlRadius, this.MOVE_STEP_TWO);
    this.mbgNextPointY = this.mRadius;
    this.mChangeBgRadius = getValue(this.mNomarlRadius, 0.0F, f2);
    d = Math.toRadians(getValue(45.0F, 0.0F, this.MOVE_STEP_ONE));
    f3 = (float)(Math.sin(d) * this.mChangeBgRadius);
    f1 = (float)(Math.cos(d) * this.mChangeBgRadius);
    this.mSupport_next_centerX = getValue(getCenterPointAt(this.mSelectedIndex + 1) - this.mNomarlRadius, getCenterPointAt(this.mSelectedIndex), this.MOVE_STEP_ONE);
    this.mSupport_next_centerY = this.mRadius;
    this.mSupport_Next_ChangeRadius = getValue(0.0F, this.mNomarlRadius, f2);
    d = Math.toRadians(getValue(0.0F, 45.0F, this.MOVE_STEP_TWO));
    f5 = (float)(Math.sin(d) * this.mSupport_Next_ChangeRadius);
    f2 = (float)(Math.cos(d) * this.mSupport_Next_ChangeRadius);
    f4 = this.mbgNextPointX - f3;
    f3 = this.mbgNextPointY - f1;
    float f8 = this.mSupport_next_centerX + f5;
    f5 = this.mSupport_next_centerY;
    float f6 = getValueForAll(getCenterPointAt(this.mSelectedIndex + 1) - this.mNomarlRadius, getCenterPointAt(this.mSelectedIndex) + this.mNomarlRadius);
    float f7 = this.mRadius;
    this.mPath2.moveTo(f4, f3);
    this.mPath2.quadTo(f6, f7, f8, f5 - f2);
    this.mPath2.lineTo(f8, this.mRadius + f2);
    this.mPath2.quadTo(f6, f7, f4, f1 * 2.0F + f3);
    this.mPath2.lineTo(f4, f3);
  }
  
  private void moveToPrivous() {
    this.mPath.reset();
    this.mPath2.reset();
    float f2 = this.accelerateinterpolator.getInterpolation(this.mOriginProgress);
    this.mCenterPointX = getValue(getCenterPointAt(this.mSelectedIndex), getCenterPointAt(this.mSelectedIndex - 1) + this.mRadius, this.MOVE_STEP_TWO);
    float f1 = this.mRadius;
    this.mCenterPointY = f1;
    this.mChangeRadius = getValue(f1, 0.0F, f2);
    double d = Math.toRadians(getValue(45.0F, 0.0F, this.MOVE_STEP_ONE));
    f1 = (float)(Math.sin(d) * this.mChangeRadius);
    float f3 = (float)(Math.cos(d) * this.mChangeRadius);
    this.mSupportCircleX = getValue(getCenterPointAt(this.mSelectedIndex) - this.mRadius, getCenterPointAt(this.mSelectedIndex - 1), this.MOVE_STEP_ONE);
    float f4 = this.mRadius;
    this.mSupportCircleY = f4;
    this.mSupportChangeRadius = getValue(0.0F, f4, f2);
    d = Math.toRadians(getValue(0.0F, 45.0F, this.MOVE_STEP_TWO));
    float f5 = (float)(Math.sin(d) * this.mSupportChangeRadius);
    f4 = (float)(Math.cos(d) * this.mSupportChangeRadius);
    this.mStartX = this.mCenterPointX - f1;
    this.mStartY = this.mCenterPointY - f3;
    this.endPointX = this.mSupportCircleX + f5;
    this.endPointY = this.mRadius - f4;
    this.controlPointX = getValueForAll(getCenterPointAt(this.mSelectedIndex) - this.mRadius, getCenterPointAt(this.mSelectedIndex - 1) + this.mRadius);
    this.controlPointY = this.mRadius;
    this.mPath.moveTo(this.mStartX, this.mStartY);
    this.mPath.quadTo(this.controlPointX, this.controlPointY, this.endPointX, this.endPointY);
    this.mPath.lineTo(this.endPointX, this.mRadius + f4);
    this.mPath.quadTo(this.controlPointX, this.mRadius, this.mStartX, this.mStartY + f3 * 2.0F);
    this.mPath.lineTo(this.mStartX, this.mStartY);
    this.mbgNextPointX = getValue(getCenterPointAt(this.mSelectedIndex - 1), getCenterPointAt(this.mSelectedIndex) - this.mNomarlRadius, this.MOVE_STEP_TWO);
    this.mbgNextPointY = this.mRadius;
    this.mChangeBgRadius = getValue(this.mNomarlRadius, 0.0F, f2);
    d = Math.toRadians(getValue(45.0F, 0.0F, this.MOVE_STEP_ONE));
    f3 = (float)(Math.sin(d) * this.mChangeBgRadius);
    f1 = (float)(Math.cos(d) * this.mChangeBgRadius);
    this.mSupport_next_centerX = getValue(getCenterPointAt(this.mSelectedIndex - 1) + this.mNomarlRadius, getCenterPointAt(this.mSelectedIndex), this.MOVE_STEP_ONE);
    this.mSupport_next_centerY = this.mRadius;
    this.mSupport_Next_ChangeRadius = getValue(0.0F, this.mNomarlRadius, f2);
    d = Math.toRadians(getValue(0.0F, 45.0F, this.MOVE_STEP_TWO));
    f5 = (float)(Math.sin(d) * this.mSupport_Next_ChangeRadius);
    f2 = (float)(Math.cos(d) * this.mSupport_Next_ChangeRadius);
    f3 = this.mbgNextPointX + f3;
    f4 = this.mbgNextPointY - f1;
    float f6 = this.mSupport_next_centerX - f5;
    float f8 = this.mSupport_next_centerY;
    float f7 = getValueForAll(getCenterPointAt(this.mSelectedIndex - 1) + this.mNomarlRadius, getCenterPointAt(this.mSelectedIndex) - this.mNomarlRadius);
    f5 = this.mRadius;
    this.mPath2.moveTo(f3, f4);
    this.mPath2.quadTo(f7, f5, f6, f8 - f2);
    this.mPath2.lineTo(f6, this.mRadius + f2);
    this.mPath2.quadTo(f7, f5, f3, f1 * 2.0F + f4);
    this.mPath2.lineTo(f3, f4);
  }
  
  public void attachToViewpager(ViewPager paramViewPager) {
    paramViewPager.addOnPageChangeListener(this);
    this.count = paramViewPager.getAdapter().getCount();
    this.mSelectedIndex = paramViewPager.getCurrentItem();
    moveToNext();
    this.mDrection = DIRECTION_RIGHT;
    invalidate();
  }
  
  public float getValue(float paramFloat1, float paramFloat2, float paramFloat3) {
    return paramFloat1 + (paramFloat2 - paramFloat1) * paramFloat3;
  }
  
  public float getValue(float paramFloat1, float paramFloat2, int paramInt) {
    if (paramInt == this.MOVE_STEP_ONE) {
      paramFloat2 -= paramFloat1;
      float f1 = this.mProgress;
      return paramFloat1 + paramFloat2 * f1;
    } 
    paramFloat2 -= paramFloat1;
    float f = this.mProgress2;
    return paramFloat1 + paramFloat2 * f;
  }
  
  public float getValueForAll(float paramFloat1, float paramFloat2) {
    return paramFloat1 + (paramFloat2 - paramFloat1) * this.mOriginProgress;
  }
  
  protected void onDraw(Canvas paramCanvas) {
    super.onDraw(paramCanvas);
    paramCanvas.save();
    paramCanvas.translate(getPaddingLeft(), getPaddingTop());
    for (byte b = 0; b < this.count; b++) {
      int i = this.mDrection;
      if (i == DIRECTION_RIGHT) {
        i = this.mSelectedIndex;
        if (b != i && b != i + 1)
          paramCanvas.drawCircle(getCenterPointAt(b), this.mRadius, this.mNomarlRadius, this.mCirclePaint2); 
      } else if (i == DIRECTION_LEFT) {
        i = this.mSelectedIndex;
        if (b != i && b != i - 1)
          paramCanvas.drawCircle(getCenterPointAt(b), this.mRadius, this.mNomarlRadius, this.mCirclePaint2); 
      } 
    } 
    paramCanvas.drawCircle(this.mSupport_next_centerX, this.mSupport_next_centerY, this.mSupport_Next_ChangeRadius, this.mCirclePaint2);
    paramCanvas.drawCircle(this.mbgNextPointX, this.mbgNextPointY, this.mChangeBgRadius, this.mCirclePaint2);
    paramCanvas.drawPath(this.mPath2, this.mCirclePaint2);
    paramCanvas.drawCircle(this.mSupportCircleX, this.mSupportCircleY, this.mSupportChangeRadius, this.mCirclePaint);
    paramCanvas.drawCircle(this.mCenterPointX, this.mCenterPointY, this.mChangeRadius, this.mCirclePaint);
    paramCanvas.drawPath(this.mPath, this.mCirclePaint);
    paramCanvas.restore();
  }
  
  protected void onMeasure(int paramInt1, int paramInt2) {
    int m = View.MeasureSpec.getMode(paramInt1);
    int j = View.MeasureSpec.getSize(paramInt1);
    int k = View.MeasureSpec.getMode(paramInt2);
    int i = View.MeasureSpec.getSize(paramInt2);
    float f = this.mNomarlRadius;
    paramInt1 = this.count;
    paramInt2 = (int)(f * 2.0F * paramInt1 + (this.mRadius - f) * 2.0F + (paramInt1 - 1) * this.distance + getPaddingLeft() + getPaddingRight());
    int n = (int)(this.mRadius * 2.0F + getPaddingTop() + getPaddingBottom());
    if (m == 1073741824) {
      paramInt1 = j;
    } else {
      paramInt1 = j;
      if (m == Integer.MIN_VALUE)
        paramInt1 = Math.min(j, paramInt2); 
    } 
    if (k == 1073741824) {
      paramInt2 = i;
    } else {
      paramInt2 = i;
      if (k == Integer.MIN_VALUE)
        paramInt2 = Math.min(i, n); 
    } 
    setMeasuredDimension(paramInt1, paramInt2);
  }
  
  public void onPageScrollStateChanged(int paramInt) {}
  
  public void onPageScrolled(int paramInt1, float paramFloat, int paramInt2) {
    if (paramFloat == 0.0F) {
      this.mSelectedIndex = paramInt1;
      Log.d(TAG, "到达");
      resetProgress();
    } 
    float f = paramInt1 + paramFloat;
    paramInt2 = this.mSelectedIndex;
    if (f - paramInt2 > 0.0F) {
      this.mDrection = DIRECTION_RIGHT;
      if (f > (paramInt2 + 1)) {
        this.mSelectedIndex = paramInt1;
        Log.d(TAG, "向左快速滑动");
      } else {
        setProgress(paramFloat);
      } 
    } else if (f - paramInt2 < 0.0F) {
      this.mDrection = DIRECTION_LEFT;
      if (f < (paramInt2 - 1)) {
        this.mSelectedIndex = paramInt1;
        Log.d(TAG, "向右快速滑动");
      } else {
        setProgress(1.0F - paramFloat);
      } 
    } 
  }
  
  public void onPageSelected(int paramInt) {}
  
  public void resetProgress() {
    this.mProgress = 0.0F;
    this.mProgress2 = 0.0F;
    this.mOriginProgress = 0.0F;
  }
  
  public void setDirection(int paramInt) {
    this.mDrection = paramInt;
  }
  
  public void setProgress(float paramFloat) {
    if (paramFloat == 0.0F)
      return; 
    this.mOriginProgress = paramFloat;
    if (paramFloat <= 0.5D) {
      this.mProgress = paramFloat / 0.5F;
      this.mProgress2 = 0.0F;
    } else {
      this.mProgress2 = (paramFloat - 0.5F) / 0.5F;
      this.mProgress = 1.0F;
    } 
    if (this.mDrection == DIRECTION_RIGHT) {
      moveToNext();
    } else {
      moveToPrivous();
    } 
    invalidate();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\previewlibrary\wight\BezierBannerView.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */