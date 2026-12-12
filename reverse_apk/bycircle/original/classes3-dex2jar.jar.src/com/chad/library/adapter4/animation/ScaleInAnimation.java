package com.chad.library.adapter4.animation;

import android.animation.Animator;
import android.animation.AnimatorSet;
import android.animation.ObjectAnimator;
import android.animation.TimeInterpolator;
import android.view.View;
import android.view.animation.DecelerateInterpolator;
import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

@Metadata(d1 = {"\000,\n\002\030\002\n\002\030\002\n\000\n\002\020\t\n\000\n\002\020\007\n\002\b\002\n\002\030\002\n\000\n\002\030\002\n\000\n\002\030\002\n\002\b\002\030\000 \r2\0020\001:\001\rB\033\b\007\022\b\b\002\020\002\032\0020\003\022\b\b\002\020\004\032\0020\005¢\006\002\020\006J\020\020\t\032\0020\n2\006\020\013\032\0020\fH\026R\016\020\002\032\0020\003X\004¢\006\002\n\000R\016\020\007\032\0020\bX\004¢\006\002\n\000R\016\020\004\032\0020\005X\004¢\006\002\n\000¨\006\016"}, d2 = {"Lcom/chad/library/adapter4/animation/ScaleInAnimation;", "Lcom/chad/library/adapter4/animation/ItemAnimator;", "duration", "", "mFrom", "", "(JF)V", "interpolator", "Landroid/view/animation/DecelerateInterpolator;", "animator", "Landroid/animation/Animator;", "view", "Landroid/view/View;", "Companion", "com.github.CymChad.brvah"}, k = 1, mv = {1, 9, 0}, xi = 48)
public final class ScaleInAnimation implements ItemAnimator {
  public static final Companion Companion = new Companion(null);
  
  private static final float DEFAULT_SCALE_FROM = 0.5F;
  
  private final long duration;
  
  private final DecelerateInterpolator interpolator;
  
  private final float mFrom;
  
  public ScaleInAnimation() {
    this(0L, 0.0F, 3, null);
  }
  
  public ScaleInAnimation(long paramLong) {
    this(paramLong, 0.0F, 2, null);
  }
  
  public ScaleInAnimation(long paramLong, float paramFloat) {
    this.duration = paramLong;
    this.mFrom = paramFloat;
    this.interpolator = new DecelerateInterpolator();
  }
  
  public Animator animator(View paramView) {
    Intrinsics.checkNotNullParameter(paramView, "view");
    ObjectAnimator objectAnimator1 = ObjectAnimator.ofFloat(paramView, "scaleX", new float[] { this.mFrom, 1.0F });
    ObjectAnimator objectAnimator2 = ObjectAnimator.ofFloat(paramView, "scaleY", new float[] { this.mFrom, 1.0F });
    AnimatorSet animatorSet = new AnimatorSet();
    animatorSet.setDuration(this.duration);
    animatorSet.setInterpolator((TimeInterpolator)this.interpolator);
    animatorSet.play((Animator)objectAnimator1).with((Animator)objectAnimator2);
    return (Animator)animatorSet;
  }
  
  @Metadata(d1 = {"\000\022\n\002\030\002\n\002\020\000\n\002\b\002\n\002\020\007\n\000\b\003\030\0002\0020\001B\007\b\002¢\006\002\020\002R\016\020\003\032\0020\004XT¢\006\002\n\000¨\006\005"}, d2 = {"Lcom/chad/library/adapter4/animation/ScaleInAnimation$Companion;", "", "()V", "DEFAULT_SCALE_FROM", "", "com.github.CymChad.brvah"}, k = 1, mv = {1, 9, 0}, xi = 48)
  public static final class Companion {
    private Companion() {}
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\chad\library\adapter4\animation\ScaleInAnimation.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */