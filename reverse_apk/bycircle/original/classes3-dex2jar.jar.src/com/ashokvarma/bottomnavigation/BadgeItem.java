package com.ashokvarma.bottomnavigation;

import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.TextView;
import androidx.core.view.ViewCompat;
import androidx.core.view.ViewPropertyAnimatorCompat;
import androidx.core.view.ViewPropertyAnimatorListener;
import java.lang.ref.WeakReference;

abstract class BadgeItem<T extends BadgeItem<T>> {
  private int mAnimationDuration = 200;
  
  private int mGravity = 8388661;
  
  private boolean mHideOnSelect;
  
  private boolean mIsHidden = false;
  
  private WeakReference<BadgeTextView> mTextViewRef;
  
  private T setTextView(BadgeTextView paramBadgeTextView) {
    this.mTextViewRef = new WeakReference<>(paramBadgeTextView);
    return getSubInstance();
  }
  
  void bindToBottomTab(BottomNavigationTab paramBottomNavigationTab) {
    paramBottomNavigationTab.badgeView.clearPrevious();
    if (paramBottomNavigationTab.badgeItem != null)
      paramBottomNavigationTab.badgeItem.setTextView(null); 
    paramBottomNavigationTab.setBadgeItem(this);
    setTextView(paramBottomNavigationTab.badgeView);
    bindToBottomTabInternal(paramBottomNavigationTab);
    paramBottomNavigationTab.badgeView.setVisibility(0);
    FrameLayout.LayoutParams layoutParams = (FrameLayout.LayoutParams)paramBottomNavigationTab.badgeView.getLayoutParams();
    layoutParams.gravity = getGravity();
    paramBottomNavigationTab.badgeView.setLayoutParams((ViewGroup.LayoutParams)layoutParams);
    if (isHidden())
      hide(); 
  }
  
  abstract void bindToBottomTabInternal(BottomNavigationTab paramBottomNavigationTab);
  
  int getGravity() {
    return this.mGravity;
  }
  
  abstract T getSubInstance();
  
  WeakReference<BadgeTextView> getTextView() {
    return this.mTextViewRef;
  }
  
  public T hide() {
    return hide(true);
  }
  
  public T hide(boolean paramBoolean) {
    this.mIsHidden = true;
    if (isWeakReferenceValid()) {
      ViewPropertyAnimatorCompat viewPropertyAnimatorCompat;
      TextView textView = (TextView)this.mTextViewRef.get();
      if (paramBoolean) {
        viewPropertyAnimatorCompat = ViewCompat.animate((View)textView);
        viewPropertyAnimatorCompat.cancel();
        viewPropertyAnimatorCompat.setDuration(this.mAnimationDuration);
        viewPropertyAnimatorCompat.scaleX(0.0F).scaleY(0.0F);
        viewPropertyAnimatorCompat.setListener(new ViewPropertyAnimatorListener() {
              final BadgeItem this$0;
              
              public void onAnimationCancel(View param1View) {
                param1View.setVisibility(8);
              }
              
              public void onAnimationEnd(View param1View) {
                param1View.setVisibility(8);
              }
              
              public void onAnimationStart(View param1View) {}
            });
        viewPropertyAnimatorCompat.start();
      } else {
        viewPropertyAnimatorCompat.setVisibility(8);
      } 
    } 
    return getSubInstance();
  }
  
  public boolean isHidden() {
    return this.mIsHidden;
  }
  
  boolean isHideOnSelect() {
    return this.mHideOnSelect;
  }
  
  boolean isWeakReferenceValid() {
    boolean bool;
    WeakReference<BadgeTextView> weakReference = this.mTextViewRef;
    if (weakReference != null && weakReference.get() != null) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  void select() {
    if (this.mHideOnSelect)
      hide(true); 
  }
  
  public T setAnimationDuration(int paramInt) {
    this.mAnimationDuration = paramInt;
    return getSubInstance();
  }
  
  public T setGravity(int paramInt) {
    this.mGravity = paramInt;
    if (isWeakReferenceValid()) {
      TextView textView = (TextView)this.mTextViewRef.get();
      FrameLayout.LayoutParams layoutParams = (FrameLayout.LayoutParams)textView.getLayoutParams();
      layoutParams.gravity = paramInt;
      textView.setLayoutParams((ViewGroup.LayoutParams)layoutParams);
    } 
    return getSubInstance();
  }
  
  public T setHideOnSelect(boolean paramBoolean) {
    this.mHideOnSelect = paramBoolean;
    return getSubInstance();
  }
  
  public T show() {
    return show(true);
  }
  
  public T show(boolean paramBoolean) {
    this.mIsHidden = false;
    if (isWeakReferenceValid()) {
      ViewPropertyAnimatorCompat viewPropertyAnimatorCompat;
      TextView textView = (TextView)this.mTextViewRef.get();
      if (paramBoolean) {
        textView.setScaleX(0.0F);
        textView.setScaleY(0.0F);
        textView.setVisibility(0);
        viewPropertyAnimatorCompat = ViewCompat.animate((View)textView);
        viewPropertyAnimatorCompat.cancel();
        viewPropertyAnimatorCompat.setDuration(this.mAnimationDuration);
        viewPropertyAnimatorCompat.scaleX(1.0F).scaleY(1.0F);
        viewPropertyAnimatorCompat.setListener(null);
        viewPropertyAnimatorCompat.start();
      } else {
        viewPropertyAnimatorCompat.setScaleX(1.0F);
        viewPropertyAnimatorCompat.setScaleY(1.0F);
        viewPropertyAnimatorCompat.setVisibility(0);
      } 
    } 
    return getSubInstance();
  }
  
  public T toggle() {
    return toggle(true);
  }
  
  public T toggle(boolean paramBoolean) {
    return this.mIsHidden ? show(paramBoolean) : hide(paramBoolean);
  }
  
  void unSelect() {
    if (this.mHideOnSelect)
      show(true); 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ashokvarma\bottomnavigation\BadgeItem.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */