package com.google.android.material.timepicker;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.TimeInterpolator;
import android.animation.ValueAnimator;
import android.content.Context;
import android.content.res.Resources;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.RectF;
import android.util.AttributeSet;
import android.util.Pair;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewConfiguration;
import com.google.android.material.R;
import com.google.android.material.animation.AnimationUtils;
import com.google.android.material.internal.ViewUtils;
import com.google.android.material.math.MathUtils;
import com.google.android.material.motion.MotionUtils;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

class ClockHandView extends View {
  private static final int DEFAULT_ANIMATION_DURATION = 200;
  
  private boolean animatingOnTouchUp;
  
  private final int animationDuration;
  
  private final TimeInterpolator animationInterpolator;
  
  private final float centerDotRadius;
  
  private boolean changedDuringTouch;
  
  private int circleRadius;
  
  private int currentLevel;
  
  private double degRad;
  
  private float downX;
  
  private float downY;
  
  private boolean isInTapRegion;
  
  private boolean isMultiLevel;
  
  private final List<OnRotateListener> listeners = new ArrayList<>();
  
  private OnActionUpListener onActionUpListener;
  
  private float originalDeg;
  
  private final Paint paint;
  
  private final ValueAnimator rotationAnimator = new ValueAnimator();
  
  private final int scaledTouchSlop;
  
  private final RectF selectorBox;
  
  private final int selectorRadius;
  
  private final int selectorStrokeWidth;
  
  public ClockHandView(Context paramContext) {
    this(paramContext, (AttributeSet)null);
  }
  
  public ClockHandView(Context paramContext, AttributeSet paramAttributeSet) {
    this(paramContext, paramAttributeSet, R.attr.materialClockStyle);
  }
  
  public ClockHandView(Context paramContext, AttributeSet paramAttributeSet, int paramInt) {
    super(paramContext, paramAttributeSet, paramInt);
    Paint paint = new Paint();
    this.paint = paint;
    this.selectorBox = new RectF();
    this.currentLevel = 1;
    TypedArray typedArray = paramContext.obtainStyledAttributes(paramAttributeSet, R.styleable.ClockHandView, paramInt, R.style.Widget_MaterialComponents_TimePicker_Clock);
    this.animationDuration = MotionUtils.resolveThemeDuration(paramContext, R.attr.motionDurationLong2, 200);
    this.animationInterpolator = MotionUtils.resolveThemeInterpolator(paramContext, R.attr.motionEasingEmphasizedInterpolator, AnimationUtils.FAST_OUT_SLOW_IN_INTERPOLATOR);
    this.circleRadius = typedArray.getDimensionPixelSize(R.styleable.ClockHandView_materialCircleRadius, 0);
    this.selectorRadius = typedArray.getDimensionPixelSize(R.styleable.ClockHandView_selectorSize, 0);
    Resources resources = getResources();
    this.selectorStrokeWidth = resources.getDimensionPixelSize(R.dimen.material_clock_hand_stroke_width);
    this.centerDotRadius = resources.getDimensionPixelSize(R.dimen.material_clock_hand_center_dot_radius);
    paramInt = typedArray.getColor(R.styleable.ClockHandView_clockHandColor, 0);
    paint.setAntiAlias(true);
    paint.setColor(paramInt);
    setHandRotation(0.0F);
    this.scaledTouchSlop = ViewConfiguration.get(paramContext).getScaledTouchSlop();
    setImportantForAccessibility(2);
    typedArray.recycle();
    initRotationAnimator();
  }
  
  private void adjustLevel(float paramFloat1, float paramFloat2) {
    int i = getWidth();
    byte b = 2;
    i /= 2;
    int j = getHeight() / 2;
    paramFloat1 = MathUtils.dist(i, j, paramFloat1, paramFloat2);
    i = getLeveledCircleRadius(2);
    paramFloat2 = ViewUtils.dpToPx(getContext(), 12);
    if (paramFloat1 > i + paramFloat2)
      b = 1; 
    this.currentLevel = b;
  }
  
  private void drawSelector(Canvas paramCanvas) {
    int i = getHeight() / 2;
    int j = getWidth() / 2;
    int k = getLeveledCircleRadius(this.currentLevel);
    float f2 = j;
    float f5 = k;
    float f4 = (float)Math.cos(this.degRad);
    float f1 = i;
    float f3 = (float)Math.sin(this.degRad);
    this.paint.setStrokeWidth(0.0F);
    paramCanvas.drawCircle(f4 * f5 + f2, f5 * f3 + f1, this.selectorRadius, this.paint);
    double d1 = Math.sin(this.degRad);
    double d2 = Math.cos(this.degRad);
    double d3 = (k - this.selectorRadius);
    f4 = (j + (int)(d2 * d3));
    f3 = (i + (int)(d3 * d1));
    this.paint.setStrokeWidth(this.selectorStrokeWidth);
    paramCanvas.drawLine(f2, f1, f4, f3, this.paint);
    paramCanvas.drawCircle(f2, f1, this.centerDotRadius, this.paint);
  }
  
  private int getDegreesFromXY(float paramFloat1, float paramFloat2) {
    int i = getWidth() / 2;
    int j = getHeight() / 2;
    double d = (paramFloat1 - i);
    int k = (int)Math.toDegrees(Math.atan2((paramFloat2 - j), d));
    j = k + 90;
    i = j;
    if (j < 0)
      i = k + 450; 
    return i;
  }
  
  private int getLeveledCircleRadius(int paramInt) {
    if (paramInt == 2) {
      paramInt = Math.round(this.circleRadius * 0.66F);
    } else {
      paramInt = this.circleRadius;
    } 
    return paramInt;
  }
  
  private Pair<Float, Float> getValuesForAnimation(float paramFloat) {
    float f3 = getHandRotation();
    float f2 = f3;
    float f1 = paramFloat;
    if (Math.abs(f3 - paramFloat) > 180.0F) {
      float f = paramFloat;
      if (f3 > 180.0F) {
        f = paramFloat;
        if (paramFloat < 180.0F)
          f = paramFloat + 360.0F; 
      } 
      f2 = f3;
      f1 = f;
      if (f3 < 180.0F) {
        f2 = f3;
        f1 = f;
        if (f > 180.0F) {
          f2 = f3 + 360.0F;
          f1 = f;
        } 
      } 
    } 
    return new Pair(Float.valueOf(f2), Float.valueOf(f1));
  }
  
  private boolean handleTouchInput(float paramFloat1, float paramFloat2, boolean paramBoolean1, boolean paramBoolean2, boolean paramBoolean3) {
    int i = getDegreesFromXY(paramFloat1, paramFloat2);
    paramFloat2 = getHandRotation();
    paramFloat1 = i;
    boolean bool = false;
    if (paramFloat2 != paramFloat1) {
      i = 1;
    } else {
      i = 0;
    } 
    if (paramBoolean2 && i != 0)
      return true; 
    if (i != 0 || paramBoolean1) {
      paramBoolean1 = bool;
      if (paramBoolean3) {
        paramBoolean1 = bool;
        if (this.animatingOnTouchUp)
          paramBoolean1 = true; 
      } 
      setHandRotation(paramFloat1, paramBoolean1);
      return true;
    } 
    return false;
  }
  
  private void initRotationAnimator() {
    this.rotationAnimator.addUpdateListener(new ClockHandView$$ExternalSyntheticLambda0(this));
    this.rotationAnimator.addListener((Animator.AnimatorListener)new AnimatorListenerAdapter() {
          final ClockHandView this$0;
          
          public void onAnimationCancel(Animator param1Animator) {
            param1Animator.end();
          }
        });
  }
  
  private void setHandRotationInternal(float paramFloat, boolean paramBoolean) {
    paramFloat %= 360.0F;
    this.originalDeg = paramFloat;
    this.degRad = Math.toRadians((paramFloat - 90.0F));
    int k = getHeight() / 2;
    int i = getWidth() / 2;
    int j = getLeveledCircleRadius(this.currentLevel);
    float f2 = i;
    float f1 = j;
    f2 += (float)Math.cos(this.degRad) * f1;
    f1 = k + f1 * (float)Math.sin(this.degRad);
    RectF rectF = this.selectorBox;
    i = this.selectorRadius;
    rectF.set(f2 - i, f1 - i, f2 + i, f1 + i);
    Iterator<OnRotateListener> iterator = this.listeners.iterator();
    while (iterator.hasNext())
      ((OnRotateListener)iterator.next()).onRotate(paramFloat, paramBoolean); 
    invalidate();
  }
  
  public void addOnRotateListener(OnRotateListener paramOnRotateListener) {
    this.listeners.add(paramOnRotateListener);
  }
  
  int getCurrentLevel() {
    return this.currentLevel;
  }
  
  public RectF getCurrentSelectorBox() {
    return this.selectorBox;
  }
  
  public float getHandRotation() {
    return this.originalDeg;
  }
  
  public int getSelectorRadius() {
    return this.selectorRadius;
  }
  
  protected void onDraw(Canvas paramCanvas) {
    super.onDraw(paramCanvas);
    drawSelector(paramCanvas);
  }
  
  protected void onLayout(boolean paramBoolean, int paramInt1, int paramInt2, int paramInt3, int paramInt4) {
    super.onLayout(paramBoolean, paramInt1, paramInt2, paramInt3, paramInt4);
    if (!this.rotationAnimator.isRunning())
      setHandRotation(getHandRotation()); 
  }
  
  public boolean onTouchEvent(MotionEvent paramMotionEvent) {
    boolean bool1;
    boolean bool3;
    int i = paramMotionEvent.getActionMasked();
    float f2 = paramMotionEvent.getX();
    float f1 = paramMotionEvent.getY();
    if (i != 0) {
      if (i != 1 && i != 2) {
        bool1 = false;
        bool2 = false;
        bool3 = bool2;
      } else {
        int j = (int)(f2 - this.downX);
        int k = (int)(f1 - this.downY);
        if (j * j + k * k > this.scaledTouchSlop) {
          bool1 = true;
        } else {
          bool1 = false;
        } 
        this.isInTapRegion = bool1;
        bool2 = this.changedDuringTouch;
        if (i == 1) {
          bool1 = true;
        } else {
          bool1 = false;
        } 
        if (this.isMultiLevel)
          adjustLevel(f2, f1); 
        bool3 = false;
      } 
    } else {
      this.downX = f2;
      this.downY = f1;
      this.isInTapRegion = true;
      this.changedDuringTouch = false;
      bool1 = false;
      bool2 = false;
      bool3 = true;
    } 
    boolean bool4 = this.changedDuringTouch;
    boolean bool2 = handleTouchInput(f2, f1, bool2, bool3, bool1) | bool4;
    this.changedDuringTouch = bool2;
    if (bool2 && bool1) {
      OnActionUpListener onActionUpListener = this.onActionUpListener;
      if (onActionUpListener != null)
        onActionUpListener.onActionUp(getDegreesFromXY(f2, f1), this.isInTapRegion); 
    } 
    return true;
  }
  
  public void setAnimateOnTouchUp(boolean paramBoolean) {
    this.animatingOnTouchUp = paramBoolean;
  }
  
  public void setCircleRadius(int paramInt) {
    this.circleRadius = paramInt;
    invalidate();
  }
  
  void setCurrentLevel(int paramInt) {
    this.currentLevel = paramInt;
    invalidate();
  }
  
  public void setHandRotation(float paramFloat) {
    setHandRotation(paramFloat, false);
  }
  
  public void setHandRotation(float paramFloat, boolean paramBoolean) {
    this.rotationAnimator.cancel();
    if (!paramBoolean) {
      setHandRotationInternal(paramFloat, false);
      return;
    } 
    Pair<Float, Float> pair = getValuesForAnimation(paramFloat);
    this.rotationAnimator.setFloatValues(new float[] { ((Float)pair.first).floatValue(), ((Float)pair.second).floatValue() });
    this.rotationAnimator.setDuration(this.animationDuration);
    this.rotationAnimator.setInterpolator(this.animationInterpolator);
    this.rotationAnimator.start();
  }
  
  void setMultiLevel(boolean paramBoolean) {
    if (this.isMultiLevel && !paramBoolean)
      this.currentLevel = 1; 
    this.isMultiLevel = paramBoolean;
    invalidate();
  }
  
  public void setOnActionUpListener(OnActionUpListener paramOnActionUpListener) {
    this.onActionUpListener = paramOnActionUpListener;
  }
  
  public static interface OnActionUpListener {
    void onActionUp(float param1Float, boolean param1Boolean);
  }
  
  public static interface OnRotateListener {
    void onRotate(float param1Float, boolean param1Boolean);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\timepicker\ClockHandView.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */