package com.google.android.material.animation;

public interface AnimatableView {
  void startAnimation(Listener paramListener);
  
  void stopAnimation();
  
  public static interface Listener {
    void onAnimationEnd();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\animation\AnimatableView.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */