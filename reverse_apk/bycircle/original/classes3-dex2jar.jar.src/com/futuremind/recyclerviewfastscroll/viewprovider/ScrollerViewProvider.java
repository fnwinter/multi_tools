package com.futuremind.recyclerviewfastscroll.viewprovider;

import android.content.Context;
import android.view.View;
import android.view.ViewGroup;
import android.widget.TextView;
import com.futuremind.recyclerviewfastscroll.FastScroller;

public abstract class ScrollerViewProvider {
  private ViewBehavior bubbleBehavior;
  
  private ViewBehavior handleBehavior;
  
  private FastScroller scroller;
  
  protected ViewBehavior getBubbleBehavior() {
    if (this.bubbleBehavior == null)
      this.bubbleBehavior = provideBubbleBehavior(); 
    return this.bubbleBehavior;
  }
  
  public abstract int getBubbleOffset();
  
  protected Context getContext() {
    return this.scroller.getContext();
  }
  
  protected ViewBehavior getHandleBehavior() {
    if (this.handleBehavior == null)
      this.handleBehavior = provideHandleBehavior(); 
    return this.handleBehavior;
  }
  
  protected FastScroller getScroller() {
    return this.scroller;
  }
  
  public void onHandleGrabbed() {
    if (getHandleBehavior() != null)
      getHandleBehavior().onHandleGrabbed(); 
    if (getBubbleBehavior() != null)
      getBubbleBehavior().onHandleGrabbed(); 
  }
  
  public void onHandleReleased() {
    if (getHandleBehavior() != null)
      getHandleBehavior().onHandleReleased(); 
    if (getBubbleBehavior() != null)
      getBubbleBehavior().onHandleReleased(); 
  }
  
  public void onScrollFinished() {
    if (getHandleBehavior() != null)
      getHandleBehavior().onScrollFinished(); 
    if (getBubbleBehavior() != null)
      getBubbleBehavior().onScrollFinished(); 
  }
  
  public void onScrollStarted() {
    if (getHandleBehavior() != null)
      getHandleBehavior().onScrollStarted(); 
    if (getBubbleBehavior() != null)
      getBubbleBehavior().onScrollStarted(); 
  }
  
  protected abstract ViewBehavior provideBubbleBehavior();
  
  public abstract TextView provideBubbleTextView();
  
  public abstract View provideBubbleView(ViewGroup paramViewGroup);
  
  protected abstract ViewBehavior provideHandleBehavior();
  
  public abstract View provideHandleView(ViewGroup paramViewGroup);
  
  public void setFastScroller(FastScroller paramFastScroller) {
    this.scroller = paramFastScroller;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\futuremind\recyclerviewfastscroll\viewprovider\ScrollerViewProvider.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */