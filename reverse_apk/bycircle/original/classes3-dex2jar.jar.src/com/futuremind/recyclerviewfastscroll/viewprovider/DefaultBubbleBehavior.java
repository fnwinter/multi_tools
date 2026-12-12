package com.futuremind.recyclerviewfastscroll.viewprovider;

public class DefaultBubbleBehavior implements ViewBehavior {
  private final VisibilityAnimationManager animationManager;
  
  public DefaultBubbleBehavior(VisibilityAnimationManager paramVisibilityAnimationManager) {
    this.animationManager = paramVisibilityAnimationManager;
  }
  
  public void onHandleGrabbed() {
    this.animationManager.show();
  }
  
  public void onHandleReleased() {
    this.animationManager.hide();
  }
  
  public void onScrollFinished() {}
  
  public void onScrollStarted() {}
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\futuremind\recyclerviewfastscroll\viewprovider\DefaultBubbleBehavior.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */