package com.lxj.xpopup.animator;

import android.animation.FloatEvaluator;
import android.graphics.Bitmap;
import android.graphics.PorterDuff;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.view.View;
import com.lxj.xpopup.util.XPopupUtils;

public class BlurAnimator extends PopupAnimator {
  public Bitmap decorBitmap;
  
  private FloatEvaluator evaluate = new FloatEvaluator();
  
  public boolean hasShadowBg = false;
  
  public int shadowColor;
  
  public BlurAnimator() {}
  
  public BlurAnimator(View paramView, int paramInt) {
    super(paramView, 0);
    this.shadowColor = paramInt;
  }
  
  public void animateDismiss() {}
  
  public void animateShow() {}
  
  public void initAnimator() {
    Bitmap bitmap = XPopupUtils.renderScriptBlur(this.targetView.getContext(), this.decorBitmap, 10.0F, true);
    BitmapDrawable bitmapDrawable = new BitmapDrawable(this.targetView.getResources(), bitmap);
    if (this.hasShadowBg)
      bitmapDrawable.setColorFilter(this.shadowColor, PorterDuff.Mode.SRC_OVER); 
    this.targetView.setBackground((Drawable)bitmapDrawable);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\lxj\xpopup\animator\BlurAnimator.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */