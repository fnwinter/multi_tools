package com.lxj.xpopup.photoview;

import android.view.View;

class Compat {
  private static final int SIXTY_FPS_INTERVAL = 16;
  
  public static void postOnAnimation(View paramView, Runnable paramRunnable) {
    postOnAnimationJellyBean(paramView, paramRunnable);
  }
  
  private static void postOnAnimationJellyBean(View paramView, Runnable paramRunnable) {
    paramView.postOnAnimation(paramRunnable);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\lxj\xpopup\photoview\Compat.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */