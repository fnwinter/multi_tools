package com.google.android.material.motion;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.AnimatorSet;
import android.animation.ObjectAnimator;
import android.animation.TimeInterpolator;
import android.animation.ValueAnimator;
import android.content.res.Resources;
import android.util.Property;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import androidx.activity.BackEventCompat;
import androidx.interpolator.view.animation.FastOutSlowInInterpolator;
import com.google.android.material.R;
import com.google.android.material.animation.AnimationUtils;

public class MaterialSideContainerBackHelper extends MaterialBackAnimationHelper<View> {
  private final float maxScaleXDistanceGrow;
  
  private final float maxScaleXDistanceShrink;
  
  private final float maxScaleYDistance;
  
  public MaterialSideContainerBackHelper(View paramView) {
    super(paramView);
    Resources resources = paramView.getResources();
    this.maxScaleXDistanceShrink = resources.getDimension(R.dimen.m3_back_progress_side_container_max_scale_x_distance_shrink);
    this.maxScaleXDistanceGrow = resources.getDimension(R.dimen.m3_back_progress_side_container_max_scale_x_distance_grow);
    this.maxScaleYDistance = resources.getDimension(R.dimen.m3_back_progress_side_container_max_scale_y_distance);
  }
  
  private boolean checkAbsoluteGravity(int paramInt1, int paramInt2) {
    boolean bool;
    if ((Gravity.getAbsoluteGravity(paramInt1, this.view.getLayoutDirection()) & paramInt2) == paramInt2) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  private int getEdgeMargin(boolean paramBoolean) {
    ViewGroup.LayoutParams layoutParams = this.view.getLayoutParams();
    if (layoutParams instanceof ViewGroup.MarginLayoutParams) {
      int i;
      ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams)layoutParams;
      if (paramBoolean) {
        i = marginLayoutParams.leftMargin;
      } else {
        i = marginLayoutParams.rightMargin;
      } 
      return i;
    } 
    return 0;
  }
  
  public void cancelBackProgress() {
    if (onCancelBackProgress() == null)
      return; 
    AnimatorSet animatorSet = new AnimatorSet();
    animatorSet.playTogether(new Animator[] { (Animator)ObjectAnimator.ofFloat(this.view, View.SCALE_X, new float[] { 1.0F }), (Animator)ObjectAnimator.ofFloat(this.view, View.SCALE_Y, new float[] { 1.0F }) });
    if (this.view instanceof ViewGroup) {
      ViewGroup viewGroup = (ViewGroup)this.view;
      for (byte b = 0; b < viewGroup.getChildCount(); b++) {
        animatorSet.playTogether(new Animator[] { (Animator)ObjectAnimator.ofFloat(viewGroup.getChildAt(b), View.SCALE_Y, new float[] { 1.0F }) });
      } 
    } 
    animatorSet.setDuration(this.cancelDuration);
    animatorSet.start();
  }
  
  public void finishBackProgress(BackEventCompat paramBackEventCompat, final int gravity, Animator.AnimatorListener paramAnimatorListener, ValueAnimator.AnimatorUpdateListener paramAnimatorUpdateListener) {
    final boolean leftSwipeEdge;
    if (paramBackEventCompat.getSwipeEdge() == 0) {
      bool = true;
    } else {
      bool = false;
    } 
    boolean bool1 = checkAbsoluteGravity(gravity, 3);
    float f2 = this.view.getWidth() * this.view.getScaleX() + getEdgeMargin(bool1);
    View view = this.view;
    Property property = View.TRANSLATION_X;
    float f1 = f2;
    if (bool1)
      f1 = -f2; 
    ObjectAnimator objectAnimator = ObjectAnimator.ofFloat(view, property, new float[] { f1 });
    if (paramAnimatorUpdateListener != null)
      objectAnimator.addUpdateListener(paramAnimatorUpdateListener); 
    objectAnimator.setInterpolator((TimeInterpolator)new FastOutSlowInInterpolator());
    objectAnimator.setDuration(AnimationUtils.lerp(this.hideDurationMax, this.hideDurationMin, paramBackEventCompat.getProgress()));
    objectAnimator.addListener((Animator.AnimatorListener)new AnimatorListenerAdapter() {
          final MaterialSideContainerBackHelper this$0;
          
          final int val$gravity;
          
          final boolean val$leftSwipeEdge;
          
          public void onAnimationEnd(Animator param1Animator) {
            MaterialSideContainerBackHelper.this.view.setTranslationX(0.0F);
            MaterialSideContainerBackHelper.this.updateBackProgress(0.0F, leftSwipeEdge, gravity);
          }
        });
    if (paramAnimatorListener != null)
      objectAnimator.addListener(paramAnimatorListener); 
    objectAnimator.start();
  }
  
  public void startBackProgress(BackEventCompat paramBackEventCompat) {
    onStartBackProgress(paramBackEventCompat);
  }
  
  public void updateBackProgress(float paramFloat, boolean paramBoolean, int paramInt) {
    float f = interpolateProgress(paramFloat);
    boolean bool = checkAbsoluteGravity(paramInt, 3);
    byte b = 0;
    if (paramBoolean == bool) {
      paramInt = 1;
    } else {
      paramInt = 0;
    } 
    int j = this.view.getWidth();
    int i = this.view.getHeight();
    paramFloat = j;
    if (paramFloat > 0.0F) {
      float f1 = i;
      if (f1 > 0.0F) {
        float f3 = this.maxScaleXDistanceShrink / paramFloat;
        float f2 = this.maxScaleXDistanceGrow / paramFloat;
        float f4 = this.maxScaleYDistance / f1;
        View view = this.view;
        if (bool)
          paramFloat = 0.0F; 
        view.setPivotX(paramFloat);
        if (paramInt != 0) {
          paramFloat = f2;
        } else {
          paramFloat = -f3;
        } 
        f3 = AnimationUtils.lerp(0.0F, paramFloat, f);
        f1 = f3 + 1.0F;
        f = 1.0F - AnimationUtils.lerp(0.0F, f4, f);
        if (!Float.isNaN(f1) && !Float.isNaN(f)) {
          this.view.setScaleX(f1);
          this.view.setScaleY(f);
          if (this.view instanceof ViewGroup) {
            ViewGroup viewGroup = (ViewGroup)this.view;
            while (b < viewGroup.getChildCount()) {
              View view1 = viewGroup.getChildAt(b);
              if (bool) {
                i = j - view1.getRight() + view1.getWidth();
              } else {
                i = -view1.getLeft();
              } 
              view1.setPivotX(i);
              view1.setPivotY(-view1.getTop());
              if (paramInt != 0) {
                paramFloat = 1.0F - f3;
              } else {
                paramFloat = 1.0F;
              } 
              if (f != 0.0F) {
                f2 = f1 / f * paramFloat;
              } else {
                f2 = 1.0F;
              } 
              if (!Float.isNaN(paramFloat) && !Float.isNaN(f2)) {
                view1.setScaleX(paramFloat);
                view1.setScaleY(f2);
              } 
              b++;
            } 
          } 
        } 
      } 
    } 
  }
  
  public void updateBackProgress(BackEventCompat paramBackEventCompat, int paramInt) {
    boolean bool;
    if (onUpdateBackProgress(paramBackEventCompat) == null)
      return; 
    if (paramBackEventCompat.getSwipeEdge() == 0) {
      bool = true;
    } else {
      bool = false;
    } 
    updateBackProgress(paramBackEventCompat.getProgress(), bool, paramInt);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\motion\MaterialSideContainerBackHelper.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */