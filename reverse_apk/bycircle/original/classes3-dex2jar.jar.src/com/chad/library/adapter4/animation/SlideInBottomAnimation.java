package com.chad.library.adapter4.animation;

import android.animation.Animator;
import android.animation.ObjectAnimator;
import android.animation.TimeInterpolator;
import android.view.View;
import android.view.animation.DecelerateInterpolator;
import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

@Metadata(d1 = {"\000$\n\002\030\002\n\002\030\002\n\000\n\002\020\t\n\002\b\002\n\002\030\002\n\000\n\002\030\002\n\000\n\002\030\002\n\000\030\0002\0020\001B\021\b\007\022\b\b\002\020\002\032\0020\003¢\006\002\020\004J\020\020\007\032\0020\b2\006\020\t\032\0020\nH\026R\016\020\002\032\0020\003X\004¢\006\002\n\000R\016\020\005\032\0020\006X\004¢\006\002\n\000¨\006\013"}, d2 = {"Lcom/chad/library/adapter4/animation/SlideInBottomAnimation;", "Lcom/chad/library/adapter4/animation/ItemAnimator;", "duration", "", "(J)V", "interpolator", "Landroid/view/animation/DecelerateInterpolator;", "animator", "Landroid/animation/Animator;", "view", "Landroid/view/View;", "com.github.CymChad.brvah"}, k = 1, mv = {1, 9, 0}, xi = 48)
public final class SlideInBottomAnimation implements ItemAnimator {
  private final long duration;
  
  private final DecelerateInterpolator interpolator;
  
  public SlideInBottomAnimation() {
    this(0L, 1, null);
  }
  
  public SlideInBottomAnimation(long paramLong) {
    this.duration = paramLong;
    this.interpolator = new DecelerateInterpolator(1.3F);
  }
  
  public Animator animator(View paramView) {
    Intrinsics.checkNotNullParameter(paramView, "view");
    ObjectAnimator objectAnimator = ObjectAnimator.ofFloat(paramView, "translationY", new float[] { paramView.getMeasuredHeight(), 0.0F });
    objectAnimator.setDuration(this.duration);
    objectAnimator.setInterpolator((TimeInterpolator)this.interpolator);
    Intrinsics.checkNotNull(objectAnimator);
    return (Animator)objectAnimator;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\chad\library\adapter4\animation\SlideInBottomAnimation.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */