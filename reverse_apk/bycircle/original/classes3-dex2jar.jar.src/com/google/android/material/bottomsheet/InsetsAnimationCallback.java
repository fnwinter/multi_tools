package com.google.android.material.bottomsheet;

import android.view.View;
import androidx.core.view.WindowInsetsAnimationCompat;
import androidx.core.view.WindowInsetsCompat;
import com.google.android.material.animation.AnimationUtils;
import java.util.List;

class InsetsAnimationCallback extends WindowInsetsAnimationCompat.Callback {
  private int startTranslationY;
  
  private int startY;
  
  private final int[] tmpLocation = new int[2];
  
  private final View view;
  
  public InsetsAnimationCallback(View paramView) {
    super(0);
    this.view = paramView;
  }
  
  public void onEnd(WindowInsetsAnimationCompat paramWindowInsetsAnimationCompat) {
    this.view.setTranslationY(0.0F);
  }
  
  public void onPrepare(WindowInsetsAnimationCompat paramWindowInsetsAnimationCompat) {
    this.view.getLocationOnScreen(this.tmpLocation);
    this.startY = this.tmpLocation[1];
  }
  
  public WindowInsetsCompat onProgress(WindowInsetsCompat paramWindowInsetsCompat, List<WindowInsetsAnimationCompat> paramList) {
    for (WindowInsetsAnimationCompat windowInsetsAnimationCompat : paramList) {
      if ((windowInsetsAnimationCompat.getTypeMask() & WindowInsetsCompat.Type.ime()) != 0) {
        float f = AnimationUtils.lerp(this.startTranslationY, 0, windowInsetsAnimationCompat.getInterpolatedFraction());
        this.view.setTranslationY(f);
        break;
      } 
    } 
    return paramWindowInsetsCompat;
  }
  
  public WindowInsetsAnimationCompat.BoundsCompat onStart(WindowInsetsAnimationCompat paramWindowInsetsAnimationCompat, WindowInsetsAnimationCompat.BoundsCompat paramBoundsCompat) {
    this.view.getLocationOnScreen(this.tmpLocation);
    int i = this.tmpLocation[1];
    i = this.startY - i;
    this.startTranslationY = i;
    this.view.setTranslationY(i);
    return paramBoundsCompat;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\bottomsheet\InsetsAnimationCallback.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */