package com.google.android.material.motion;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.AnimatorSet;
import android.animation.ObjectAnimator;
import android.animation.TimeInterpolator;
import android.content.res.Resources;
import android.view.View;
import android.view.ViewGroup;
import androidx.activity.BackEventCompat;
import androidx.interpolator.view.animation.FastOutSlowInInterpolator;
import com.google.android.material.R;
import com.google.android.material.animation.AnimationUtils;

public class MaterialBottomContainerBackHelper extends MaterialBackAnimationHelper<View> {
  private final float maxScaleXDistance;
  
  private final float maxScaleYDistance;
  
  public MaterialBottomContainerBackHelper(View paramView) {
    super(paramView);
    Resources resources = paramView.getResources();
    this.maxScaleXDistance = resources.getDimension(R.dimen.m3_back_progress_bottom_container_max_scale_x_distance);
    this.maxScaleYDistance = resources.getDimension(R.dimen.m3_back_progress_bottom_container_max_scale_y_distance);
  }
  
  private Animator createResetScaleAnimator() {
    AnimatorSet animatorSet = new AnimatorSet();
    animatorSet.playTogether(new Animator[] { (Animator)ObjectAnimator.ofFloat(this.view, View.SCALE_X, new float[] { 1.0F }), (Animator)ObjectAnimator.ofFloat(this.view, View.SCALE_Y, new float[] { 1.0F }) });
    if (this.view instanceof ViewGroup) {
      ViewGroup viewGroup = (ViewGroup)this.view;
      for (byte b = 0; b < viewGroup.getChildCount(); b++) {
        animatorSet.playTogether(new Animator[] { (Animator)ObjectAnimator.ofFloat(viewGroup.getChildAt(b), View.SCALE_Y, new float[] { 1.0F }) });
      } 
    } 
    animatorSet.setInterpolator((TimeInterpolator)new FastOutSlowInInterpolator());
    return (Animator)animatorSet;
  }
  
  public void cancelBackProgress() {
    if (onCancelBackProgress() == null)
      return; 
    Animator animator = createResetScaleAnimator();
    animator.setDuration(this.cancelDuration);
    animator.start();
  }
  
  public void finishBackProgressNotPersistent(BackEventCompat paramBackEventCompat, Animator.AnimatorListener paramAnimatorListener) {
    float f1 = this.view.getHeight();
    float f2 = this.view.getScaleY();
    ObjectAnimator objectAnimator = ObjectAnimator.ofFloat(this.view, View.TRANSLATION_Y, new float[] { f1 * f2 });
    objectAnimator.setInterpolator((TimeInterpolator)new FastOutSlowInInterpolator());
    objectAnimator.setDuration(AnimationUtils.lerp(this.hideDurationMax, this.hideDurationMin, paramBackEventCompat.getProgress()));
    objectAnimator.addListener((Animator.AnimatorListener)new AnimatorListenerAdapter() {
          final MaterialBottomContainerBackHelper this$0;
          
          public void onAnimationEnd(Animator param1Animator) {
            MaterialBottomContainerBackHelper.this.view.setTranslationY(0.0F);
            MaterialBottomContainerBackHelper.this.updateBackProgress(0.0F);
          }
        });
    if (paramAnimatorListener != null)
      objectAnimator.addListener(paramAnimatorListener); 
    objectAnimator.start();
  }
  
  public void finishBackProgressPersistent(BackEventCompat paramBackEventCompat, Animator.AnimatorListener paramAnimatorListener) {
    Animator animator = createResetScaleAnimator();
    animator.setDuration(AnimationUtils.lerp(this.hideDurationMax, this.hideDurationMin, paramBackEventCompat.getProgress()));
    if (paramAnimatorListener != null)
      animator.addListener(paramAnimatorListener); 
    animator.start();
  }
  
  public void startBackProgress(BackEventCompat paramBackEventCompat) {
    onStartBackProgress(paramBackEventCompat);
  }
  
  public void updateBackProgress(float paramFloat) {
    float f1 = interpolateProgress(paramFloat);
    float f2 = this.view.getWidth();
    paramFloat = this.view.getHeight();
    if (f2 > 0.0F && paramFloat > 0.0F) {
      float f = this.maxScaleXDistance / f2;
      f2 = this.maxScaleYDistance / paramFloat;
      f = AnimationUtils.lerp(0.0F, f, f1);
      f2 = AnimationUtils.lerp(0.0F, f2, f1);
      f1 = 1.0F - f;
      f2 = 1.0F - f2;
      if (!Float.isNaN(f1) && !Float.isNaN(f2)) {
        this.view.setScaleX(f1);
        this.view.setPivotY(paramFloat);
        this.view.setScaleY(f2);
        if (this.view instanceof ViewGroup) {
          ViewGroup viewGroup = (ViewGroup)this.view;
          for (byte b = 0; b < viewGroup.getChildCount(); b++) {
            View view = viewGroup.getChildAt(b);
            view.setPivotY(-view.getTop());
            if (f2 != 0.0F) {
              paramFloat = f1 / f2;
            } else {
              paramFloat = 1.0F;
            } 
            view.setScaleY(paramFloat);
          } 
        } 
      } 
    } 
  }
  
  public void updateBackProgress(BackEventCompat paramBackEventCompat) {
    if (onUpdateBackProgress(paramBackEventCompat) == null)
      return; 
    updateBackProgress(paramBackEventCompat.getProgress());
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\motion\MaterialBottomContainerBackHelper.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */