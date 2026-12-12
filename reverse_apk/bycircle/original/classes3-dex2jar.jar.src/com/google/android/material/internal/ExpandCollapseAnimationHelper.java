package com.google.android.material.internal;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.AnimatorSet;
import android.animation.ValueAnimator;
import android.graphics.Rect;
import android.view.View;
import com.google.android.material.animation.AnimationUtils;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;

public class ExpandCollapseAnimationHelper {
  private ValueAnimator.AnimatorUpdateListener additionalUpdateListener;
  
  private final View collapsedView;
  
  private int collapsedViewOffsetY;
  
  private long duration;
  
  private final List<View> endAnchoredViews;
  
  private final View expandedView;
  
  private int expandedViewOffsetY;
  
  private final List<AnimatorListenerAdapter> listeners;
  
  public ExpandCollapseAnimationHelper(View paramView1, View paramView2) {
    this.collapsedView = paramView1;
    this.expandedView = paramView2;
    this.listeners = new ArrayList<>();
    this.endAnchoredViews = new ArrayList<>();
  }
  
  private void addListeners(Animator paramAnimator, List<AnimatorListenerAdapter> paramList) {
    Iterator<AnimatorListenerAdapter> iterator = paramList.iterator();
    while (iterator.hasNext())
      paramAnimator.addListener((Animator.AnimatorListener)iterator.next()); 
  }
  
  private AnimatorSet getAnimatorSet(boolean paramBoolean) {
    AnimatorSet animatorSet = new AnimatorSet();
    animatorSet.playTogether(new Animator[] { getExpandCollapseAnimator(paramBoolean), getExpandedViewChildrenAlphaAnimator(paramBoolean), getEndAnchoredViewsTranslateAnimator(paramBoolean) });
    return animatorSet;
  }
  
  private Animator getEndAnchoredViewsTranslateAnimator(boolean paramBoolean) {
    ValueAnimator valueAnimator = ValueAnimator.ofFloat(new float[] { (this.expandedView.getLeft() - this.collapsedView.getLeft() + this.collapsedView.getRight() - this.expandedView.getRight()), 0.0F });
    valueAnimator.addUpdateListener(MultiViewUpdateListener.translationXListener(this.endAnchoredViews));
    valueAnimator.setDuration(this.duration);
    valueAnimator.setInterpolator(ReversableAnimatedValueInterpolator.of(paramBoolean, AnimationUtils.FAST_OUT_SLOW_IN_INTERPOLATOR));
    return (Animator)valueAnimator;
  }
  
  private Animator getExpandCollapseAnimator(boolean paramBoolean) {
    Rect rect2 = ViewUtils.calculateRectFromBounds(this.collapsedView, this.collapsedViewOffsetY);
    Rect rect3 = ViewUtils.calculateRectFromBounds(this.expandedView, this.expandedViewOffsetY);
    Rect rect1 = new Rect(rect2);
    ValueAnimator valueAnimator = ValueAnimator.ofObject(new RectEvaluator(rect1), new Object[] { rect2, rect3 });
    valueAnimator.addUpdateListener(new ExpandCollapseAnimationHelper$$ExternalSyntheticLambda0(this, rect1));
    ValueAnimator.AnimatorUpdateListener animatorUpdateListener = this.additionalUpdateListener;
    if (animatorUpdateListener != null)
      valueAnimator.addUpdateListener(animatorUpdateListener); 
    valueAnimator.setDuration(this.duration);
    valueAnimator.setInterpolator(ReversableAnimatedValueInterpolator.of(paramBoolean, AnimationUtils.FAST_OUT_SLOW_IN_INTERPOLATOR));
    return (Animator)valueAnimator;
  }
  
  private Animator getExpandedViewChildrenAlphaAnimator(boolean paramBoolean) {
    List<View> list = ViewUtils.getChildren(this.expandedView);
    ValueAnimator valueAnimator = ValueAnimator.ofFloat(new float[] { 0.0F, 1.0F });
    valueAnimator.addUpdateListener(MultiViewUpdateListener.alphaListener(list));
    valueAnimator.setDuration(this.duration);
    valueAnimator.setInterpolator(ReversableAnimatedValueInterpolator.of(paramBoolean, AnimationUtils.LINEAR_INTERPOLATOR));
    return (Animator)valueAnimator;
  }
  
  public ExpandCollapseAnimationHelper addEndAnchoredViews(Collection<View> paramCollection) {
    this.endAnchoredViews.addAll(paramCollection);
    return this;
  }
  
  public ExpandCollapseAnimationHelper addEndAnchoredViews(View... paramVarArgs) {
    Collections.addAll(this.endAnchoredViews, paramVarArgs);
    return this;
  }
  
  public ExpandCollapseAnimationHelper addListener(AnimatorListenerAdapter paramAnimatorListenerAdapter) {
    this.listeners.add(paramAnimatorListenerAdapter);
    return this;
  }
  
  public Animator getCollapseAnimator() {
    AnimatorSet animatorSet = getAnimatorSet(false);
    animatorSet.addListener((Animator.AnimatorListener)new AnimatorListenerAdapter() {
          final ExpandCollapseAnimationHelper this$0;
          
          public void onAnimationEnd(Animator param1Animator) {
            ExpandCollapseAnimationHelper.this.expandedView.setVisibility(8);
          }
        });
    addListeners((Animator)animatorSet, this.listeners);
    return (Animator)animatorSet;
  }
  
  public Animator getExpandAnimator() {
    AnimatorSet animatorSet = getAnimatorSet(true);
    animatorSet.addListener((Animator.AnimatorListener)new AnimatorListenerAdapter() {
          final ExpandCollapseAnimationHelper this$0;
          
          public void onAnimationStart(Animator param1Animator) {
            ExpandCollapseAnimationHelper.this.expandedView.setVisibility(0);
          }
        });
    addListeners((Animator)animatorSet, this.listeners);
    return (Animator)animatorSet;
  }
  
  public ExpandCollapseAnimationHelper setAdditionalUpdateListener(ValueAnimator.AnimatorUpdateListener paramAnimatorUpdateListener) {
    this.additionalUpdateListener = paramAnimatorUpdateListener;
    return this;
  }
  
  public ExpandCollapseAnimationHelper setCollapsedViewOffsetY(int paramInt) {
    this.collapsedViewOffsetY = paramInt;
    return this;
  }
  
  public ExpandCollapseAnimationHelper setDuration(long paramLong) {
    this.duration = paramLong;
    return this;
  }
  
  public ExpandCollapseAnimationHelper setExpandedViewOffsetY(int paramInt) {
    this.expandedViewOffsetY = paramInt;
    return this;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\internal\ExpandCollapseAnimationHelper.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */