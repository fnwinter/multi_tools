package com.google.android.material.progressindicator;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.ObjectAnimator;
import android.animation.TimeInterpolator;
import android.util.Property;
import androidx.interpolator.view.animation.FastOutSlowInInterpolator;
import androidx.vectordrawable.graphics.drawable.Animatable2Compat;
import com.google.android.material.animation.ArgbEvaluatorCompat;
import java.util.List;

final class CircularIndeterminateAdvanceAnimatorDelegate extends IndeterminateAnimatorDelegate<ObjectAnimator> {
  private static final Property<CircularIndeterminateAdvanceAnimatorDelegate, Float> ANIMATION_FRACTION;
  
  private static final Property<CircularIndeterminateAdvanceAnimatorDelegate, Float> COMPLETE_END_FRACTION;
  
  private static final int CONSTANT_ROTATION_DEGREES = 1520;
  
  private static final int[] DELAY_TO_COLLAPSE_IN_MS;
  
  private static final int[] DELAY_TO_EXPAND_IN_MS = new int[] { 0, 1350, 2700, 4050 };
  
  private static final int[] DELAY_TO_FADE_IN_MS;
  
  private static final int DURATION_TO_COLLAPSE_IN_MS = 667;
  
  private static final int DURATION_TO_COMPLETE_END_IN_MS = 333;
  
  private static final int DURATION_TO_EXPAND_IN_MS = 667;
  
  private static final int DURATION_TO_FADE_IN_MS = 333;
  
  private static final int EXTRA_DEGREES_PER_CYCLE = 250;
  
  private static final int TAIL_DEGREES_OFFSET = -20;
  
  private static final int TOTAL_CYCLES = 4;
  
  private static final int TOTAL_DURATION_IN_MS = 5400;
  
  private float animationFraction;
  
  private ObjectAnimator animator;
  
  Animatable2Compat.AnimationCallback animatorCompleteCallback = null;
  
  private final BaseProgressIndicatorSpec baseSpec;
  
  private ObjectAnimator completeEndAnimator;
  
  private float completeEndFraction;
  
  private int indicatorColorIndexOffset = 0;
  
  private final FastOutSlowInInterpolator interpolator;
  
  static {
    DELAY_TO_COLLAPSE_IN_MS = new int[] { 667, 2017, 3367, 4717 };
    DELAY_TO_FADE_IN_MS = new int[] { 1000, 2350, 3700, 5050 };
    ANIMATION_FRACTION = new Property<CircularIndeterminateAdvanceAnimatorDelegate, Float>(Float.class, "animationFraction") {
        public Float get(CircularIndeterminateAdvanceAnimatorDelegate param1CircularIndeterminateAdvanceAnimatorDelegate) {
          return Float.valueOf(param1CircularIndeterminateAdvanceAnimatorDelegate.getAnimationFraction());
        }
        
        public void set(CircularIndeterminateAdvanceAnimatorDelegate param1CircularIndeterminateAdvanceAnimatorDelegate, Float param1Float) {
          param1CircularIndeterminateAdvanceAnimatorDelegate.setAnimationFraction(param1Float.floatValue());
        }
      };
    COMPLETE_END_FRACTION = new Property<CircularIndeterminateAdvanceAnimatorDelegate, Float>(Float.class, "completeEndFraction") {
        public Float get(CircularIndeterminateAdvanceAnimatorDelegate param1CircularIndeterminateAdvanceAnimatorDelegate) {
          return Float.valueOf(param1CircularIndeterminateAdvanceAnimatorDelegate.getCompleteEndFraction());
        }
        
        public void set(CircularIndeterminateAdvanceAnimatorDelegate param1CircularIndeterminateAdvanceAnimatorDelegate, Float param1Float) {
          param1CircularIndeterminateAdvanceAnimatorDelegate.setCompleteEndFraction(param1Float.floatValue());
        }
      };
  }
  
  public CircularIndeterminateAdvanceAnimatorDelegate(CircularProgressIndicatorSpec paramCircularProgressIndicatorSpec) {
    super(1);
    this.baseSpec = paramCircularProgressIndicatorSpec;
    this.interpolator = new FastOutSlowInInterpolator();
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
      objectAnimator.setDuration((long)(this.baseSpec.indeterminateAnimatorDurationScale * 5400.0F));
      this.animator.setInterpolator(null);
      this.animator.setRepeatCount(-1);
      this.animator.addListener((Animator.AnimatorListener)new AnimatorListenerAdapter() {
            final CircularIndeterminateAdvanceAnimatorDelegate this$0;
            
            public void onAnimationRepeat(Animator param1Animator) {
              super.onAnimationRepeat(param1Animator);
              CircularIndeterminateAdvanceAnimatorDelegate circularIndeterminateAdvanceAnimatorDelegate = CircularIndeterminateAdvanceAnimatorDelegate.this;
              CircularIndeterminateAdvanceAnimatorDelegate.access$002(circularIndeterminateAdvanceAnimatorDelegate, (circularIndeterminateAdvanceAnimatorDelegate.indicatorColorIndexOffset + 4) % CircularIndeterminateAdvanceAnimatorDelegate.this.baseSpec.indicatorColors.length);
            }
          });
    } 
    if (this.completeEndAnimator == null) {
      ObjectAnimator objectAnimator = ObjectAnimator.ofFloat(this, COMPLETE_END_FRACTION, new float[] { 0.0F, 1.0F });
      this.completeEndAnimator = objectAnimator;
      objectAnimator.setDuration((long)(this.baseSpec.indeterminateAnimatorDurationScale * 333.0F));
      this.completeEndAnimator.setInterpolator((TimeInterpolator)this.interpolator);
      this.completeEndAnimator.addListener((Animator.AnimatorListener)new AnimatorListenerAdapter() {
            final CircularIndeterminateAdvanceAnimatorDelegate this$0;
            
            public void onAnimationEnd(Animator param1Animator) {
              super.onAnimationEnd(param1Animator);
              CircularIndeterminateAdvanceAnimatorDelegate.this.cancelAnimatorImmediately();
              if (CircularIndeterminateAdvanceAnimatorDelegate.this.animatorCompleteCallback != null)
                CircularIndeterminateAdvanceAnimatorDelegate.this.animatorCompleteCallback.onAnimationEnd(CircularIndeterminateAdvanceAnimatorDelegate.this.drawable); 
            }
          });
    } 
  }
  
  private void maybeUpdateSegmentColors(int paramInt) {
    for (int i = 0; i < 4; i++) {
      float f = getFractionInRange(paramInt, DELAY_TO_FADE_IN_MS[i], 333);
      if (f > 0.0F && f < 1.0F) {
        i = (i + this.indicatorColorIndexOffset) % this.baseSpec.indicatorColors.length;
        int j = this.baseSpec.indicatorColors.length;
        paramInt = this.baseSpec.indicatorColors[i];
        i = this.baseSpec.indicatorColors[(i + 1) % j];
        f = this.interpolator.getInterpolation(f);
        ((DrawingDelegate.ActiveIndicator)this.activeIndicators.get(0)).color = ArgbEvaluatorCompat.getInstance().evaluate(f, Integer.valueOf(paramInt), Integer.valueOf(i)).intValue();
        break;
      } 
    } 
  }
  
  private void setCompleteEndFraction(float paramFloat) {
    this.completeEndFraction = paramFloat;
  }
  
  private void updateAnimatorsDuration() {
    maybeInitializeAnimators();
    this.animator.setDuration((long)(this.baseSpec.indeterminateAnimatorDurationScale * 5400.0F));
    this.completeEndAnimator.setDuration((long)(this.baseSpec.indeterminateAnimatorDurationScale * 333.0F));
  }
  
  private void updateSegmentPositions(int paramInt) {
    List<DrawingDelegate.ActiveIndicator> list = this.activeIndicators;
    byte b = 0;
    DrawingDelegate.ActiveIndicator activeIndicator = list.get(0);
    activeIndicator.startFraction = this.animationFraction * 1520.0F - 20.0F;
    activeIndicator.endFraction = this.animationFraction * 1520.0F;
    while (b < 4) {
      float f = getFractionInRange(paramInt, DELAY_TO_EXPAND_IN_MS[b], 667);
      activeIndicator.endFraction += this.interpolator.getInterpolation(f) * 250.0F;
      f = getFractionInRange(paramInt, DELAY_TO_COLLAPSE_IN_MS[b], 667);
      activeIndicator.startFraction += this.interpolator.getInterpolation(f) * 250.0F;
      b++;
    } 
    activeIndicator.startFraction += (activeIndicator.endFraction - activeIndicator.startFraction) * this.completeEndFraction;
    activeIndicator.startFraction /= 360.0F;
    activeIndicator.endFraction /= 360.0F;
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
    int i = (int)(paramFloat * 5400.0F);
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


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\progressindicator\CircularIndeterminateAdvanceAnimatorDelegate.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */