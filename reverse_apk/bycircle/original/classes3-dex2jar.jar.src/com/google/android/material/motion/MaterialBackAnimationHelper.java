package com.google.android.material.motion;

import android.animation.TimeInterpolator;
import android.content.Context;
import android.util.Log;
import android.view.View;
import android.view.animation.PathInterpolator;
import androidx.activity.BackEventCompat;
import com.google.android.material.R;

public abstract class MaterialBackAnimationHelper<V extends View> {
  private static final int CANCEL_DURATION_DEFAULT = 100;
  
  private static final int HIDE_DURATION_MAX_DEFAULT = 300;
  
  private static final int HIDE_DURATION_MIN_DEFAULT = 150;
  
  private static final String TAG = "MaterialBackHelper";
  
  private BackEventCompat backEvent;
  
  protected final int cancelDuration;
  
  protected final int hideDurationMax;
  
  protected final int hideDurationMin;
  
  private final TimeInterpolator progressInterpolator = (TimeInterpolator)new PathInterpolator(0.1F, 0.1F, 0.0F, 1.0F);
  
  protected final V view;
  
  public MaterialBackAnimationHelper(V paramV) {
    this.view = paramV;
    Context context = paramV.getContext();
    this.hideDurationMax = MotionUtils.resolveThemeDuration(context, R.attr.motionDurationMedium2, 300);
    this.hideDurationMin = MotionUtils.resolveThemeDuration(context, R.attr.motionDurationShort3, 150);
    this.cancelDuration = MotionUtils.resolveThemeDuration(context, R.attr.motionDurationShort2, 100);
  }
  
  public float interpolateProgress(float paramFloat) {
    return this.progressInterpolator.getInterpolation(paramFloat);
  }
  
  protected BackEventCompat onCancelBackProgress() {
    if (this.backEvent == null)
      Log.w("MaterialBackHelper", "Must call startBackProgress() and updateBackProgress() before cancelBackProgress()"); 
    BackEventCompat backEventCompat = this.backEvent;
    this.backEvent = null;
    return backEventCompat;
  }
  
  public BackEventCompat onHandleBackInvoked() {
    BackEventCompat backEventCompat = this.backEvent;
    this.backEvent = null;
    return backEventCompat;
  }
  
  protected void onStartBackProgress(BackEventCompat paramBackEventCompat) {
    this.backEvent = paramBackEventCompat;
  }
  
  protected BackEventCompat onUpdateBackProgress(BackEventCompat paramBackEventCompat) {
    if (this.backEvent == null)
      Log.w("MaterialBackHelper", "Must call startBackProgress() before updateBackProgress()"); 
    BackEventCompat backEventCompat = this.backEvent;
    this.backEvent = paramBackEventCompat;
    return backEventCompat;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\motion\MaterialBackAnimationHelper.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */