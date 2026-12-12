package com.futuremind.recyclerviewfastscroll;

import androidx.recyclerview.widget.RecyclerView;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

public class RecyclerViewScrollListener extends RecyclerView.OnScrollListener {
  List<ScrollerListener> listeners = new ArrayList<>();
  
  int oldScrollState = 0;
  
  private final FastScroller scroller;
  
  public RecyclerViewScrollListener(FastScroller paramFastScroller) {
    this.scroller = paramFastScroller;
  }
  
  public void addScrollerListener(ScrollerListener paramScrollerListener) {
    this.listeners.add(paramScrollerListener);
  }
  
  public void notifyListeners(float paramFloat) {
    Iterator<ScrollerListener> iterator = this.listeners.iterator();
    while (iterator.hasNext())
      ((ScrollerListener)iterator.next()).onScroll(paramFloat); 
  }
  
  public void onScrollStateChanged(RecyclerView paramRecyclerView, int paramInt) {
    super.onScrollStateChanged(paramRecyclerView, paramInt);
    if (paramInt == 0 && this.oldScrollState != 0) {
      this.scroller.getViewProvider().onScrollFinished();
    } else if (paramInt != 0 && this.oldScrollState == 0) {
      this.scroller.getViewProvider().onScrollStarted();
    } 
    this.oldScrollState = paramInt;
  }
  
  public void onScrolled(RecyclerView paramRecyclerView, int paramInt1, int paramInt2) {
    if (this.scroller.shouldUpdateHandlePosition())
      updateHandlePosition(paramRecyclerView); 
  }
  
  void updateHandlePosition(RecyclerView paramRecyclerView) {
    int i;
    int j;
    int k;
    if (this.scroller.isVertical()) {
      i = paramRecyclerView.computeVerticalScrollOffset();
      k = paramRecyclerView.computeVerticalScrollExtent();
      j = paramRecyclerView.computeVerticalScrollRange();
    } else {
      i = paramRecyclerView.computeHorizontalScrollOffset();
      k = paramRecyclerView.computeHorizontalScrollExtent();
      j = paramRecyclerView.computeHorizontalScrollRange();
    } 
    float f = i / (j - k);
    this.scroller.setScrollerPosition(f);
    notifyListeners(f);
  }
  
  public static interface ScrollerListener {
    void onScroll(float param1Float);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\futuremind\recyclerviewfastscroll\RecyclerViewScrollListener.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */