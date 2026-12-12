package com.google.android.material.progressindicator;

import android.animation.TimeInterpolator;
import android.animation.ValueAnimator;
import android.content.Context;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.Paint;
import androidx.core.math.MathUtils;
import androidx.dynamicanimation.animation.DynamicAnimation;
import androidx.dynamicanimation.animation.FloatPropertyCompat;
import androidx.dynamicanimation.animation.SpringAnimation;
import androidx.dynamicanimation.animation.SpringForce;
import androidx.vectordrawable.graphics.drawable.Animatable2Compat;
import com.google.android.material.R;
import com.google.android.material.animation.AnimationUtils;
import com.google.android.material.motion.MotionUtils;

public final class DeterminateDrawable<S extends BaseProgressIndicatorSpec> extends DrawableWithAnimatedVisibilityChange {
  private static final int AMPLITUDE_ANIMATION_DURATION_MS = 500;
  
  private static final float FULL_AMPLITUDE_FRACTION_MAX = 0.9F;
  
  private static final float FULL_AMPLITUDE_FRACTION_MIN = 0.1F;
  
  static final float GAP_RAMP_DOWN_THRESHOLD = 0.01F;
  
  private static final FloatPropertyCompat<DeterminateDrawable<?>> INDICATOR_LENGTH_IN_LEVEL = new FloatPropertyCompat<DeterminateDrawable<?>>("indicatorLevel") {
      public float getValue(DeterminateDrawable<?> param1DeterminateDrawable) {
        return param1DeterminateDrawable.getIndicatorFraction() * 10000.0F;
      }
      
      public void setValue(DeterminateDrawable<?> param1DeterminateDrawable, float param1Float) {
        param1DeterminateDrawable.setIndicatorFraction(param1Float / 10000.0F);
        param1DeterminateDrawable.maybeStartAmplitudeAnimator((int)param1Float);
      }
    };
  
  private static final int MAX_DRAWABLE_LEVEL = 10000;
  
  private static final int PHASE_ANIMATION_DURATION_MS = 1000;
  
  private static final float SPRING_FORCE_STIFFNESS = 50.0F;
  
  private final DrawingDelegate.ActiveIndicator activeIndicator;
  
  private ValueAnimator amplitudeAnimator;
  
  private TimeInterpolator amplitudeInterpolator;
  
  private TimeInterpolator amplitudeOffInterpolator;
  
  private TimeInterpolator amplitudeOnInterpolator;
  
  private DrawingDelegate<S> drawingDelegate;
  
  private final ValueAnimator phaseAnimator;
  
  private boolean skipAnimationOnLevelChange = false;
  
  private final SpringAnimation springAnimation;
  
  private final SpringForce springForce;
  
  private float targetAmplitudeFraction;
  
  DeterminateDrawable(Context paramContext, BaseProgressIndicatorSpec paramBaseProgressIndicatorSpec, DrawingDelegate<S> paramDrawingDelegate) {
    super(paramContext, paramBaseProgressIndicatorSpec);
    setDrawingDelegate(paramDrawingDelegate);
    DrawingDelegate.ActiveIndicator activeIndicator = new DrawingDelegate.ActiveIndicator();
    this.activeIndicator = activeIndicator;
    activeIndicator.isDeterminate = true;
    SpringForce springForce = new SpringForce();
    this.springForce = springForce;
    springForce.setDampingRatio(1.0F);
    springForce.setStiffness(50.0F);
    SpringAnimation springAnimation = new SpringAnimation(this, INDICATOR_LENGTH_IN_LEVEL);
    this.springAnimation = springAnimation;
    springAnimation.setSpring(springForce);
    ValueAnimator valueAnimator = new ValueAnimator();
    this.phaseAnimator = valueAnimator;
    valueAnimator.setDuration(1000L);
    valueAnimator.setFloatValues(new float[] { 0.0F, 1.0F });
    valueAnimator.setRepeatCount(-1);
    valueAnimator.addUpdateListener(new DeterminateDrawable$$ExternalSyntheticLambda1(this, paramBaseProgressIndicatorSpec));
    if (paramBaseProgressIndicatorSpec.hasWavyEffect(true) && paramBaseProgressIndicatorSpec.waveSpeed != 0)
      valueAnimator.start(); 
    setGrowFraction(1.0F);
  }
  
  public static DeterminateDrawable<CircularProgressIndicatorSpec> createCircularDrawable(Context paramContext, CircularProgressIndicatorSpec paramCircularProgressIndicatorSpec) {
    return createCircularDrawable(paramContext, paramCircularProgressIndicatorSpec, new CircularDrawingDelegate(paramCircularProgressIndicatorSpec));
  }
  
  static DeterminateDrawable<CircularProgressIndicatorSpec> createCircularDrawable(Context paramContext, CircularProgressIndicatorSpec paramCircularProgressIndicatorSpec, CircularDrawingDelegate paramCircularDrawingDelegate) {
    return new DeterminateDrawable<>(paramContext, paramCircularProgressIndicatorSpec, paramCircularDrawingDelegate);
  }
  
  public static DeterminateDrawable<LinearProgressIndicatorSpec> createLinearDrawable(Context paramContext, LinearProgressIndicatorSpec paramLinearProgressIndicatorSpec) {
    return createLinearDrawable(paramContext, paramLinearProgressIndicatorSpec, new LinearDrawingDelegate(paramLinearProgressIndicatorSpec));
  }
  
  static DeterminateDrawable<LinearProgressIndicatorSpec> createLinearDrawable(Context paramContext, LinearProgressIndicatorSpec paramLinearProgressIndicatorSpec, LinearDrawingDelegate paramLinearDrawingDelegate) {
    return new DeterminateDrawable<>(paramContext, paramLinearProgressIndicatorSpec, paramLinearDrawingDelegate);
  }
  
  private float getAmplitudeFractionFromLevel(int paramInt) {
    float f = paramInt;
    if (f >= 1000.0F && f <= 9000.0F) {
      f = 1.0F;
    } else {
      f = 0.0F;
    } 
    return f;
  }
  
  private float getIndicatorFraction() {
    return this.activeIndicator.endFraction;
  }
  
  private void maybeInitializeAmplitudeAnimator() {
    if (this.amplitudeAnimator != null)
      return; 
    this.amplitudeOnInterpolator = MotionUtils.resolveThemeInterpolator(this.context, R.attr.motionEasingStandardInterpolator, AnimationUtils.LINEAR_INTERPOLATOR);
    this.amplitudeOffInterpolator = MotionUtils.resolveThemeInterpolator(this.context, R.attr.motionEasingEmphasizedAccelerateInterpolator, AnimationUtils.LINEAR_INTERPOLATOR);
    ValueAnimator valueAnimator = new ValueAnimator();
    this.amplitudeAnimator = valueAnimator;
    valueAnimator.setDuration(500L);
    this.amplitudeAnimator.setFloatValues(new float[] { 0.0F, 1.0F });
    this.amplitudeAnimator.setInterpolator(null);
    this.amplitudeAnimator.addUpdateListener(new DeterminateDrawable$$ExternalSyntheticLambda0(this));
  }
  
  private void maybeStartAmplitudeAnimator(int paramInt) {
    if (!this.baseSpec.hasWavyEffect(true))
      return; 
    maybeInitializeAmplitudeAnimator();
    float f = getAmplitudeFractionFromLevel(paramInt);
    if (f != this.targetAmplitudeFraction) {
      if (this.amplitudeAnimator.isRunning())
        this.amplitudeAnimator.cancel(); 
      this.targetAmplitudeFraction = f;
      if (f == 1.0F) {
        this.amplitudeInterpolator = this.amplitudeOnInterpolator;
        this.amplitudeAnimator.start();
      } else {
        this.amplitudeInterpolator = this.amplitudeOffInterpolator;
        this.amplitudeAnimator.reverse();
      } 
    } else if (!this.amplitudeAnimator.isRunning()) {
      setAmplitudeFraction(f);
    } 
  }
  
  private void setAmplitudeFraction(float paramFloat) {
    this.activeIndicator.amplitudeFraction = paramFloat;
    invalidateSelf();
  }
  
  private void setIndicatorFraction(float paramFloat) {
    this.activeIndicator.endFraction = paramFloat;
    invalidateSelf();
  }
  
  public void addSpringAnimationEndListener(DynamicAnimation.OnAnimationEndListener paramOnAnimationEndListener) {
    this.springAnimation.addEndListener(paramOnAnimationEndListener);
  }
  
  public void draw(Canvas paramCanvas) {
    if (!getBounds().isEmpty() && isVisible() && paramCanvas.getClipBounds(this.clipBounds)) {
      paramCanvas.save();
      this.drawingDelegate.validateSpecAndAdjustCanvas(paramCanvas, getBounds(), getGrowFraction(), isShowing(), isHiding());
      this.activeIndicator.phaseFraction = getPhaseFraction();
      this.paint.setStyle(Paint.Style.FILL);
      this.paint.setAntiAlias(true);
      this.activeIndicator.color = this.baseSpec.indicatorColors[0];
      if (this.baseSpec.indicatorTrackGapSize > 0) {
        int i;
        if (this.drawingDelegate instanceof LinearDrawingDelegate) {
          i = this.baseSpec.indicatorTrackGapSize;
        } else {
          i = (int)(this.baseSpec.indicatorTrackGapSize * MathUtils.clamp(getIndicatorFraction(), 0.0F, 0.01F) / 0.01F);
        } 
        this.drawingDelegate.fillTrack(paramCanvas, this.paint, getIndicatorFraction(), 1.0F, this.baseSpec.trackColor, getAlpha(), i);
      } else {
        this.drawingDelegate.fillTrack(paramCanvas, this.paint, 0.0F, 1.0F, this.baseSpec.trackColor, getAlpha(), 0);
      } 
      this.drawingDelegate.fillIndicator(paramCanvas, this.paint, this.activeIndicator, getAlpha());
      this.drawingDelegate.drawStopIndicator(paramCanvas, this.paint, this.baseSpec.indicatorColors[0], getAlpha());
      paramCanvas.restore();
    } 
  }
  
  DrawingDelegate<S> getDrawingDelegate() {
    return this.drawingDelegate;
  }
  
  public int getIntrinsicHeight() {
    return this.drawingDelegate.getPreferredHeight();
  }
  
  public int getIntrinsicWidth() {
    return this.drawingDelegate.getPreferredWidth();
  }
  
  public void jumpToCurrentState() {
    this.springAnimation.skipToEnd();
    setIndicatorFraction(getLevel() / 10000.0F);
  }
  
  protected boolean onLevelChange(int paramInt) {
    float f = getAmplitudeFractionFromLevel(paramInt);
    if (this.skipAnimationOnLevelChange) {
      this.springAnimation.skipToEnd();
      setIndicatorFraction(paramInt / 10000.0F);
      setAmplitudeFraction(f);
    } else {
      this.springAnimation.setStartValue(getIndicatorFraction() * 10000.0F);
      this.springAnimation.animateToFinalPosition(paramInt);
    } 
    return true;
  }
  
  public void removeSpringAnimationEndListener(DynamicAnimation.OnAnimationEndListener paramOnAnimationEndListener) {
    this.springAnimation.removeEndListener(paramOnAnimationEndListener);
  }
  
  void setDrawingDelegate(DrawingDelegate<S> paramDrawingDelegate) {
    this.drawingDelegate = paramDrawingDelegate;
  }
  
  void setEnforcedDrawing(boolean paramBoolean) {
    if (paramBoolean && !this.phaseAnimator.isRunning()) {
      this.phaseAnimator.start();
    } else if (!paramBoolean && this.phaseAnimator.isRunning()) {
      this.phaseAnimator.cancel();
    } 
  }
  
  void setLevelByFraction(float paramFloat) {
    setLevel((int)(paramFloat * 10000.0F));
  }
  
  boolean setVisibleInternal(boolean paramBoolean1, boolean paramBoolean2, boolean paramBoolean3) {
    paramBoolean1 = super.setVisibleInternal(paramBoolean1, paramBoolean2, paramBoolean3);
    float f = this.animatorDurationScaleProvider.getSystemAnimatorDurationScale(this.context.getContentResolver());
    if (f == 0.0F) {
      this.skipAnimationOnLevelChange = true;
    } else {
      this.skipAnimationOnLevelChange = false;
      this.springForce.setStiffness(50.0F / f);
    } 
    return paramBoolean1;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\progressindicator\DeterminateDrawable.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */