package com.ltwoo.estep.utils;

import android.view.animation.TranslateAnimation;

public class AnimationUtil {
  public static TranslateAnimation moveBottomToViewLocation() {
    TranslateAnimation translateAnimation = new TranslateAnimation(1, 0.0F, 1, 0.0F, 1, 1.0F, 1, 0.0F);
    translateAnimation.setDuration(500L);
    return translateAnimation;
  }
  
  public static TranslateAnimation moveToViewBottom() {
    TranslateAnimation translateAnimation = new TranslateAnimation(1, 0.0F, 1, 0.0F, 1, 0.0F, 1, 1.0F);
    translateAnimation.setDuration(500L);
    return translateAnimation;
  }
  
  public static TranslateAnimation moveToViewTop() {
    TranslateAnimation translateAnimation = new TranslateAnimation(1, 0.0F, 1, 0.0F, 1, 0.0F, 1, -1.0F);
    translateAnimation.setDuration(500L);
    return translateAnimation;
  }
  
  public static TranslateAnimation moveTopToViewLocation() {
    TranslateAnimation translateAnimation = new TranslateAnimation(1, 0.0F, 1, 0.0F, 1, -1.0F, 1, 0.0F);
    translateAnimation.setDuration(500L);
    return translateAnimation;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\este\\utils\AnimationUtil.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */