package com.google.android.material.motion;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.AnimatorSet;
import android.animation.ObjectAnimator;
import android.animation.ValueAnimator;
import android.content.res.Resources;
import android.graphics.Rect;
import android.os.Build;
import android.util.DisplayMetrics;
import android.view.RoundedCorner;
import android.view.View;
import android.view.WindowInsets;
import androidx.activity.BackEventCompat;
import com.google.android.material.R;
import com.google.android.material.animation.AnimationUtils;
import com.google.android.material.internal.ClippableRoundedCornerLayout;
import com.google.android.material.internal.ViewUtils;

public class MaterialMainContainerBackHelper extends MaterialBackAnimationHelper<View> {
  private static final float MIN_SCALE = 0.9F;
  
  private float[] expandedCornerRadii;
  
  private Rect initialHideFromClipBounds;
  
  private Rect initialHideToClipBounds;
  
  private float initialTouchY;
  
  private final float maxTranslationY;
  
  private final float minEdgeGap;
  
  public MaterialMainContainerBackHelper(View paramView) {
    super(paramView);
    Resources resources = paramView.getResources();
    this.minEdgeGap = resources.getDimension(R.dimen.m3_back_progress_main_container_min_edge_gap);
    this.maxTranslationY = resources.getDimension(R.dimen.m3_back_progress_main_container_max_translation_y);
  }
  
  private float[] calculateExpandedCornerRadii() {
    if (Build.VERSION.SDK_INT >= 31) {
      WindowInsets windowInsets = this.view.getRootWindowInsets();
      if (windowInsets != null) {
        boolean bool;
        DisplayMetrics displayMetrics = this.view.getResources().getDisplayMetrics();
        int j = displayMetrics.widthPixels;
        int m = displayMetrics.heightPixels;
        int[] arrayOfInt = new int[2];
        this.view.getLocationOnScreen(arrayOfInt);
        int k = arrayOfInt[0];
        int n = arrayOfInt[1];
        int i = this.view.getWidth();
        int i1 = this.view.getHeight();
        if (k == 0 && n == 0) {
          bool = getRoundedCornerRadius(windowInsets, 0);
        } else {
          bool = false;
        } 
        int i2 = i + k;
        if (i2 >= j && n == 0) {
          i = getRoundedCornerRadius(windowInsets, 1);
        } else {
          i = 0;
        } 
        if (i2 >= j && n + i1 >= m) {
          j = getRoundedCornerRadius(windowInsets, 2);
        } else {
          j = 0;
        } 
        if (k == 0 && n + i1 >= m) {
          k = getRoundedCornerRadius(windowInsets, 3);
        } else {
          k = 0;
        } 
        float f1 = bool;
        float f4 = i;
        float f2 = j;
        float f3 = k;
        return new float[] { f1, f1, f4, f4, f2, f2, f3, f3 };
      } 
    } 
    return new float[] { 0.0F, 0.0F, 0.0F, 0.0F, 0.0F, 0.0F, 0.0F, 0.0F };
  }
  
  private ValueAnimator createCornerAnimator(ClippableRoundedCornerLayout paramClippableRoundedCornerLayout) {
    ValueAnimator valueAnimator = ValueAnimator.ofObject(new MaterialMainContainerBackHelper$$ExternalSyntheticLambda0(), new Object[] { paramClippableRoundedCornerLayout.getCornerRadii(), getExpandedCornerRadii() });
    valueAnimator.addUpdateListener(new MaterialMainContainerBackHelper$$ExternalSyntheticLambda1(paramClippableRoundedCornerLayout));
    return valueAnimator;
  }
  
  private AnimatorSet createResetScaleAndTranslationAnimator(final View collapsedView) {
    AnimatorSet animatorSet = new AnimatorSet();
    animatorSet.playTogether(new Animator[] { (Animator)ObjectAnimator.ofFloat(this.view, View.SCALE_X, new float[] { 1.0F }), (Animator)ObjectAnimator.ofFloat(this.view, View.SCALE_Y, new float[] { 1.0F }), (Animator)ObjectAnimator.ofFloat(this.view, View.TRANSLATION_X, new float[] { 0.0F }), (Animator)ObjectAnimator.ofFloat(this.view, View.TRANSLATION_Y, new float[] { 0.0F }) });
    animatorSet.addListener((Animator.AnimatorListener)new AnimatorListenerAdapter() {
          final MaterialMainContainerBackHelper this$0;
          
          final View val$collapsedView;
          
          public void onAnimationEnd(Animator param1Animator) {
            View view = collapsedView;
            if (view != null)
              view.setVisibility(0); 
          }
        });
    return animatorSet;
  }
  
  private int getRoundedCornerRadius(WindowInsets paramWindowInsets, int paramInt) {
    RoundedCorner roundedCorner = paramWindowInsets.getRoundedCorner(paramInt);
    if (roundedCorner != null) {
      paramInt = roundedCorner.getRadius();
    } else {
      paramInt = 0;
    } 
    return paramInt;
  }
  
  private static float[] lerpCornerRadii(float[] paramArrayOffloat, float paramFloat1, float paramFloat2) {
    return new float[] { AnimationUtils.lerp(paramArrayOffloat[0], paramFloat1, paramFloat2), AnimationUtils.lerp(paramArrayOffloat[1], paramFloat1, paramFloat2), AnimationUtils.lerp(paramArrayOffloat[2], paramFloat1, paramFloat2), AnimationUtils.lerp(paramArrayOffloat[3], paramFloat1, paramFloat2), AnimationUtils.lerp(paramArrayOffloat[4], paramFloat1, paramFloat2), AnimationUtils.lerp(paramArrayOffloat[5], paramFloat1, paramFloat2), AnimationUtils.lerp(paramArrayOffloat[6], paramFloat1, paramFloat2), AnimationUtils.lerp(paramArrayOffloat[7], paramFloat1, paramFloat2) };
  }
  
  private static float[] lerpCornerRadii(float[] paramArrayOffloat1, float[] paramArrayOffloat2, float paramFloat) {
    return new float[] { AnimationUtils.lerp(paramArrayOffloat1[0], paramArrayOffloat2[0], paramFloat), AnimationUtils.lerp(paramArrayOffloat1[1], paramArrayOffloat2[1], paramFloat), AnimationUtils.lerp(paramArrayOffloat1[2], paramArrayOffloat2[2], paramFloat), AnimationUtils.lerp(paramArrayOffloat1[3], paramArrayOffloat2[3], paramFloat), AnimationUtils.lerp(paramArrayOffloat1[4], paramArrayOffloat2[4], paramFloat), AnimationUtils.lerp(paramArrayOffloat1[5], paramArrayOffloat2[5], paramFloat), AnimationUtils.lerp(paramArrayOffloat1[6], paramArrayOffloat2[6], paramFloat), AnimationUtils.lerp(paramArrayOffloat1[7], paramArrayOffloat2[7], paramFloat) };
  }
  
  private void resetInitialValues() {
    this.initialTouchY = 0.0F;
    this.initialHideToClipBounds = null;
    this.initialHideFromClipBounds = null;
  }
  
  public void cancelBackProgress(View paramView) {
    if (onCancelBackProgress() == null)
      return; 
    AnimatorSet animatorSet = createResetScaleAndTranslationAnimator(paramView);
    if (this.view instanceof ClippableRoundedCornerLayout)
      animatorSet.playTogether(new Animator[] { (Animator)createCornerAnimator((ClippableRoundedCornerLayout)this.view) }); 
    animatorSet.setDuration(this.cancelDuration);
    animatorSet.start();
    resetInitialValues();
  }
  
  public void clearExpandedCornerRadii() {
    this.expandedCornerRadii = null;
  }
  
  public void finishBackProgress(long paramLong, View paramView) {
    AnimatorSet animatorSet = createResetScaleAndTranslationAnimator(paramView);
    animatorSet.setDuration(paramLong);
    animatorSet.start();
    resetInitialValues();
  }
  
  public float[] getExpandedCornerRadii() {
    if (this.expandedCornerRadii == null)
      this.expandedCornerRadii = calculateExpandedCornerRadii(); 
    return this.expandedCornerRadii;
  }
  
  public Rect getInitialHideFromClipBounds() {
    return this.initialHideFromClipBounds;
  }
  
  public Rect getInitialHideToClipBounds() {
    return this.initialHideToClipBounds;
  }
  
  public void startBackProgress(float paramFloat, View paramView) {
    this.initialHideToClipBounds = ViewUtils.calculateRectFromBounds(this.view);
    if (paramView != null)
      this.initialHideFromClipBounds = ViewUtils.calculateOffsetRectFromBounds(this.view, paramView); 
    this.initialTouchY = paramFloat;
  }
  
  public void startBackProgress(BackEventCompat paramBackEventCompat, View paramView) {
    onStartBackProgress(paramBackEventCompat);
    startBackProgress(paramBackEventCompat.getTouchY(), paramView);
  }
  
  public void updateBackProgress(float paramFloat1, boolean paramBoolean, float paramFloat2, float paramFloat3) {
    float f1 = interpolateProgress(paramFloat1);
    float f2 = this.view.getWidth();
    float f3 = this.view.getHeight();
    if (f2 > 0.0F && f3 > 0.0F) {
      byte b;
      paramFloat1 = AnimationUtils.lerp(1.0F, 0.9F, f1);
      f2 = AnimationUtils.lerp(0.0F, Math.max(0.0F, (f2 - 0.9F * f2) / 2.0F - this.minEdgeGap), f1);
      if (paramBoolean) {
        b = 1;
      } else {
        b = -1;
      } 
      f2 *= b;
      float f4 = Math.min(Math.max(0.0F, (f3 - paramFloat1 * f3) / 2.0F - this.minEdgeGap), this.maxTranslationY);
      float f5 = paramFloat2 - this.initialTouchY;
      paramFloat2 = Math.abs(f5) / f3;
      f3 = Math.signum(f5);
      paramFloat2 = AnimationUtils.lerp(0.0F, f4, paramFloat2) * f3;
      if (!Float.isNaN(paramFloat1) && !Float.isNaN(f2) && !Float.isNaN(paramFloat2)) {
        this.view.setScaleX(paramFloat1);
        this.view.setScaleY(paramFloat1);
        this.view.setTranslationX(f2);
        this.view.setTranslationY(paramFloat2);
        if (this.view instanceof ClippableRoundedCornerLayout)
          ((ClippableRoundedCornerLayout)this.view).updateCornerRadii(lerpCornerRadii(getExpandedCornerRadii(), paramFloat3, f1)); 
      } 
    } 
  }
  
  public void updateBackProgress(BackEventCompat paramBackEventCompat, View paramView, float paramFloat) {
    boolean bool;
    if (onUpdateBackProgress(paramBackEventCompat) == null)
      return; 
    if (paramView != null && paramView.getVisibility() != 4)
      paramView.setVisibility(4); 
    if (paramBackEventCompat.getSwipeEdge() == 0) {
      bool = true;
    } else {
      bool = false;
    } 
    updateBackProgress(paramBackEventCompat.getProgress(), bool, paramBackEventCompat.getTouchY(), paramFloat);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\motion\MaterialMainContainerBackHelper.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */