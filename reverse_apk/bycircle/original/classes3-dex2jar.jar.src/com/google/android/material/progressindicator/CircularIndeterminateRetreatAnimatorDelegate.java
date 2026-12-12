package com.google.android.material.progressindicator;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.ObjectAnimator;
import android.animation.TimeInterpolator;
import android.content.Context;
import android.util.Property;
import androidx.vectordrawable.graphics.drawable.Animatable2Compat;
import com.google.android.material.R;
import com.google.android.material.animation.AnimationUtils;
import com.google.android.material.animation.ArgbEvaluatorCompat;
import com.google.android.material.math.MathUtils;
import com.google.android.material.motion.MotionUtils;

final class CircularIndeterminateRetreatAnimatorDelegate extends IndeterminateAnimatorDelegate<ObjectAnimator> {
  private static final Property<CircularIndeterminateRetreatAnimatorDelegate, Float> ANIMATION_FRACTION;
  
  private static final Property<CircularIndeterminateRetreatAnimatorDelegate, Float> COMPLETE_END_FRACTION;
  
  private static final int CONSTANT_ROTATION_DEGREES = 1080;
  
  private static final TimeInterpolator DEFAULT_INTERPOLATOR = AnimationUtils.FAST_OUT_SLOW_IN_INTERPOLATOR;
  
  private static final int DELAY_GROW_ACTIVE_IN_MS = 0;
  
  private static final int DELAY_SHRINK_ACTIVE_IN_MS = 3000;
  
  private static final int[] DELAY_SPINS_IN_MS = new int[] { 0, 1500, 3000, 4500 };
  
  private static final int DURATION_GROW_ACTIVE_IN_MS = 3000;
  
  private static final int DURATION_SHRINK_ACTIVE_IN_MS = 3000;
  
  private static final int DURATION_SPIN_IN_MS = 500;
  
  private static final int DURATION_TO_COMPLETE_END_IN_MS = 500;
  
  private static final int DURATION_TO_FADE_IN_MS = 100;
  
  private static final float[] END_FRACTION_RANGE = new float[] { 0.1F, 0.87F };
  
  private static final int SPIN_ROTATION_DEGREES = 90;
  
  private static final float START_FRACTION = 0.0F;
  
  private static final int TOTAL_DURATION_IN_MS = 6000;
  
  private float animationFraction;
  
  private ObjectAnimator animator;
  
  Animatable2Compat.AnimationCallback animatorCompleteCallback = null;
  
  private final BaseProgressIndicatorSpec baseSpec;
  
  private ObjectAnimator completeEndAnimator;
  
  private float completeEndFraction;
  
  private int indicatorColorIndexOffset = 0;
  
  private final TimeInterpolator standardInterpolator;
  
  static {
    ANIMATION_FRACTION = new Property<CircularIndeterminateRetreatAnimatorDelegate, Float>(Float.class, "animationFraction") {
        public Float get(CircularIndeterminateRetreatAnimatorDelegate param1CircularIndeterminateRetreatAnimatorDelegate) {
          return Float.valueOf(param1CircularIndeterminateRetreatAnimatorDelegate.getAnimationFraction());
        }
        
        public void set(CircularIndeterminateRetreatAnimatorDelegate param1CircularIndeterminateRetreatAnimatorDelegate, Float param1Float) {
          param1CircularIndeterminateRetreatAnimatorDelegate.setAnimationFraction(param1Float.floatValue());
        }
      };
    COMPLETE_END_FRACTION = new Property<CircularIndeterminateRetreatAnimatorDelegate, Float>(Float.class, "completeEndFraction") {
        public Float get(CircularIndeterminateRetreatAnimatorDelegate param1CircularIndeterminateRetreatAnimatorDelegate) {
          return Float.valueOf(param1CircularIndeterminateRetreatAnimatorDelegate.getCompleteEndFraction());
        }
        
        public void set(CircularIndeterminateRetreatAnimatorDelegate param1CircularIndeterminateRetreatAnimatorDelegate, Float param1Float) {
          param1CircularIndeterminateRetreatAnimatorDelegate.setCompleteEndFraction(param1Float.floatValue());
        }
      };
  }
  
  public CircularIndeterminateRetreatAnimatorDelegate(Context paramContext, CircularProgressIndicatorSpec paramCircularProgressIndicatorSpec) {
    super(1);
    this.baseSpec = paramCircularProgressIndicatorSpec;
    this.standardInterpolator = MotionUtils.resolveThemeInterpolator(paramContext, R.attr.motionEasingStandardInterpolator, DEFAULT_INTERPOLATOR);
  }
  
  private float getAnimationFraction() {
    return this.animationFraction;
  }
  
  private float getCompleteEndFraction() {
    return this.completeEndFraction;
  }
  
  private void maybeInitializeAnimators() {
    if (this.animator == null) {
      ObjectAnimator objectAnimator = ObjectAnimator.ofFloat(this, ANIMATION_FRACTION, new float[] { 0.0F, 1.0F });
      this.animator = objectAnimator;
      objectAnimator.setDuration((long)(this.baseSpec.indeterminateAnimatorDurationScale * 6000.0F));
      this.animator.setInterpolator(null);
      this.animator.setRepeatCount(-1);
      this.animator.addListener((Animator.AnimatorListener)new AnimatorListenerAdapter() {
            final CircularIndeterminateRetreatAnimatorDelegate this$0;
            
            public void onAnimationRepeat(Animator param1Animator) {
              super.onAnimationRepeat(param1Animator);
              CircularIndeterminateRetreatAnimatorDelegate circularIndeterminateRetreatAnimatorDelegate = CircularIndeterminateRetreatAnimatorDelegate.this;
              CircularIndeterminateRetreatAnimatorDelegate.access$002(circularIndeterminateRetreatAnimatorDelegate, (circularIndeterminateRetreatAnimatorDelegate.indicatorColorIndexOffset + CircularIndeterminateRetreatAnimatorDelegate.DELAY_SPINS_IN_MS.length) % CircularIndeterminateRetreatAnimatorDelegate.this.baseSpec.indicatorColors.length);
            }
          });
    } 
    if (this.completeEndAnimator == null) {
      ObjectAnimator objectAnimator = ObjectAnimator.ofFloat(this, COMPLETE_END_FRACTION, new float[] { 0.0F, 1.0F });
      this.completeEndAnimator = objectAnimator;
      objectAnimator.setDuration((long)(this.baseSpec.indeterminateAnimatorDurationScale * 500.0F));
      this.completeEndAnimator.addListener((Animator.AnimatorListener)new AnimatorListenerAdapter() {
            final CircularIndeterminateRetreatAnimatorDelegate this$0;
            
            public void onAnimationEnd(Animator param1Animator) {
              super.onAnimationEnd(param1Animator);
              CircularIndeterminateRetreatAnimatorDelegate.this.cancelAnimatorImmediately();
              if (CircularIndeterminateRetreatAnimatorDelegate.this.animatorCompleteCallback != null)
                CircularIndeterminateRetreatAnimatorDelegate.this.animatorCompleteCallback.onAnimationEnd(CircularIndeterminateRetreatAnimatorDelegate.this.drawable); 
            }
          });
    } 
  }
  
  private void maybeUpdateSegmentColors(int paramInt) {
    int i = 0;
    while (true) {
      int[] arrayOfInt = DELAY_SPINS_IN_MS;
      if (i < arrayOfInt.length) {
        float f = getFractionInRange(paramInt, arrayOfInt[i], 100);
        if (f >= 0.0F && f <= 1.0F) {
          int j = (i + this.indicatorColorIndexOffset) % this.baseSpec.indicatorColors.length;
          i = this.baseSpec.indicatorColors.length;
          paramInt = this.baseSpec.indicatorColors[j];
          i = this.baseSpec.indicatorColors[(j + 1) % i];
          f = this.standardInterpolator.getInterpolation(f);
          ((DrawingDelegate.ActiveIndicator)this.activeIndicators.get(0)).color = ArgbEvaluatorCompat.getInstance().evaluate(f, Integer.valueOf(paramInt), Integer.valueOf(i)).intValue();
          break;
        } 
        i++;
        continue;
      } 
      break;
    } 
  }
  
  private void setCompleteEndFraction(float paramFloat) {
    this.completeEndFraction = paramFloat;
  }
  
  private void updateAnimatorsDuration() {
    maybeInitializeAnimators();
    this.animator.setDuration((long)(this.baseSpec.indeterminateAnimatorDurationScale * 6000.0F));
    this.completeEndAnimator.setDuration((long)(this.baseSpec.indeterminateAnimatorDurationScale * 500.0F));
  }
  
  private void updateSegmentPositions(int paramInt) {
    DrawingDelegate.ActiveIndicator activeIndicator = this.activeIndicators.get(0);
    float f2 = this.animationFraction;
    int[] arrayOfInt = DELAY_SPINS_IN_MS;
    int i = arrayOfInt.length;
    byte b = 0;
    float f1 = 0.0F;
    while (b < i) {
      int j = arrayOfInt[b];
      f1 += this.standardInterpolator.getInterpolation(getFractionInRange(paramInt, j, 500)) * 90.0F;
      b++;
    } 
    activeIndicator.rotationDegree = f2 * 1080.0F + f1;
    f2 = this.standardInterpolator.getInterpolation(getFractionInRange(paramInt, 0, 3000));
    f1 = this.standardInterpolator.getInterpolation(getFractionInRange(paramInt, 3000, 3000));
    activeIndicator.startFraction = 0.0F;
    float[] arrayOfFloat = END_FRACTION_RANGE;
    activeIndicator.endFraction = MathUtils.lerp(arrayOfFloat[0], arrayOfFloat[1], f2 - f1);
    if (this.completeEndFraction > 0.0F)
      activeIndicator.endFraction *= 1.0F - this.completeEndFraction; 
  }
  
  void cancelAnimatorImmediately() {
    ObjectAnimator objectAnimator = this.animator;
    if (objectAnimator != null)
      objectAnimator.cancel(); 
  }
  
  public void invalidateSpecValues() {
    updateAnimatorsDuration();
    resetPropertiesForNewStart();
  }
  
  public void registerAnimatorsCompleteCallback(Animatable2Compat.AnimationCallback paramAnimationCallback) {
    this.animatorCompleteCallback = paramAnimationCallback;
  }
  
  void requestCancelAnimatorAfterCurrentCycle() {
    ObjectAnimator objectAnimator = this.completeEndAnimator;
    if (objectAnimator != null && !objectAnimator.isRunning())
      if (this.drawable.isVisible()) {
        this.completeEndAnimator.start();
      } else {
        cancelAnimatorImmediately();
      }  
  }
  
  void resetPropertiesForNewStart() {
    this.indicatorColorIndexOffset = 0;
    ((DrawingDelegate.ActiveIndicator)this.activeIndicators.get(0)).color = this.baseSpec.indicatorColors[0];
    this.completeEndFraction = 0.0F;
  }
  
  void setAnimationFraction(float paramFloat) {
    this.animationFraction = paramFloat;
    int i = (int)(paramFloat * 6000.0F);
    updateSegmentPositions(i);
    maybeUpdateSegmentColors(i);
    this.drawable.invalidateSelf();
  }
  
  void startAnimator() {
    maybeInitializeAnimators();
    resetPropertiesForNewStart();
    this.animator.start();
  }
  
  public void unregisterAnimatorsCompleteCallback() {
    this.animatorCompleteCallback = null;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\progressindicator\CircularIndeterminateRetreatAnimatorDelegate.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */