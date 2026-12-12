package com.luck.picture.lib.utils;

import android.animation.Animator;
import android.animation.AnimatorSet;
import android.animation.ObjectAnimator;
import android.animation.TimeInterpolator;
import android.view.View;
import android.view.animation.LinearInterpolator;
import android.widget.ImageView;

public class AnimUtils {
  public static final int DURATION = 250;
  
  public static void rotateArrow(ImageView paramImageView, boolean paramBoolean) {
    float f1 = 0.0F;
    float f2 = 180.0F;
    if (!paramBoolean) {
      f2 = 0.0F;
      f1 = 180.0F;
    } 
    ObjectAnimator objectAnimator = ObjectAnimator.ofFloat(paramImageView, "rotation", new float[] { f1, f2 });
    objectAnimator.setDuration(250L);
    objectAnimator.setInterpolator((TimeInterpolator)new LinearInterpolator());
    objectAnimator.start();
  }
  
  public static void selectZoom(View paramView) {
    AnimatorSet animatorSet = new AnimatorSet();
    animatorSet.playTogether(new Animator[] { (Animator)ObjectAnimator.ofFloat(paramView, "scaleX", new float[] { 1.0F, 1.05F, 1.0F }), (Animator)ObjectAnimator.ofFloat(paramView, "scaleY", new float[] { 1.0F, 1.05F, 1.0F }) });
    animatorSet.setDuration(250L);
    animatorSet.setInterpolator((TimeInterpolator)new LinearInterpolator());
    animatorSet.start();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\luck\picture\li\\utils\AnimUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */