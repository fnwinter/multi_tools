package com.google.android.material.animation;

import android.animation.Animator;
import android.animation.TimeInterpolator;
import android.animation.ValueAnimator;

public class MotionTiming {
  private long delay;
  
  private long duration;
  
  private TimeInterpolator interpolator;
  
  private int repeatCount;
  
  private int repeatMode;
  
  public MotionTiming(long paramLong1, long paramLong2) {
    this.interpolator = null;
    this.repeatCount = 0;
    this.repeatMode = 1;
    this.delay = paramLong1;
    this.duration = paramLong2;
  }
  
  public MotionTiming(long paramLong1, long paramLong2, TimeInterpolator paramTimeInterpolator) {
    this.repeatCount = 0;
    this.repeatMode = 1;
    this.delay = paramLong1;
    this.duration = paramLong2;
    this.interpolator = paramTimeInterpolator;
  }
  
  static MotionTiming createFromAnimator(ValueAnimator paramValueAnimator) {
    MotionTiming motionTiming = new MotionTiming(paramValueAnimator.getStartDelay(), paramValueAnimator.getDuration(), paramValueAnimator.getInterpolator());
    motionTiming.repeatCount = paramValueAnimator.getRepeatCount();
    motionTiming.repeatMode = paramValueAnimator.getRepeatMode();
    return motionTiming;
  }
  
  public void apply(Animator paramAnimator) {
    paramAnimator.setStartDelay(getDelay());
    paramAnimator.setDuration(getDuration());
    paramAnimator.setInterpolator(getInterpolator());
    if (paramAnimator instanceof ValueAnimator) {
      ValueAnimator valueAnimator = (ValueAnimator)paramAnimator;
      valueAnimator.setRepeatCount(getRepeatCount());
      valueAnimator.setRepeatMode(getRepeatMode());
    } 
  }
  
  public boolean equals(Object paramObject) {
    if (this == paramObject)
      return true; 
    if (!(paramObject instanceof MotionTiming))
      return false; 
    paramObject = paramObject;
    return (getDelay() != paramObject.getDelay()) ? false : ((getDuration() != paramObject.getDuration()) ? false : ((getRepeatCount() != paramObject.getRepeatCount()) ? false : ((getRepeatMode() != paramObject.getRepeatMode()) ? false : getInterpolator().getClass().equals(paramObject.getInterpolator().getClass()))));
  }
  
  public long getDelay() {
    return this.delay;
  }
  
  public long getDuration() {
    return this.duration;
  }
  
  public TimeInterpolator getInterpolator() {
    TimeInterpolator timeInterpolator = this.interpolator;
    if (timeInterpolator == null)
      timeInterpolator = AnimationUtils.FAST_OUT_SLOW_IN_INTERPOLATOR; 
    return timeInterpolator;
  }
  
  public int getRepeatCount() {
    return this.repeatCount;
  }
  
  public int getRepeatMode() {
    return this.repeatMode;
  }
  
  public int hashCode() {
    return ((((int)(getDelay() ^ getDelay() >>> 32L) * 31 + (int)(getDuration() ^ getDuration() >>> 32L)) * 31 + getInterpolator().getClass().hashCode()) * 31 + getRepeatCount()) * 31 + getRepeatMode();
  }
  
  public String toString() {
    StringBuilder stringBuilder = new StringBuilder("\n");
    stringBuilder.append(getClass().getName());
    stringBuilder.append('{');
    stringBuilder.append(Integer.toHexString(System.identityHashCode(this)));
    stringBuilder.append(" delay: ");
    stringBuilder.append(getDelay());
    stringBuilder.append(" duration: ");
    stringBuilder.append(getDuration());
    stringBuilder.append(" interpolator: ");
    stringBuilder.append(getInterpolator().getClass());
    stringBuilder.append(" repeatCount: ");
    stringBuilder.append(getRepeatCount());
    stringBuilder.append(" repeatMode: ");
    stringBuilder.append(getRepeatMode());
    stringBuilder.append("}\n");
    return stringBuilder.toString();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\animation\MotionTiming.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */