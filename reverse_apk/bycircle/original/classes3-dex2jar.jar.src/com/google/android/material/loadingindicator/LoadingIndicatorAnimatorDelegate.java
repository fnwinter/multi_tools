package com.google.android.material.loadingindicator;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.ObjectAnimator;
import android.util.Property;
import androidx.core.math.MathUtils;
import androidx.dynamicanimation.animation.FloatPropertyCompat;
import androidx.dynamicanimation.animation.SpringAnimation;
import androidx.dynamicanimation.animation.SpringForce;
import com.google.android.material.animation.ArgbEvaluatorCompat;

class LoadingIndicatorAnimatorDelegate {
  private static final Property<LoadingIndicatorAnimatorDelegate, Float> ANIMATION_FRACTION = new Property<LoadingIndicatorAnimatorDelegate, Float>(Float.class, "animationFraction") {
      public Float get(LoadingIndicatorAnimatorDelegate param1LoadingIndicatorAnimatorDelegate) {
        return Float.valueOf(param1LoadingIndicatorAnimatorDelegate.getAnimationFraction());
      }
      
      public void set(LoadingIndicatorAnimatorDelegate param1LoadingIndicatorAnimatorDelegate, Float param1Float) {
        param1LoadingIndicatorAnimatorDelegate.setAnimationFraction(param1Float.floatValue());
      }
    };
  
  private static final int CONSTANT_ROTATION_PER_SHAPE_DEGREES = 50;
  
  private static final int DURATION_PER_SHAPE_IN_MS = 650;
  
  private static final int EXTRA_ROTATION_PER_SHAPE_DEGREES = 90;
  
  private static final FloatPropertyCompat<LoadingIndicatorAnimatorDelegate> MORPH_FACTOR = new FloatPropertyCompat<LoadingIndicatorAnimatorDelegate>("morphFactor") {
      public float getValue(LoadingIndicatorAnimatorDelegate param1LoadingIndicatorAnimatorDelegate) {
        return param1LoadingIndicatorAnimatorDelegate.getMorphFactor();
      }
      
      public void setValue(LoadingIndicatorAnimatorDelegate param1LoadingIndicatorAnimatorDelegate, float param1Float) {
        param1LoadingIndicatorAnimatorDelegate.setMorphFactor(param1Float);
      }
    };
  
  private static final float SPRING_DAMPING_RATIO = 0.6F;
  
  private static final float SPRING_STIFFNESS = 200.0F;
  
  private float animationFraction;
  
  private ObjectAnimator animator;
  
  LoadingIndicatorDrawable drawable;
  
  LoadingIndicatorDrawingDelegate.IndicatorState indicatorState;
  
  private float morphFactor;
  
  private int morphFactorTarget;
  
  LoadingIndicatorSpec specs;
  
  private SpringAnimation springAnimation;
  
  public LoadingIndicatorAnimatorDelegate(LoadingIndicatorSpec paramLoadingIndicatorSpec) {
    this.specs = paramLoadingIndicatorSpec;
    this.indicatorState = new LoadingIndicatorDrawingDelegate.IndicatorState();
  }
  
  private float getAnimationFraction() {
    return this.animationFraction;
  }
  
  private float getMorphFactor() {
    return this.morphFactor;
  }
  
  private void maybeInitializeAnimators() {
    if (this.springAnimation == null)
      this.springAnimation = (SpringAnimation)(new SpringAnimation(this, MORPH_FACTOR)).setSpring((new SpringForce()).setStiffness(200.0F).setDampingRatio(0.6F)).setMinimumVisibleChange(0.01F); 
    if (this.animator == null) {
      ObjectAnimator objectAnimator = ObjectAnimator.ofFloat(this, ANIMATION_FRACTION, new float[] { 0.0F, 1.0F });
      this.animator = objectAnimator;
      objectAnimator.setDuration(650L);
      this.animator.setInterpolator(null);
      this.animator.setRepeatCount(-1);
      this.animator.addListener((Animator.AnimatorListener)new AnimatorListenerAdapter() {
            final LoadingIndicatorAnimatorDelegate this$0;
            
            public void onAnimationRepeat(Animator param1Animator) {
              super.onAnimationRepeat(param1Animator);
              LoadingIndicatorAnimatorDelegate.this.springAnimation.animateToFinalPosition(LoadingIndicatorAnimatorDelegate.access$004(LoadingIndicatorAnimatorDelegate.this));
            }
          });
    } 
  }
  
  private void updateIndicatorRotation(int paramInt) {
    float f3 = (this.morphFactorTarget - 1);
    float f4 = this.morphFactor;
    float f2 = paramInt / 650.0F;
    float f1 = f2;
    if (f2 == 1.0F)
      f1 = 0.0F; 
    this.indicatorState.rotationDegree = f3 * 140.0F;
    LoadingIndicatorDrawingDelegate.IndicatorState indicatorState = this.indicatorState;
    indicatorState.rotationDegree += f1 * 50.0F;
    indicatorState = this.indicatorState;
    indicatorState.rotationDegree += (f4 - f3) * 90.0F;
    indicatorState = this.indicatorState;
    indicatorState.rotationDegree %= 360.0F;
  }
  
  private void updateIndicatorShapeAndColor() {
    this.indicatorState.morphFraction = this.morphFactor;
    int j = (this.morphFactorTarget - 1) % this.specs.indicatorColors.length;
    int k = this.specs.indicatorColors.length;
    int i = this.specs.indicatorColors[j];
    j = this.specs.indicatorColors[(j + 1) % k];
    this.indicatorState.color = ArgbEvaluatorCompat.getInstance().evaluate(MathUtils.clamp(this.morphFactor - (this.morphFactorTarget - 1), 0.0F, 1.0F), Integer.valueOf(i), Integer.valueOf(j)).intValue();
  }
  
  void cancelAnimatorImmediately() {
    ObjectAnimator objectAnimator = this.animator;
    if (objectAnimator != null)
      objectAnimator.cancel(); 
    SpringAnimation springAnimation = this.springAnimation;
    if (springAnimation != null)
      springAnimation.skipToEnd(); 
  }
  
  void invalidateSpecValues() {
    resetPropertiesForNewStart();
  }
  
  protected void registerDrawable(LoadingIndicatorDrawable paramLoadingIndicatorDrawable) {
    this.drawable = paramLoadingIndicatorDrawable;
  }
  
  void resetPropertiesForNewStart() {
    this.morphFactorTarget = 1;
    setMorphFactor(0.0F);
    this.indicatorState.color = this.specs.indicatorColors[0];
  }
  
  void setAnimationFraction(float paramFloat) {
    this.animationFraction = paramFloat;
    updateIndicatorRotation((int)(paramFloat * 650.0F));
    LoadingIndicatorDrawable loadingIndicatorDrawable = this.drawable;
    if (loadingIndicatorDrawable != null)
      loadingIndicatorDrawable.invalidateSelf(); 
  }
  
  void setMorphFactor(float paramFloat) {
    this.morphFactor = paramFloat;
    updateIndicatorShapeAndColor();
    LoadingIndicatorDrawable loadingIndicatorDrawable = this.drawable;
    if (loadingIndicatorDrawable != null)
      loadingIndicatorDrawable.invalidateSelf(); 
  }
  
  void setMorphFactorTarget(int paramInt) {
    this.morphFactorTarget = paramInt;
  }
  
  void startAnimator() {
    maybeInitializeAnimators();
    resetPropertiesForNewStart();
    this.springAnimation.animateToFinalPosition(this.morphFactorTarget);
    this.animator.start();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\loadingindicator\LoadingIndicatorAnimatorDelegate.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */