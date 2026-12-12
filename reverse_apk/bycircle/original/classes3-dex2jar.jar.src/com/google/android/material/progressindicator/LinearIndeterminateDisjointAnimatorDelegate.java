package com.google.android.material.progressindicator;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.ObjectAnimator;
import android.content.Context;
import android.util.Property;
import android.view.animation.Interpolator;
import androidx.core.math.MathUtils;
import androidx.vectordrawable.graphics.drawable.Animatable2Compat;
import androidx.vectordrawable.graphics.drawable.AnimationUtilsCompat;
import com.google.android.material.R;
import java.util.Iterator;

final class LinearIndeterminateDisjointAnimatorDelegate extends IndeterminateAnimatorDelegate<ObjectAnimator> {
  private static final Property<LinearIndeterminateDisjointAnimatorDelegate, Float> ANIMATION_FRACTION;
  
  private static final int[] DELAY_TO_MOVE_SEGMENT_ENDS;
  
  private static final int[] DURATION_TO_MOVE_SEGMENT_ENDS = new int[] { 533, 567, 850, 750 };
  
  private static final int TOTAL_DURATION_IN_MS = 1800;
  
  private float animationFraction;
  
  private ObjectAnimator animator;
  
  Animatable2Compat.AnimationCallback animatorCompleteCallback = null;
  
  private final BaseProgressIndicatorSpec baseSpec;
  
  private ObjectAnimator completeEndAnimator;
  
  private boolean dirtyColors;
  
  private int indicatorColorIndex = 0;
  
  private final Interpolator[] interpolatorArray;
  
  static {
    DELAY_TO_MOVE_SEGMENT_ENDS = new int[] { 1267, 1000, 333, 0 };
    ANIMATION_FRACTION = new Property<LinearIndeterminateDisjointAnimatorDelegate, Float>(Float.class, "animationFraction") {
        public Float get(LinearIndeterminateDisjointAnimatorDelegate param1LinearIndeterminateDisjointAnimatorDelegate) {
          return Float.valueOf(param1LinearIndeterminateDisjointAnimatorDelegate.getAnimationFraction());
        }
        
        public void set(LinearIndeterminateDisjointAnimatorDelegate param1LinearIndeterminateDisjointAnimatorDelegate, Float param1Float) {
          param1LinearIndeterminateDisjointAnimatorDelegate.setAnimationFraction(param1Float.floatValue());
        }
      };
  }
  
  public LinearIndeterminateDisjointAnimatorDelegate(Context paramContext, LinearProgressIndicatorSpec paramLinearProgressIndicatorSpec) {
    super(2);
    this.baseSpec = paramLinearProgressIndicatorSpec;
    this.interpolatorArray = new Interpolator[] { AnimationUtilsCompat.loadInterpolator(paramContext, R.anim.linear_indeterminate_line1_head_interpolator), AnimationUtilsCompat.loadInterpolator(paramContext, R.anim.linear_indeterminate_line1_tail_interpolator), AnimationUtilsCompat.loadInterpolator(paramContext, R.anim.linear_indeterminate_line2_head_interpolator), AnimationUtilsCompat.loadInterpolator(paramContext, R.anim.linear_indeterminate_line2_tail_interpolator) };
  }
  
  private float getAnimationFraction() {
    return this.animationFraction;
  }
  
  private void maybeInitializeAnimators() {
    if (this.animator == null) {
      ObjectAnimator objectAnimator = ObjectAnimator.ofFloat(this, ANIMATION_FRACTION, new float[] { 0.0F, 1.0F });
      this.animator = objectAnimator;
      objectAnimator.setDuration((long)(this.baseSpec.indeterminateAnimatorDurationScale * 1800.0F));
      this.animator.setInterpolator(null);
      this.animator.setRepeatCount(-1);
      this.animator.addListener((Animator.AnimatorListener)new AnimatorListenerAdapter() {
            final LinearIndeterminateDisjointAnimatorDelegate this$0;
            
            public void onAnimationRepeat(Animator param1Animator) {
              super.onAnimationRepeat(param1Animator);
              LinearIndeterminateDisjointAnimatorDelegate linearIndeterminateDisjointAnimatorDelegate = LinearIndeterminateDisjointAnimatorDelegate.this;
              LinearIndeterminateDisjointAnimatorDelegate.access$002(linearIndeterminateDisjointAnimatorDelegate, (linearIndeterminateDisjointAnimatorDelegate.indicatorColorIndex + 1) % LinearIndeterminateDisjointAnimatorDelegate.this.baseSpec.indicatorColors.length);
              LinearIndeterminateDisjointAnimatorDelegate.access$202(LinearIndeterminateDisjointAnimatorDelegate.this, true);
            }
          });
    } 
    if (this.completeEndAnimator == null) {
      ObjectAnimator objectAnimator = ObjectAnimator.ofFloat(this, ANIMATION_FRACTION, new float[] { 1.0F });
      this.completeEndAnimator = objectAnimator;
      objectAnimator.setDuration((long)(this.baseSpec.indeterminateAnimatorDurationScale * 1800.0F));
      this.completeEndAnimator.setInterpolator(null);
      this.completeEndAnimator.addListener((Animator.AnimatorListener)new AnimatorListenerAdapter() {
            final LinearIndeterminateDisjointAnimatorDelegate this$0;
            
            public void onAnimationEnd(Animator param1Animator) {
              super.onAnimationEnd(param1Animator);
              LinearIndeterminateDisjointAnimatorDelegate.this.cancelAnimatorImmediately();
              if (LinearIndeterminateDisjointAnimatorDelegate.this.animatorCompleteCallback != null)
                LinearIndeterminateDisjointAnimatorDelegate.this.animatorCompleteCallback.onAnimationEnd(LinearIndeterminateDisjointAnimatorDelegate.this.drawable); 
            }
          });
    } 
  }
  
  private void maybeUpdateSegmentColors() {
    if (this.dirtyColors) {
      Iterator<DrawingDelegate.ActiveIndicator> iterator = this.activeIndicators.iterator();
      while (iterator.hasNext())
        ((DrawingDelegate.ActiveIndicator)iterator.next()).color = this.baseSpec.indicatorColors[this.indicatorColorIndex]; 
      this.dirtyColors = false;
    } 
  }
  
  private void updateAnimatorsDuration() {
    maybeInitializeAnimators();
    this.animator.setDuration((long)(this.baseSpec.indeterminateAnimatorDurationScale * 1800.0F));
    this.completeEndAnimator.setDuration((long)(this.baseSpec.indeterminateAnimatorDurationScale * 1800.0F));
  }
  
  private void updateSegmentPositions(int paramInt) {
    for (byte b = 0; b < this.activeIndicators.size(); b++) {
      DrawingDelegate.ActiveIndicator activeIndicator = this.activeIndicators.get(b);
      int[] arrayOfInt2 = DELAY_TO_MOVE_SEGMENT_ENDS;
      int i = b * 2;
      int j = arrayOfInt2[i];
      int[] arrayOfInt1 = DURATION_TO_MOVE_SEGMENT_ENDS;
      float f = getFractionInRange(paramInt, j, arrayOfInt1[i]);
      activeIndicator.startFraction = MathUtils.clamp(this.interpolatorArray[i].getInterpolation(f), 0.0F, 1.0F);
      f = getFractionInRange(paramInt, arrayOfInt2[++i], arrayOfInt1[i]);
      activeIndicator.endFraction = MathUtils.clamp(this.interpolatorArray[i].getInterpolation(f), 0.0F, 1.0F);
    } 
  }
  
  public void cancelAnimatorImmediately() {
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
  
  public void requestCancelAnimatorAfterCurrentCycle() {
    ObjectAnimator objectAnimator = this.completeEndAnimator;
    if (objectAnimator != null && !objectAnimator.isRunning()) {
      cancelAnimatorImmediately();
      if (this.drawable.isVisible()) {
        this.completeEndAnimator.setFloatValues(new float[] { this.animationFraction, 1.0F });
        this.completeEndAnimator.setDuration((long)((1.0F - this.animationFraction) * 1800.0F));
        this.completeEndAnimator.start();
      } 
    } 
  }
  
  void resetPropertiesForNewStart() {
    this.indicatorColorIndex = 0;
    Iterator<DrawingDelegate.ActiveIndicator> iterator = this.activeIndicators.iterator();
    while (iterator.hasNext())
      ((DrawingDelegate.ActiveIndicator)iterator.next()).color = this.baseSpec.indicatorColors[0]; 
  }
  
  void setAnimationFraction(float paramFloat) {
    this.animationFraction = paramFloat;
    updateSegmentPositions((int)(paramFloat * 1800.0F));
    maybeUpdateSegmentColors();
    this.drawable.invalidateSelf();
  }
  
  public void startAnimator() {
    maybeInitializeAnimators();
    resetPropertiesForNewStart();
    this.animator.start();
  }
  
  public void unregisterAnimatorsCompleteCallback() {
    this.animatorCompleteCallback = null;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\progressindicator\LinearIndeterminateDisjointAnimatorDelegate.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */