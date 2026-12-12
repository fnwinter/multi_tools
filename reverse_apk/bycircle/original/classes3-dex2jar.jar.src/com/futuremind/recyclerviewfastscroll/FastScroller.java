package com.futuremind.recyclerviewfastscroll;

import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.drawable.Drawable;
import android.util.AttributeSet;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.core.graphics.drawable.DrawableCompat;
import androidx.core.widget.TextViewCompat;
import androidx.recyclerview.widget.RecyclerView;
import com.futuremind.recyclerviewfastscroll.viewprovider.ScrollerViewProvider;
import com.hbb20.R;

public class FastScroller extends LinearLayout {
  private static final int STYLE_NONE = -1;
  
  private View bubble;
  
  private int bubbleColor;
  
  private int bubbleOffset;
  
  private int bubbleTextAppearance;
  
  private TextView bubbleTextView;
  
  private View handle;
  
  private int handleColor;
  
  private boolean manuallyChangingPosition;
  
  private int maxVisibility;
  
  private RecyclerView recyclerView;
  
  private final RecyclerViewScrollListener scrollListener = new RecyclerViewScrollListener(this);
  
  private int scrollerOrientation;
  
  private SectionTitleProvider titleProvider;
  
  private ScrollerViewProvider viewProvider;
  
  public FastScroller(Context paramContext) {
    this(paramContext, (AttributeSet)null);
  }
  
  public FastScroller(Context paramContext, AttributeSet paramAttributeSet) {
    this(paramContext, paramAttributeSet, 0);
  }
  
  public FastScroller(Context paramContext, AttributeSet paramAttributeSet, int paramInt) {
    super(paramContext, paramAttributeSet, paramInt);
    setClipChildren(false);
    TypedArray typedArray = paramContext.obtainStyledAttributes(paramAttributeSet, R.styleable.fastscroll__fastScroller, R.attr.fastscroll__style, 0);
    try {
      this.bubbleColor = typedArray.getColor(R.styleable.fastscroll__fastScroller_fastscroll__bubbleColor, -1);
      this.handleColor = typedArray.getColor(R.styleable.fastscroll__fastScroller_fastscroll__handleColor, -1);
      this.bubbleTextAppearance = typedArray.getResourceId(R.styleable.fastscroll__fastScroller_fastscroll__bubbleTextAppearance, -1);
      typedArray.recycle();
      this.maxVisibility = getVisibility();
      return;
    } finally {
      typedArray.recycle();
    } 
  }
  
  private void applyStyling() {
    int i = this.bubbleColor;
    if (i != -1)
      setBackgroundTint((View)this.bubbleTextView, i); 
    i = this.handleColor;
    if (i != -1)
      setBackgroundTint(this.handle, i); 
    i = this.bubbleTextAppearance;
    if (i != -1)
      TextViewCompat.setTextAppearance(this.bubbleTextView, i); 
  }
  
  private float getRelativeTouchPosition(MotionEvent paramMotionEvent) {
    if (isVertical()) {
      float f1 = paramMotionEvent.getRawY() - Utils.getViewRawY(this.handle);
      int k = getHeight();
      int m = this.handle.getHeight();
      return f1 / (k - m);
    } 
    float f = paramMotionEvent.getRawX() - Utils.getViewRawX(this.handle);
    int i = getWidth();
    int j = this.handle.getWidth();
    return f / (i - j);
  }
  
  private void initHandleMovement() {
    this.handle.setOnTouchListener(new View.OnTouchListener() {
          final FastScroller this$0;
          
          public boolean onTouch(View param1View, MotionEvent param1MotionEvent) {
            FastScroller.this.requestDisallowInterceptTouchEvent(true);
            if (param1MotionEvent.getAction() == 0 || param1MotionEvent.getAction() == 2) {
              if (FastScroller.this.titleProvider != null && param1MotionEvent.getAction() == 0)
                FastScroller.this.viewProvider.onHandleGrabbed(); 
              FastScroller.access$302(FastScroller.this, true);
              float f = FastScroller.this.getRelativeTouchPosition(param1MotionEvent);
              FastScroller.this.setScrollerPosition(f);
              FastScroller.this.setRecyclerViewPosition(f);
              return true;
            } 
            if (param1MotionEvent.getAction() == 1) {
              FastScroller.access$302(FastScroller.this, false);
              if (FastScroller.this.titleProvider != null)
                FastScroller.this.viewProvider.onHandleReleased(); 
              return true;
            } 
            return false;
          }
        });
  }
  
  private void invalidateVisibility() {
    if (this.recyclerView.getAdapter() == null || this.recyclerView.getAdapter().getItemCount() == 0 || this.recyclerView.getChildAt(0) == null || isRecyclerViewNotScrollable() || this.maxVisibility != 0) {
      super.setVisibility(4);
      return;
    } 
    super.setVisibility(0);
  }
  
  private boolean isRecyclerViewNotScrollable() {
    boolean bool = isVertical();
    boolean bool2 = true;
    boolean bool1 = true;
    if (bool) {
      if (this.recyclerView.getChildAt(0).getHeight() * this.recyclerView.getAdapter().getItemCount() > this.recyclerView.getHeight())
        bool1 = false; 
      return bool1;
    } 
    if (this.recyclerView.getChildAt(0).getWidth() * this.recyclerView.getAdapter().getItemCount() <= this.recyclerView.getWidth()) {
      bool1 = bool2;
    } else {
      bool1 = false;
    } 
    return bool1;
  }
  
  private void setBackgroundTint(View paramView, int paramInt) {
    Drawable drawable = DrawableCompat.wrap(paramView.getBackground());
    if (drawable == null)
      return; 
    DrawableCompat.setTint(drawable.mutate(), paramInt);
    Utils.setBackground(paramView, drawable);
  }
  
  private void setRecyclerViewPosition(float paramFloat) {
    RecyclerView recyclerView = this.recyclerView;
    if (recyclerView == null)
      return; 
    int i = recyclerView.getAdapter().getItemCount();
    i = (int)Utils.getValueInRange(0.0F, (i - 1), (int)(paramFloat * i));
    this.recyclerView.scrollToPosition(i);
    SectionTitleProvider sectionTitleProvider = this.titleProvider;
    if (sectionTitleProvider != null) {
      TextView textView = this.bubbleTextView;
      if (textView != null)
        textView.setText(sectionTitleProvider.getSectionTitle(i)); 
    } 
  }
  
  public void addScrollerListener(RecyclerViewScrollListener.ScrollerListener paramScrollerListener) {
    this.scrollListener.addScrollerListener(paramScrollerListener);
  }
  
  ScrollerViewProvider getViewProvider() {
    return this.viewProvider;
  }
  
  public boolean isVertical() {
    int i = this.scrollerOrientation;
    boolean bool = true;
    if (i != 1)
      bool = false; 
    return bool;
  }
  
  protected void onLayout(boolean paramBoolean, int paramInt1, int paramInt2, int paramInt3, int paramInt4) {
    super.onLayout(paramBoolean, paramInt1, paramInt2, paramInt3, paramInt4);
    initHandleMovement();
    this.bubbleOffset = this.viewProvider.getBubbleOffset();
    applyStyling();
    if (!isInEditMode())
      this.scrollListener.updateHandlePosition(this.recyclerView); 
  }
  
  public void setBubbleColor(int paramInt) {
    this.bubbleColor = paramInt;
    invalidate();
  }
  
  public void setBubbleTextAppearance(int paramInt) {
    this.bubbleTextAppearance = paramInt;
    invalidate();
  }
  
  public void setHandleColor(int paramInt) {
    this.handleColor = paramInt;
    invalidate();
  }
  
  public void setOrientation(int paramInt) {
    this.scrollerOrientation = paramInt;
    if (paramInt == 0) {
      paramInt = 1;
    } else {
      paramInt = 0;
    } 
    super.setOrientation(paramInt);
  }
  
  public void setRecyclerView(RecyclerView paramRecyclerView) {
    this.recyclerView = paramRecyclerView;
    if (paramRecyclerView.getAdapter() instanceof SectionTitleProvider)
      this.titleProvider = (SectionTitleProvider)paramRecyclerView.getAdapter(); 
    paramRecyclerView.addOnScrollListener(this.scrollListener);
    invalidateVisibility();
    paramRecyclerView.setOnHierarchyChangeListener(new ViewGroup.OnHierarchyChangeListener() {
          final FastScroller this$0;
          
          public void onChildViewAdded(View param1View1, View param1View2) {
            FastScroller.this.invalidateVisibility();
          }
          
          public void onChildViewRemoved(View param1View1, View param1View2) {
            FastScroller.this.invalidateVisibility();
          }
        });
  }
  
  void setScrollerPosition(float paramFloat) {
    if (isVertical()) {
      this.bubble.setY(Utils.getValueInRange(0.0F, (getHeight() - this.bubble.getHeight()), (getHeight() - this.handle.getHeight()) * paramFloat + this.bubbleOffset));
      this.handle.setY(Utils.getValueInRange(0.0F, (getHeight() - this.handle.getHeight()), paramFloat * (getHeight() - this.handle.getHeight())));
    } else {
      this.bubble.setX(Utils.getValueInRange(0.0F, (getWidth() - this.bubble.getWidth()), (getWidth() - this.handle.getWidth()) * paramFloat + this.bubbleOffset));
      this.handle.setX(Utils.getValueInRange(0.0F, (getWidth() - this.handle.getWidth()), paramFloat * (getWidth() - this.handle.getWidth())));
    } 
  }
  
  public void setViewProvider(ScrollerViewProvider paramScrollerViewProvider) {
    removeAllViews();
    this.viewProvider = paramScrollerViewProvider;
    paramScrollerViewProvider.setFastScroller(this);
    this.bubble = paramScrollerViewProvider.provideBubbleView((ViewGroup)this);
    this.handle = paramScrollerViewProvider.provideHandleView((ViewGroup)this);
    this.bubbleTextView = paramScrollerViewProvider.provideBubbleTextView();
    addView(this.bubble);
    addView(this.handle);
  }
  
  public void setVisibility(int paramInt) {
    this.maxVisibility = paramInt;
    invalidateVisibility();
  }
  
  boolean shouldUpdateHandlePosition() {
    boolean bool;
    if (this.handle != null && !this.manuallyChangingPosition && this.recyclerView.getChildCount() > 0) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\futuremind\recyclerviewfastscroll\FastScroller.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */