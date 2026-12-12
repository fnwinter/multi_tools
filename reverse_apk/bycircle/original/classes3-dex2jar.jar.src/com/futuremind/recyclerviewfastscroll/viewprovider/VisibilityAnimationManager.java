package com.futuremind.recyclerviewfastscroll.viewprovider;

import android.animation.Animator;
import android.animation.AnimatorInflater;
import android.animation.AnimatorListenerAdapter;
import android.animation.AnimatorSet;
import android.view.View;
import com.hbb20.R;

public class VisibilityAnimationManager {
  protected AnimatorSet hideAnimator;
  
  private float pivotXRelative;
  
  private float pivotYRelative;
  
  protected AnimatorSet showAnimator;
  
  protected final View view;
  
  protected VisibilityAnimationManager(final View view, int paramInt1, int paramInt2, float paramFloat1, float paramFloat2, int paramInt3) {
    this.view = view;
    this.pivotXRelative = paramFloat1;
    this.pivotYRelative = paramFloat2;
    AnimatorSet animatorSet = (AnimatorSet)AnimatorInflater.loadAnimator(view.getContext(), paramInt2);
    this.hideAnimator = animatorSet;
    animatorSet.setStartDelay(paramInt3);
    this.hideAnimator.setTarget(view);
    animatorSet = (AnimatorSet)AnimatorInflater.loadAnimator(view.getContext(), paramInt1);
    this.showAnimator = animatorSet;
    animatorSet.setTarget(view);
    this.hideAnimator.addListener((Animator.AnimatorListener)new AnimatorListenerAdapter() {
          final VisibilityAnimationManager this$0;
          
          final View val$view;
          
          boolean wasCanceled;
          
          public void onAnimationCancel(Animator param1Animator) {
            super.onAnimationCancel(param1Animator);
            this.wasCanceled = true;
          }
          
          public void onAnimationEnd(Animator param1Animator) {
            super.onAnimationEnd(param1Animator);
            if (!this.wasCanceled)
              view.setVisibility(4); 
            this.wasCanceled = false;
          }
        });
    updatePivot();
  }
  
  public void hide() {
    updatePivot();
    this.hideAnimator.start();
  }
  
  public void show() {
    this.hideAnimator.cancel();
    if (this.view.getVisibility() == 4) {
      this.view.setVisibility(0);
      updatePivot();
      this.showAnimator.start();
    } 
  }
  
  protected void updatePivot() {
    View view = this.view;
    view.setPivotX(this.pivotXRelative * view.getMeasuredWidth());
    view = this.view;
    view.setPivotY(this.pivotYRelative * view.getMeasuredHeight());
  }
  
  public static abstract class AbsBuilder<T extends VisibilityAnimationManager> {
    protected int hideAnimatorResource = R.animator.fastscroll__default_hide;
    
    protected int hideDelay = 1000;
    
    protected float pivotX = 0.5F;
    
    protected float pivotY = 0.5F;
    
    protected int showAnimatorResource = R.animator.fastscroll__default_show;
    
    protected final View view;
    
    public AbsBuilder(View param1View) {
      this.view = param1View;
    }
    
    public abstract T build();
    
    public AbsBuilder<T> withHideAnimator(int param1Int) {
      this.hideAnimatorResource = param1Int;
      return this;
    }
    
    public AbsBuilder<T> withHideDelay(int param1Int) {
      this.hideDelay = param1Int;
      return this;
    }
    
    public AbsBuilder<T> withPivotX(float param1Float) {
      this.pivotX = param1Float;
      return this;
    }
    
    public AbsBuilder<T> withPivotY(float param1Float) {
      this.pivotY = param1Float;
      return this;
    }
    
    public AbsBuilder<T> withShowAnimator(int param1Int) {
      this.showAnimatorResource = param1Int;
      return this;
    }
  }
  
  public static class Builder extends AbsBuilder<VisibilityAnimationManager> {
    public Builder(View param1View) {
      super(param1View);
    }
    
    public VisibilityAnimationManager build() {
      return new VisibilityAnimationManager(this.view, this.showAnimatorResource, this.hideAnimatorResource, this.pivotX, this.pivotY, this.hideDelay);
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\futuremind\recyclerviewfastscroll\viewprovider\VisibilityAnimationManager.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */