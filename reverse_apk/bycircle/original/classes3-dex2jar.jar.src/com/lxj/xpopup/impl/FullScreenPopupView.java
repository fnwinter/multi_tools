package com.lxj.xpopup.impl;

import android.animation.ArgbEvaluator;
import android.animation.TypeEvaluator;
import android.animation.ValueAnimator;
import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Rect;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import com.lxj.xpopup.R;
import com.lxj.xpopup.animator.PopupAnimator;
import com.lxj.xpopup.animator.TranslateAnimator;
import com.lxj.xpopup.core.BasePopupView;
import com.lxj.xpopup.enums.PopupAnimation;

public class FullScreenPopupView extends BasePopupView {
  public ArgbEvaluator argbEvaluator = new ArgbEvaluator();
  
  protected View contentView;
  
  int currColor = 0;
  
  protected FrameLayout fullPopupContainer = (FrameLayout)findViewById(R.id.fullPopupContainer);
  
  private Paint paint = new Paint();
  
  protected Rect shadowRect;
  
  private TranslateAnimator translateAnimator;
  
  public FullScreenPopupView(Context paramContext) {
    super(paramContext);
  }
  
  private void doStatusBarColorTransform(boolean paramBoolean) {
    if (this.popupInfo != null && this.popupInfo.hasStatusBarShadow.booleanValue()) {
      int i;
      ArgbEvaluator argbEvaluator = this.argbEvaluator;
      int j = 0;
      if (paramBoolean) {
        i = 0;
      } else {
        i = getStatusBarBgColor();
      } 
      if (paramBoolean)
        j = getStatusBarBgColor(); 
      ValueAnimator valueAnimator = ValueAnimator.ofObject((TypeEvaluator)argbEvaluator, new Object[] { Integer.valueOf(i), Integer.valueOf(j) });
      valueAnimator.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
            final FullScreenPopupView this$0;
            
            public void onAnimationUpdate(ValueAnimator param1ValueAnimator) {
              FullScreenPopupView.this.currColor = ((Integer)param1ValueAnimator.getAnimatedValue()).intValue();
              FullScreenPopupView.this.postInvalidate();
            }
          });
      valueAnimator.setDuration(getAnimationDuration()).start();
    } 
  }
  
  protected void addInnerContent() {
    View view = LayoutInflater.from(getContext()).inflate(getImplLayoutId(), (ViewGroup)this.fullPopupContainer, false);
    this.contentView = view;
    this.fullPopupContainer.addView(view);
  }
  
  protected void dispatchDraw(Canvas paramCanvas) {
    super.dispatchDraw(paramCanvas);
    if (this.popupInfo != null && this.popupInfo.hasStatusBarShadow.booleanValue()) {
      this.paint.setColor(this.currColor);
      Rect rect = new Rect(0, 0, getMeasuredWidth(), getStatusBarHeight());
      this.shadowRect = rect;
      paramCanvas.drawRect(rect, this.paint);
    } 
  }
  
  protected void doDismissAnimation() {
    super.doDismissAnimation();
    doStatusBarColorTransform(false);
  }
  
  protected void doShowAnimation() {
    super.doShowAnimation();
    doStatusBarColorTransform(true);
  }
  
  protected int getInnerLayoutId() {
    return R.layout._xpopup_fullscreen_popup_view;
  }
  
  protected PopupAnimator getPopupAnimator() {
    if (this.translateAnimator == null)
      this.translateAnimator = new TranslateAnimator(getPopupContentView(), getAnimationDuration(), PopupAnimation.TranslateFromBottom); 
    return (PopupAnimator)this.translateAnimator;
  }
  
  protected void initPopupContent() {
    super.initPopupContent();
    if (this.fullPopupContainer.getChildCount() == 0)
      addInnerContent(); 
    getPopupContentView().setTranslationX(this.popupInfo.offsetX);
    getPopupContentView().setTranslationY(this.popupInfo.offsetY);
  }
  
  protected void onDetachedFromWindow() {
    if (this.popupInfo != null && this.translateAnimator != null) {
      getPopupContentView().setTranslationX(this.translateAnimator.startTranslationX);
      getPopupContentView().setTranslationY(this.translateAnimator.startTranslationY);
      this.translateAnimator.hasInit = true;
    } 
    super.onDetachedFromWindow();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\lxj\xpopup\impl\FullScreenPopupView.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */