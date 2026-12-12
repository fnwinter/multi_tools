package com.google.android.material.transition.platform;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.ObjectAnimator;
import android.animation.PropertyValuesHolder;
import android.content.Context;
import android.view.View;
import android.view.ViewGroup;
import com.google.android.material.R;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;

public final class SlideDistanceProvider implements VisibilityAnimatorProvider {
  private static final int DEFAULT_DISTANCE = -1;
  
  private int slideDistance = -1;
  
  private int slideEdge;
  
  public SlideDistanceProvider(int paramInt) {
    this.slideEdge = paramInt;
  }
  
  private static Animator createTranslationAppearAnimator(View paramView1, View paramView2, int paramInt1, int paramInt2) {
    float f2 = paramView2.getTranslationX();
    float f1 = paramView2.getTranslationY();
    if (paramInt1 != 3) {
      if (paramInt1 != 5) {
        if (paramInt1 != 48) {
          if (paramInt1 != 80) {
            if (paramInt1 != 8388611) {
              if (paramInt1 == 8388613) {
                if (isRtl(paramView1)) {
                  f1 = f2 - paramInt2;
                } else {
                  f1 = paramInt2 + f2;
                } 
                return createTranslationXAnimator(paramView2, f1, f2, f2);
              } 
              throw new IllegalArgumentException("Invalid slide direction: " + paramInt1);
            } 
            if (isRtl(paramView1)) {
              f1 = paramInt2 + f2;
            } else {
              f1 = f2 - paramInt2;
            } 
            return createTranslationXAnimator(paramView2, f1, f2, f2);
          } 
          return createTranslationYAnimator(paramView2, paramInt2 + f1, f1, f1);
        } 
        return createTranslationYAnimator(paramView2, f1 - paramInt2, f1, f1);
      } 
      return createTranslationXAnimator(paramView2, f2 - paramInt2, f2, f2);
    } 
    return createTranslationXAnimator(paramView2, paramInt2 + f2, f2, f2);
  }
  
  private static Animator createTranslationDisappearAnimator(View paramView1, View paramView2, int paramInt1, int paramInt2) {
    float f2 = paramView2.getTranslationX();
    float f1 = paramView2.getTranslationY();
    if (paramInt1 != 3) {
      if (paramInt1 != 5) {
        if (paramInt1 != 48) {
          if (paramInt1 != 80) {
            if (paramInt1 != 8388611) {
              if (paramInt1 == 8388613) {
                if (isRtl(paramView1)) {
                  f1 = paramInt2 + f2;
                } else {
                  f1 = f2 - paramInt2;
                } 
                return createTranslationXAnimator(paramView2, f2, f1, f2);
              } 
              throw new IllegalArgumentException("Invalid slide direction: " + paramInt1);
            } 
            if (isRtl(paramView1)) {
              f1 = f2 - paramInt2;
            } else {
              f1 = paramInt2 + f2;
            } 
            return createTranslationXAnimator(paramView2, f2, f1, f2);
          } 
          return createTranslationYAnimator(paramView2, f1, f1 - paramInt2, f1);
        } 
        return createTranslationYAnimator(paramView2, f1, paramInt2 + f1, f1);
      } 
      return createTranslationXAnimator(paramView2, f2, paramInt2 + f2, f2);
    } 
    return createTranslationXAnimator(paramView2, f2, f2 - paramInt2, f2);
  }
  
  private static Animator createTranslationXAnimator(final View view, float paramFloat1, float paramFloat2, final float originalTranslation) {
    ObjectAnimator objectAnimator = ObjectAnimator.ofPropertyValuesHolder(view, new PropertyValuesHolder[] { PropertyValuesHolder.ofFloat(View.TRANSLATION_X, new float[] { paramFloat1, paramFloat2 }) });
    objectAnimator.addListener((Animator.AnimatorListener)new AnimatorListenerAdapter() {
          final float val$originalTranslation;
          
          final View val$view;
          
          public void onAnimationEnd(Animator param1Animator) {
            view.setTranslationX(originalTranslation);
          }
        });
    return (Animator)objectAnimator;
  }
  
  private static Animator createTranslationYAnimator(final View view, float paramFloat1, float paramFloat2, final float originalTranslation) {
    ObjectAnimator objectAnimator = ObjectAnimator.ofPropertyValuesHolder(view, new PropertyValuesHolder[] { PropertyValuesHolder.ofFloat(View.TRANSLATION_Y, new float[] { paramFloat1, paramFloat2 }) });
    objectAnimator.addListener((Animator.AnimatorListener)new AnimatorListenerAdapter() {
          final float val$originalTranslation;
          
          final View val$view;
          
          public void onAnimationEnd(Animator param1Animator) {
            view.setTranslationY(originalTranslation);
          }
        });
    return (Animator)objectAnimator;
  }
  
  private int getSlideDistanceOrDefault(Context paramContext) {
    int i = this.slideDistance;
    return (i != -1) ? i : paramContext.getResources().getDimensionPixelSize(R.dimen.mtrl_transition_shared_axis_slide_distance);
  }
  
  private static boolean isRtl(View paramView) {
    int i = paramView.getLayoutDirection();
    boolean bool = true;
    if (i != 1)
      bool = false; 
    return bool;
  }
  
  public Animator createAppear(ViewGroup paramViewGroup, View paramView) {
    return createTranslationAppearAnimator((View)paramViewGroup, paramView, this.slideEdge, getSlideDistanceOrDefault(paramView.getContext()));
  }
  
  public Animator createDisappear(ViewGroup paramViewGroup, View paramView) {
    return createTranslationDisappearAnimator((View)paramViewGroup, paramView, this.slideEdge, getSlideDistanceOrDefault(paramView.getContext()));
  }
  
  public int getSlideDistance() {
    return this.slideDistance;
  }
  
  public int getSlideEdge() {
    return this.slideEdge;
  }
  
  public void setSlideDistance(int paramInt) {
    if (paramInt >= 0) {
      this.slideDistance = paramInt;
      return;
    } 
    throw new IllegalArgumentException("Slide distance must be positive. If attempting to reverse the direction of the slide, use setSlideEdge(int) instead.");
  }
  
  public void setSlideEdge(int paramInt) {
    this.slideEdge = paramInt;
  }
  
  @Retention(RetentionPolicy.SOURCE)
  public static @interface GravityFlag {}
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\transition\platform\SlideDistanceProvider.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */