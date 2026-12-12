package com.chad.library.adapter4.animation;

import android.animation.Animator;
import android.animation.ObjectAnimator;
import android.animation.TimeInterpolator;
import android.view.View;
import android.view.animation.LinearInterpolator;
import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

@Metadata(d1 = {"\000,\n\002\030\002\n\002\030\002\n\000\n\002\020\t\n\000\n\002\020\007\n\002\b\002\n\002\030\002\n\000\n\002\030\002\n\000\n\002\030\002\n\002\b\002\030\000 \r2\0020\001:\001\rB\033\b\007\022\b\b\002\020\002\032\0020\003\022\b\b\002\020\004\032\0020\005¢\006\002\020\006J\020\020\t\032\0020\n2\006\020\013\032\0020\fH\026R\016\020\002\032\0020\003X\004¢\006\002\n\000R\016\020\007\032\0020\bX\004¢\006\002\n\000R\016\020\004\032\0020\005X\004¢\006\002\n\000¨\006\016"}, d2 = {"Lcom/chad/library/adapter4/animation/AlphaInAnimation;", "Lcom/chad/library/adapter4/animation/ItemAnimator;", "duration", "", "mFrom", "", "(JF)V", "interpolator", "Landroid/view/animation/LinearInterpolator;", "animator", "Landroid/animation/Animator;", "view", "Landroid/view/View;", "Companion", "com.github.CymChad.brvah"}, k = 1, mv = {1, 9, 0}, xi = 48)
public final class AlphaInAnimation implements ItemAnimator {
  public static final Companion Companion = new Companion(null);
  
  private static final float DEFAULT_ALPHA_FROM = 0.0F;
  
  private final long duration;
  
  private final LinearInterpolator interpolator;
  
  private final float mFrom;
  
  public AlphaInAnimation() {
    this(0L, 0.0F, 3, null);
  }
  
  public AlphaInAnimation(long paramLong) {
    this(paramLong, 0.0F, 2, null);
  }
  
  public AlphaInAnimation(long paramLong, float paramFloat) {
    this.duration = paramLong;
    this.mFrom = paramFloat;
    this.interpolator = new LinearInterpolator();
  }
  
  public Animator animator(View paramView) {
    Intrinsics.checkNotNullParameter(paramView, "view");
    ObjectAnimator objectAnimator = ObjectAnimator.ofFloat(paramView, "alpha", new float[] { this.mFrom, 1.0F });
    objectAnimator.setDuration(this.duration);
    objectAnimator.setInterpolator((TimeInterpolator)this.interpolator);
    Intrinsics.checkNotNull(objectAnimator);
    return (Animator)objectAnimator;
  }
  
  @Metadata(d1 = {"\000\022\n\002\030\002\n\002\020\000\n\002\b\002\n\002\020\007\n\000\b\003\030\0002\0020\001B\007\b\002¢\006\002\020\002R\016\020\003\032\0020\004XT¢\006\002\n\000¨\006\005"}, d2 = {"Lcom/chad/library/adapter4/animation/AlphaInAnimation$Companion;", "", "()V", "DEFAULT_ALPHA_FROM", "", "com.github.CymChad.brvah"}, k = 1, mv = {1, 9, 0}, xi = 48)
  public static final class Companion {
    private Companion() {}
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\chad\library\adapter4\animation\AlphaInAnimation.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */