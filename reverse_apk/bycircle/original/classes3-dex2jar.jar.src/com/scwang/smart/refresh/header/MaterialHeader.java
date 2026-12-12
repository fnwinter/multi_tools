package com.scwang.smart.refresh.header;

import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.drawable.Drawable;
import android.util.AttributeSet;
import android.util.DisplayMetrics;
import android.view.View;
import android.widget.ImageView;
import androidx.core.content.ContextCompat;
import com.scwang.smart.refresh.header.material.CircleImageView;
import com.scwang.smart.refresh.header.material.MaterialProgressDrawable;
import com.scwang.smart.refresh.header.material.R;
import com.scwang.smart.refresh.layout.api.RefreshComponent;
import com.scwang.smart.refresh.layout.api.RefreshHeader;
import com.scwang.smart.refresh.layout.api.RefreshKernel;
import com.scwang.smart.refresh.layout.api.RefreshLayout;
import com.scwang.smart.refresh.layout.constant.RefreshState;
import com.scwang.smart.refresh.layout.simple.SimpleComponent;
import com.scwang.smart.refresh.layout.util.SmartUtil;

public class MaterialHeader extends SimpleComponent implements RefreshHeader {
  protected static final int CIRCLE_BG_LIGHT = -328966;
  
  protected static final int CIRCLE_DIAMETER = 40;
  
  protected static final int CIRCLE_DIAMETER_LARGE = 56;
  
  protected static final float MAX_PROGRESS_ANGLE = 0.8F;
  
  public static final int SIZE_DEFAULT = 1;
  
  public static final int SIZE_LARGE = 0;
  
  protected Paint mBezierPaint;
  
  protected Path mBezierPath;
  
  protected int mCircleDiameter;
  
  protected ImageView mCircleView;
  
  protected boolean mFinished;
  
  protected int mHeadHeight;
  
  protected MaterialProgressDrawable mProgress;
  
  protected boolean mScrollableWhenRefreshing = true;
  
  protected boolean mShowBezierWave = false;
  
  protected RefreshState mState;
  
  protected int mWaveHeight;
  
  public MaterialHeader(Context paramContext) {
    this(paramContext, null);
  }
  
  public MaterialHeader(Context paramContext, AttributeSet paramAttributeSet) {
    super(paramContext, paramAttributeSet, 0);
    setMinimumHeight(SmartUtil.dp2px(100.0F));
    MaterialProgressDrawable materialProgressDrawable = new MaterialProgressDrawable((View)this);
    this.mProgress = materialProgressDrawable;
    materialProgressDrawable.setColorSchemeColors(new int[] { -16737844, -48060, -10053376, -5609780, -30720 });
    CircleImageView circleImageView = new CircleImageView(paramContext, -328966);
    this.mCircleView = (ImageView)circleImageView;
    circleImageView.setImageDrawable((Drawable)this.mProgress);
    this.mCircleView.setAlpha(0.0F);
    addView((View)this.mCircleView);
    this.mCircleDiameter = (int)((getResources().getDisplayMetrics()).density * 40.0F);
    this.mBezierPath = new Path();
    Paint paint = new Paint();
    this.mBezierPaint = paint;
    paint.setAntiAlias(true);
    this.mBezierPaint.setStyle(Paint.Style.FILL);
    TypedArray typedArray = paramContext.obtainStyledAttributes(paramAttributeSet, R.styleable.MaterialHeader);
    this.mShowBezierWave = typedArray.getBoolean(R.styleable.MaterialHeader_srlShowBezierWave, this.mShowBezierWave);
    this.mScrollableWhenRefreshing = typedArray.getBoolean(R.styleable.MaterialHeader_srlScrollableWhenRefreshing, this.mScrollableWhenRefreshing);
    this.mBezierPaint.setColor(typedArray.getColor(R.styleable.MaterialHeader_srlPrimaryColor, -15614977));
    if (typedArray.hasValue(R.styleable.MaterialHeader_srlShadowRadius)) {
      int j = typedArray.getDimensionPixelOffset(R.styleable.MaterialHeader_srlShadowRadius, 0);
      int i = typedArray.getColor(R.styleable.MaterialHeader_mhShadowColor, -16777216);
      this.mBezierPaint.setShadowLayer(j, 0.0F, 0.0F, i);
      setLayerType(1, null);
    } 
    this.mShowBezierWave = typedArray.getBoolean(R.styleable.MaterialHeader_mhShowBezierWave, this.mShowBezierWave);
    this.mScrollableWhenRefreshing = typedArray.getBoolean(R.styleable.MaterialHeader_mhScrollableWhenRefreshing, this.mScrollableWhenRefreshing);
    if (typedArray.hasValue(R.styleable.MaterialHeader_mhPrimaryColor))
      this.mBezierPaint.setColor(typedArray.getColor(R.styleable.MaterialHeader_mhPrimaryColor, -15614977)); 
    if (typedArray.hasValue(R.styleable.MaterialHeader_mhShadowRadius)) {
      int i = typedArray.getDimensionPixelOffset(R.styleable.MaterialHeader_mhShadowRadius, 0);
      int j = typedArray.getColor(R.styleable.MaterialHeader_mhShadowColor, -16777216);
      this.mBezierPaint.setShadowLayer(i, 0.0F, 0.0F, j);
      setLayerType(1, null);
    } 
    typedArray.recycle();
  }
  
  protected void dispatchDraw(Canvas paramCanvas) {
    if (this.mShowBezierWave) {
      this.mBezierPath.reset();
      this.mBezierPath.lineTo(0.0F, this.mHeadHeight);
      this.mBezierPath.quadTo(getMeasuredWidth() / 2.0F, this.mHeadHeight + this.mWaveHeight * 1.9F, getMeasuredWidth(), this.mHeadHeight);
      this.mBezierPath.lineTo(getMeasuredWidth(), 0.0F);
      paramCanvas.drawPath(this.mBezierPath, this.mBezierPaint);
    } 
    super.dispatchDraw(paramCanvas);
  }
  
  public int onFinish(RefreshLayout paramRefreshLayout, boolean paramBoolean) {
    ImageView imageView = this.mCircleView;
    this.mProgress.stop();
    imageView.animate().scaleX(0.0F).scaleY(0.0F);
    this.mFinished = true;
    return 0;
  }
  
  public void onInitialized(RefreshKernel paramRefreshKernel, int paramInt1, int paramInt2) {
    if (!this.mShowBezierWave)
      paramRefreshKernel.requestDefaultTranslationContentFor((RefreshComponent)this, false); 
    if (isInEditMode()) {
      paramInt1 /= 2;
      this.mHeadHeight = paramInt1;
      this.mWaveHeight = paramInt1;
    } 
  }
  
  protected void onLayout(boolean paramBoolean, int paramInt1, int paramInt2, int paramInt3, int paramInt4) {
    if (getChildCount() == 0)
      return; 
    ImageView imageView = this.mCircleView;
    paramInt4 = getMeasuredWidth();
    paramInt2 = imageView.getMeasuredWidth();
    paramInt1 = imageView.getMeasuredHeight();
    if (isInEditMode()) {
      paramInt3 = this.mHeadHeight;
      if (paramInt3 > 0) {
        paramInt3 -= paramInt1 / 2;
        paramInt4 /= 2;
        paramInt2 /= 2;
        imageView.layout(paramInt4 - paramInt2, paramInt3, paramInt4 + paramInt2, paramInt1 + paramInt3);
        this.mProgress.showArrow(true);
        this.mProgress.setStartEndTrim(0.0F, 0.8F);
        this.mProgress.setArrowScale(1.0F);
        imageView.setAlpha(1.0F);
        imageView.setVisibility(0);
        return;
      } 
    } 
    paramInt3 = paramInt4 / 2;
    paramInt2 /= 2;
    imageView.layout(paramInt3 - paramInt2, -paramInt1, paramInt3 + paramInt2, 0);
  }
  
  public void onMeasure(int paramInt1, int paramInt2) {
    setMeasuredDimension(View.MeasureSpec.getSize(paramInt1), View.MeasureSpec.getSize(paramInt2));
    this.mCircleView.measure(View.MeasureSpec.makeMeasureSpec(this.mCircleDiameter, 1073741824), View.MeasureSpec.makeMeasureSpec(this.mCircleDiameter, 1073741824));
  }
  
  public void onMoving(boolean paramBoolean, float paramFloat, int paramInt1, int paramInt2, int paramInt3) {
    if (this.mState == RefreshState.Refreshing)
      return; 
    if (this.mShowBezierWave) {
      this.mHeadHeight = Math.min(paramInt1, paramInt2);
      this.mWaveHeight = Math.max(0, paramInt1 - paramInt2);
      postInvalidate();
    } 
    if (paramBoolean || (!this.mProgress.isRunning() && !this.mFinished)) {
      if (this.mState != RefreshState.Refreshing) {
        paramFloat = paramInt1;
        float f = paramInt2;
        paramFloat = (float)Math.max(Math.min(1.0F, Math.abs(paramFloat * 1.0F / f)) - 0.4D, 0.0D) * 5.0F / 3.0F;
        double d = (Math.max(0.0F, Math.min((Math.abs(paramInt1) - paramInt2), f * 2.0F) / f) / 4.0F);
        f = (float)(d - Math.pow(d, 2.0D));
        this.mProgress.showArrow(true);
        this.mProgress.setStartEndTrim(0.0F, Math.min(0.8F, paramFloat * 0.8F));
        this.mProgress.setArrowScale(Math.min(1.0F, paramFloat));
        this.mProgress.setProgressRotation((paramFloat * 0.4F - 0.25F + f * 2.0F * 2.0F) * 0.5F);
      } 
      ImageView imageView = this.mCircleView;
      paramFloat = paramInt1;
      imageView.setTranslationY(Math.min(paramFloat, paramFloat / 2.0F + this.mCircleDiameter / 2.0F));
      imageView.setAlpha(Math.min(1.0F, paramFloat * 4.0F / this.mCircleDiameter));
    } 
  }
  
  public void onReleased(RefreshLayout paramRefreshLayout, int paramInt1, int paramInt2) {
    this.mProgress.start();
  }
  
  public void onStateChanged(RefreshLayout paramRefreshLayout, RefreshState paramRefreshState1, RefreshState paramRefreshState2) {
    ImageView imageView = this.mCircleView;
    this.mState = paramRefreshState2;
    if (null.$SwitchMap$com$scwang$smart$refresh$layout$constant$RefreshState[paramRefreshState2.ordinal()] == 4) {
      this.mFinished = false;
      imageView.setVisibility(0);
      imageView.setTranslationY(0.0F);
      imageView.setScaleX(1.0F);
      imageView.setScaleY(1.0F);
    } 
  }
  
  public MaterialHeader setColorSchemeColors(int... paramVarArgs) {
    this.mProgress.setColorSchemeColors(paramVarArgs);
    return this;
  }
  
  public MaterialHeader setColorSchemeResources(int... paramVarArgs) {
    Context context = getContext();
    int[] arrayOfInt = new int[paramVarArgs.length];
    for (byte b = 0; b < paramVarArgs.length; b++)
      arrayOfInt[b] = ContextCompat.getColor(context, paramVarArgs[b]); 
    return setColorSchemeColors(arrayOfInt);
  }
  
  @Deprecated
  public void setPrimaryColors(int... paramVarArgs) {
    if (paramVarArgs.length > 0)
      this.mBezierPaint.setColor(paramVarArgs[0]); 
  }
  
  public MaterialHeader setProgressBackgroundColorSchemeColor(int paramInt) {
    this.mCircleView.setBackgroundColor(paramInt);
    return this;
  }
  
  public MaterialHeader setProgressBackgroundColorSchemeResource(int paramInt) {
    setProgressBackgroundColorSchemeColor(ContextCompat.getColor(getContext(), paramInt));
    return this;
  }
  
  public MaterialHeader setScrollableWhenRefreshing(boolean paramBoolean) {
    this.mScrollableWhenRefreshing = paramBoolean;
    return this;
  }
  
  public MaterialHeader setShowBezierWave(boolean paramBoolean) {
    this.mShowBezierWave = paramBoolean;
    return this;
  }
  
  public MaterialHeader setSize(int paramInt) {
    if (paramInt != 0 && paramInt != 1)
      return this; 
    DisplayMetrics displayMetrics = getResources().getDisplayMetrics();
    if (paramInt == 0) {
      this.mCircleDiameter = (int)(displayMetrics.density * 56.0F);
    } else {
      this.mCircleDiameter = (int)(displayMetrics.density * 40.0F);
    } 
    this.mCircleView.setImageDrawable(null);
    this.mProgress.updateSizes(paramInt);
    this.mCircleView.setImageDrawable((Drawable)this.mProgress);
    return this;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\scwang\smart\refresh\header\MaterialHeader.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */