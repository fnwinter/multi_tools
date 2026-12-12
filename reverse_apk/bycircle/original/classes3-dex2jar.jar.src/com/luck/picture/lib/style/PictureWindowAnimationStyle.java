package com.luck.picture.lib.style;

import com.luck.picture.lib.R;

public class PictureWindowAnimationStyle {
  public int activityEnterAnimation;
  
  public int activityExitAnimation;
  
  public int activityPreviewEnterAnimation;
  
  public int activityPreviewExitAnimation;
  
  public PictureWindowAnimationStyle() {}
  
  public PictureWindowAnimationStyle(int paramInt1, int paramInt2) {
    this.activityEnterAnimation = paramInt1;
    this.activityExitAnimation = paramInt2;
    this.activityPreviewEnterAnimation = paramInt1;
    this.activityPreviewExitAnimation = paramInt2;
  }
  
  public static PictureWindowAnimationStyle ofDefaultWindowAnimationStyle() {
    return new PictureWindowAnimationStyle(R.anim.ps_anim_enter, R.anim.ps_anim_exit);
  }
  
  public int getActivityEnterAnimation() {
    return this.activityEnterAnimation;
  }
  
  public int getActivityExitAnimation() {
    return this.activityExitAnimation;
  }
  
  public int getActivityPreviewEnterAnimation() {
    return this.activityPreviewEnterAnimation;
  }
  
  public int getActivityPreviewExitAnimation() {
    return this.activityPreviewExitAnimation;
  }
  
  public void setActivityEnterAnimation(int paramInt) {
    this.activityEnterAnimation = paramInt;
  }
  
  public void setActivityExitAnimation(int paramInt) {
    this.activityExitAnimation = paramInt;
  }
  
  public void setActivityPreviewEnterAnimation(int paramInt) {
    this.activityPreviewEnterAnimation = paramInt;
  }
  
  public void setActivityPreviewExitAnimation(int paramInt) {
    this.activityPreviewExitAnimation = paramInt;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\luck\picture\lib\style\PictureWindowAnimationStyle.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */