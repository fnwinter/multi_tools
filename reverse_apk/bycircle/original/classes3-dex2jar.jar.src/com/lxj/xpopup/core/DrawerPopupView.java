package com.lxj.xpopup.core;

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
import com.lxj.xpopup.enums.PopupPosition;
import com.lxj.xpopup.enums.PopupStatus;
import com.lxj.xpopup.util.KeyboardUtils;
import com.lxj.xpopup.widget.PopupDrawerLayout;

public abstract class DrawerPopupView extends BasePopupView {
  public ArgbEvaluator argbEvaluator = new ArgbEvaluator();
  
  int currColor = 0;
  
  int defaultColor = 0;
  
  protected FrameLayout drawerContentContainer = (FrameLayout)findViewById(R.id.drawerContentContainer);
  
  protected PopupDrawerLayout drawerLayout = (PopupDrawerLayout)findViewById(R.id.drawerLayout);
  
  float mFraction = 0.0F;
  
  Paint paint = new Paint();
  
  Rect shadowRect;
  
  public DrawerPopupView(Context paramContext) {
    super(paramContext);
  }
  
  protected void addInnerContent() {
    View view = LayoutInflater.from(getContext()).inflate(getImplLayoutId(), (ViewGroup)this.drawerContentContainer, false);
    this.drawerContentContainer.addView(view);
    ViewGroup.LayoutParams layoutParams = view.getLayoutParams();
    if (this.popupInfo != null) {
      layoutParams.height = -1;
      if (getPopupWidth() > 0)
        layoutParams.width = getPopupWidth(); 
      if (getMaxWidth() > 0)
        layoutParams.width = Math.min(layoutParams.width, getMaxWidth()); 
      view.setLayoutParams(layoutParams);
    } 
  }
  
  public void dismiss() {
    if (this.popupInfo == null)
      return; 
    if (this.popupStatus == PopupStatus.Dismissing)
      return; 
    this.popupStatus = PopupStatus.Dismissing;
    if (this.popupInfo.autoOpenSoftInput.booleanValue())
      KeyboardUtils.hideSoftInput((View)this); 
    clearFocus();
    doStatusBarColorTransform(false);
    this.drawerLayout.close();
  }
  
  protected void dispatchDraw(Canvas paramCanvas) {
    super.dispatchDraw(paramCanvas);
    if (this.popupInfo != null && this.popupInfo.hasStatusBarShadow.booleanValue()) {
      if (this.shadowRect == null)
        this.shadowRect = new Rect(0, 0, getMeasuredWidth(), getStatusBarHeight()); 
      this.paint.setColor(((Integer)this.argbEvaluator.evaluate(this.mFraction, Integer.valueOf(this.defaultColor), Integer.valueOf(getStatusBarBgColor()))).intValue());
      paramCanvas.drawRect(this.shadowRect, this.paint);
    } 
  }
  
  protected void doAfterDismiss() {
    if (this.popupInfo != null && this.popupInfo.autoOpenSoftInput.booleanValue())
      KeyboardUtils.hideSoftInput((View)this); 
    this.handler.removeCallbacks(this.doAfterDismissTask);
    this.handler.postDelayed(this.doAfterDismissTask, 0L);
  }
  
  public void doDismissAnimation() {}
  
  protected void doMeasure() {
    super.doMeasure();
    View view = this.drawerContentContainer.getChildAt(0);
    if (view == null)
      return; 
    ViewGroup.LayoutParams layoutParams = view.getLayoutParams();
    if (this.popupInfo != null) {
      layoutParams.height = -1;
      if (getPopupWidth() > 0)
        layoutParams.width = getPopupWidth(); 
      if (getMaxWidth() > 0)
        layoutParams.width = Math.min(layoutParams.width, getMaxWidth()); 
      view.setLayoutParams(layoutParams);
    } 
  }
  
  public void doShowAnimation() {
    this.drawerLayout.open();
    doStatusBarColorTransform(true);
  }
  
  public void doStatusBarColorTransform(boolean paramBoolean) {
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
            final DrawerPopupView this$0;
            
            public void onAnimationUpdate(ValueAnimator param1ValueAnimator) {
              DrawerPopupView.this.currColor = ((Integer)param1ValueAnimator.getAnimatedValue()).intValue();
              DrawerPopupView.this.postInvalidate();
            }
          });
      valueAnimator.setDuration(getAnimationDuration()).start();
    } 
  }
  
  protected final int getInnerLayoutId() {
    return R.layout._xpopup_drawer_popup_view;
  }
  
  protected PopupAnimator getPopupAnimator() {
    return null;
  }
  
  public View getPopupImplView() {
    return this.drawerContentContainer.getChildAt(0);
  }
  
  protected void initPopupContent() {
    PopupPosition popupPosition;
    super.initPopupContent();
    if (this.drawerContentContainer.getChildCount() == 0)
      addInnerContent(); 
    this.drawerLayout.isDismissOnTouchOutside = this.popupInfo.isDismissOnTouchOutside.booleanValue();
    this.drawerLayout.setOnCloseListener(new PopupDrawerLayout.OnCloseListener() {
          final DrawerPopupView this$0;
          
          public void onClose() {
            DrawerPopupView.this.beforeDismiss();
            if (DrawerPopupView.this.popupInfo != null && DrawerPopupView.this.popupInfo.xPopupCallback != null)
              DrawerPopupView.this.popupInfo.xPopupCallback.beforeDismiss(DrawerPopupView.this); 
            DrawerPopupView.this.doAfterDismiss();
          }
          
          public void onDrag(int param1Int, float param1Float, boolean param1Boolean) {
            if (DrawerPopupView.this.popupInfo == null)
              return; 
            if (DrawerPopupView.this.popupInfo.xPopupCallback != null)
              DrawerPopupView.this.popupInfo.xPopupCallback.onDrag(DrawerPopupView.this, param1Int, param1Float, param1Boolean); 
            DrawerPopupView.this.mFraction = param1Float;
            if (DrawerPopupView.this.popupInfo.hasShadowBg.booleanValue())
              DrawerPopupView.this.shadowBgAnimator.applyColorValue(param1Float); 
            DrawerPopupView.this.postInvalidate();
          }
          
          public void onOpen() {}
        });
    getPopupImplView().setTranslationX(this.popupInfo.offsetX);
    getPopupImplView().setTranslationY(this.popupInfo.offsetY);
    PopupDrawerLayout popupDrawerLayout = this.drawerLayout;
    if (this.popupInfo.popupPosition == null) {
      popupPosition = PopupPosition.Left;
    } else {
      popupPosition = this.popupInfo.popupPosition;
    } 
    popupDrawerLayout.setDrawerPosition(popupPosition);
    this.drawerLayout.enableDrag = this.popupInfo.enableDrag;
    this.drawerLayout.getChildAt(0).setOnClickListener(new View.OnClickListener() {
          final DrawerPopupView this$0;
          
          public void onClick(View param1View) {
            if (DrawerPopupView.this.popupInfo != null) {
              if (DrawerPopupView.this.popupInfo.xPopupCallback != null)
                DrawerPopupView.this.popupInfo.xPopupCallback.onClickOutside(DrawerPopupView.this); 
              if (DrawerPopupView.this.popupInfo.isDismissOnTouchOutside.booleanValue())
                DrawerPopupView.this.dismiss(); 
            } 
          }
        });
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\lxj\xpopup\core\DrawerPopupView.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */