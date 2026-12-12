package com.kongzue.dialogx.util;

import android.animation.ObjectAnimator;
import android.content.res.Resources;
import android.view.MotionEvent;
import android.view.View;
import android.widget.RelativeLayout;
import com.kongzue.dialogx.DialogX;
import com.kongzue.dialogx.dialogs.FullScreenDialog;
import com.kongzue.dialogx.util.views.MaxRelativeLayout;

public class FullScreenDialogTouchEventInterceptor {
  private float bkgOldY;
  
  private float bkgTouchDownY;
  
  private boolean isBkgTouched = false;
  
  public FullScreenDialogTouchEventInterceptor(FullScreenDialog paramFullScreenDialog, FullScreenDialog.DialogImpl paramDialogImpl) {
    refresh(paramFullScreenDialog, paramDialogImpl);
  }
  
  private int dip2px(float paramFloat) {
    return (int)(paramFloat * (Resources.getSystem().getDisplayMetrics()).density + 0.5F);
  }
  
  public void refresh(FullScreenDialog paramFullScreenDialog, final FullScreenDialog.DialogImpl impl) {
    if (paramFullScreenDialog != null && impl != null && impl.bkg != null)
      if (paramFullScreenDialog.isAllowInterceptTouch()) {
        MaxRelativeLayout maxRelativeLayout;
        RelativeLayout relativeLayout = impl.boxCustom;
        if (impl.scrollView != null)
          maxRelativeLayout = impl.bkg; 
        maxRelativeLayout.setOnTouchListener(new View.OnTouchListener() {
              final FullScreenDialogTouchEventInterceptor this$0;
              
              final FullScreenDialog.DialogImpl val$impl;
              
              public boolean onTouch(View param1View, MotionEvent param1MotionEvent) {
                int i = param1MotionEvent.getAction();
                if (i != 0) {
                  float f = 0.0F;
                  if (i != 1)
                    if (i != 2) {
                      if (i != 3)
                        return false; 
                    } else {
                      if (FullScreenDialogTouchEventInterceptor.this.isBkgTouched) {
                        float f1 = impl.bkg.getY() + param1MotionEvent.getY() - FullScreenDialogTouchEventInterceptor.this.bkgTouchDownY;
                        if (impl.scrollView != null && impl.scrollView.isCanScroll()) {
                          if (f1 > 0.0F) {
                            if (impl.scrollView.getScrollDistance() == 0) {
                              if (impl.scrollView instanceof com.kongzue.dialogx.interfaces.ScrollController)
                                impl.scrollView.lockScroll(true); 
                              impl.bkg.setY(f1);
                            } else {
                              FullScreenDialogTouchEventInterceptor.access$002(FullScreenDialogTouchEventInterceptor.this, param1MotionEvent.getY());
                            } 
                          } else {
                            if (impl.scrollView instanceof com.kongzue.dialogx.interfaces.ScrollController)
                              impl.scrollView.lockScroll(false); 
                            impl.bkg.setY(0.0F);
                          } 
                        } else {
                          if (f1 < 0.0F)
                            f1 = f; 
                          impl.bkg.setY(f1);
                        } 
                      } 
                      return false;
                    }  
                  FullScreenDialogTouchEventInterceptor.access$102(FullScreenDialogTouchEventInterceptor.this, false);
                  if (FullScreenDialogTouchEventInterceptor.this.bkgOldY == 0.0F) {
                    if (impl.bkg.getY() < DialogX.touchSlideTriggerThreshold) {
                      ObjectAnimator objectAnimator = ObjectAnimator.ofFloat(impl.bkg, "y", new float[] { this.val$impl.bkg.getY(), 0.0F });
                      objectAnimator.setDuration(300L);
                      objectAnimator.start();
                    } else if (impl.bkg.getY() > impl.bkgEnterAimY + DialogX.touchSlideTriggerThreshold) {
                      impl.preDismiss();
                    } else {
                      ObjectAnimator objectAnimator = ObjectAnimator.ofFloat(impl.bkg, "y", new float[] { this.val$impl.bkg.getY(), this.val$impl.bkgEnterAimY });
                      objectAnimator.setDuration(300L);
                      objectAnimator.start();
                    } 
                  } else if (impl.bkg.getY() < FullScreenDialogTouchEventInterceptor.this.bkgOldY - DialogX.touchSlideTriggerThreshold) {
                    ObjectAnimator objectAnimator = ObjectAnimator.ofFloat(impl.bkg, "y", new float[] { this.val$impl.bkg.getY(), 0.0F });
                    objectAnimator.setDuration(300L);
                    objectAnimator.start();
                  } else if (impl.bkg.getY() > FullScreenDialogTouchEventInterceptor.this.bkgOldY + DialogX.touchSlideTriggerThreshold) {
                    impl.preDismiss();
                  } else {
                    ObjectAnimator objectAnimator = ObjectAnimator.ofFloat(impl.bkg, "y", new float[] { this.val$impl.bkg.getY(), this.val$impl.bkgEnterAimY });
                    objectAnimator.setDuration(300L);
                    objectAnimator.start();
                  } 
                } else {
                  FullScreenDialogTouchEventInterceptor.access$002(FullScreenDialogTouchEventInterceptor.this, param1MotionEvent.getY());
                  FullScreenDialogTouchEventInterceptor.access$102(FullScreenDialogTouchEventInterceptor.this, true);
                  FullScreenDialogTouchEventInterceptor.access$202(FullScreenDialogTouchEventInterceptor.this, impl.bkg.getY());
                } 
                return false;
              }
            });
      } else {
        MaxRelativeLayout maxRelativeLayout;
        RelativeLayout relativeLayout = impl.boxCustom;
        if (impl.scrollView != null)
          maxRelativeLayout = impl.bkg; 
        if (impl.scrollView instanceof com.kongzue.dialogx.interfaces.ScrollController)
          impl.scrollView.lockScroll(false); 
        maxRelativeLayout.setOnTouchListener(null);
      }  
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\kongzue\dialog\\util\FullScreenDialogTouchEventInterceptor.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */