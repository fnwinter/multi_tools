package com.kongzue.dialogx.util;

import android.animation.ObjectAnimator;
import android.content.res.Resources;
import android.view.MotionEvent;
import android.view.View;
import com.kongzue.dialogx.DialogX;
import com.kongzue.dialogx.dialogs.BottomDialog;

public class BottomDialogTouchEventInterceptor {
  private float bkgOldY;
  
  private float bkgTouchDownY;
  
  private boolean isBkgTouched = false;
  
  private int oldMode;
  
  private float scrolledY;
  
  public BottomDialogTouchEventInterceptor(BottomDialog paramBottomDialog, BottomDialog.DialogImpl paramDialogImpl) {
    refresh(paramBottomDialog, paramDialogImpl);
  }
  
  private int dip2px(float paramFloat) {
    return (int)(paramFloat * (Resources.getSystem().getDisplayMetrics()).density + 0.5F);
  }
  
  public void refresh(BottomDialog paramBottomDialog, final BottomDialog.DialogImpl impl) {
    if (paramBottomDialog != null && impl != null && impl.bkg != null && impl.scrollView != null)
      if (paramBottomDialog.isAllowInterceptTouch()) {
        impl.bkg.setOnTouchListener(new View.OnTouchListener() {
              final BottomDialogTouchEventInterceptor this$0;
              
              final BottomDialog.DialogImpl val$impl;
              
              public boolean onTouch(View param1View, MotionEvent param1MotionEvent) {
                int i = param1MotionEvent.getAction();
                if (i != 0) {
                  if (i != 1)
                    if (i != 2) {
                      if (i != 3)
                        return false; 
                    } else {
                      if (BottomDialogTouchEventInterceptor.this.isBkgTouched) {
                        float f = impl.boxBkg.getY() + param1MotionEvent.getY() - BottomDialogTouchEventInterceptor.this.bkgTouchDownY;
                        if (impl.scrollView.isCanScroll()) {
                          if (f > (impl.boxRoot.getUnsafePlace()).top) {
                            if (impl.scrollView.getScrollDistance() == 0) {
                              if (impl.scrollView instanceof com.kongzue.dialogx.interfaces.ScrollController)
                                impl.scrollView.lockScroll(true); 
                              impl.boxBkg.setY(f);
                            } else {
                              BottomDialogTouchEventInterceptor.access$002(BottomDialogTouchEventInterceptor.this, param1MotionEvent.getY());
                            } 
                          } else {
                            if (impl.scrollView instanceof com.kongzue.dialogx.interfaces.ScrollController)
                              impl.scrollView.lockScroll(false); 
                            impl.boxBkg.setY((impl.boxRoot.getUnsafePlace()).top);
                          } 
                        } else {
                          if (f > (impl.boxRoot.getUnsafePlace()).top) {
                            impl.boxBkg.setY(f);
                            return true;
                          } 
                          impl.boxBkg.setY((impl.boxRoot.getUnsafePlace()).top);
                        } 
                      } 
                      return false;
                    }  
                  BottomDialogTouchEventInterceptor.access$302(BottomDialogTouchEventInterceptor.this, impl.scrollView.getScrollDistance());
                  BottomDialogTouchEventInterceptor.access$102(BottomDialogTouchEventInterceptor.this, false);
                  if (BottomDialogTouchEventInterceptor.this.bkgOldY == (impl.boxRoot.getUnsafePlace()).top) {
                    if (impl.boxBkg.getY() > (impl.boxRoot.getUnsafePlace()).top + impl.bkgEnterAimY + DialogX.touchSlideTriggerThreshold) {
                      impl.preDismiss();
                    } else if (impl.boxBkg.getY() != BottomDialogTouchEventInterceptor.this.bkgOldY) {
                      ObjectAnimator objectAnimator = ObjectAnimator.ofFloat(impl.boxBkg, "y", new float[] { this.val$impl.boxBkg.getY(), this.val$impl.bkgEnterAimY });
                      objectAnimator.setDuration(300L);
                      objectAnimator.start();
                    } 
                  } else if (impl.boxBkg.getY() > BottomDialogTouchEventInterceptor.this.bkgOldY + DialogX.touchSlideTriggerThreshold) {
                    impl.preDismiss();
                  } else if (impl.boxBkg.getY() != BottomDialogTouchEventInterceptor.this.bkgOldY) {
                    ObjectAnimator objectAnimator = ObjectAnimator.ofFloat(impl.boxBkg, "y", new float[] { this.val$impl.boxBkg.getY(), (this.val$impl.boxRoot.getUnsafePlace()).top });
                    objectAnimator.setDuration(300L);
                    objectAnimator.start();
                  } 
                } else {
                  BottomDialogTouchEventInterceptor.access$002(BottomDialogTouchEventInterceptor.this, param1MotionEvent.getY());
                  BottomDialogTouchEventInterceptor.access$102(BottomDialogTouchEventInterceptor.this, true);
                  BottomDialogTouchEventInterceptor.access$202(BottomDialogTouchEventInterceptor.this, impl.boxBkg.getY());
                } 
                return false;
              }
            });
      } else {
        if (impl.scrollView instanceof com.kongzue.dialogx.interfaces.ScrollController)
          impl.scrollView.lockScroll(false); 
        impl.bkg.setOnTouchListener(null);
      }  
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\kongzue\dialog\\util\BottomDialogTouchEventInterceptor.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */