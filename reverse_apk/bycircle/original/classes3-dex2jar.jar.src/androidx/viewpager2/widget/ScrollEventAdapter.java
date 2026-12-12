package androidx.viewpager2.widget;

import android.view.View;
import android.view.ViewGroup;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import java.util.Locale;

final class ScrollEventAdapter extends RecyclerView.OnScrollListener {
  private static final int NO_POSITION = -1;
  
  private static final int STATE_IDLE = 0;
  
  private static final int STATE_IN_PROGRESS_FAKE_DRAG = 4;
  
  private static final int STATE_IN_PROGRESS_IMMEDIATE_SCROLL = 3;
  
  private static final int STATE_IN_PROGRESS_MANUAL_DRAG = 1;
  
  private static final int STATE_IN_PROGRESS_SMOOTH_SCROLL = 2;
  
  private int mAdapterState;
  
  private ViewPager2.OnPageChangeCallback mCallback;
  
  private boolean mDataSetChangeHappened;
  
  private boolean mDispatchSelected;
  
  private int mDragStartPosition;
  
  private boolean mFakeDragging;
  
  private final LinearLayoutManager mLayoutManager;
  
  private final RecyclerView mRecyclerView;
  
  private boolean mScrollHappened;
  
  private int mScrollState;
  
  private ScrollEventValues mScrollValues;
  
  private int mTarget;
  
  private final ViewPager2 mViewPager;
  
  ScrollEventAdapter(ViewPager2 paramViewPager2) {
    this.mViewPager = paramViewPager2;
    RecyclerView recyclerView = paramViewPager2.mRecyclerView;
    this.mRecyclerView = recyclerView;
    this.mLayoutManager = (LinearLayoutManager)recyclerView.getLayoutManager();
    this.mScrollValues = new ScrollEventValues();
    resetState();
  }
  
  private void dispatchScrolled(int paramInt1, float paramFloat, int paramInt2) {
    ViewPager2.OnPageChangeCallback onPageChangeCallback = this.mCallback;
    if (onPageChangeCallback != null)
      onPageChangeCallback.onPageScrolled(paramInt1, paramFloat, paramInt2); 
  }
  
  private void dispatchSelected(int paramInt) {
    ViewPager2.OnPageChangeCallback onPageChangeCallback = this.mCallback;
    if (onPageChangeCallback != null)
      onPageChangeCallback.onPageSelected(paramInt); 
  }
  
  private void dispatchStateChanged(int paramInt) {
    if (this.mAdapterState == 3 && this.mScrollState == 0)
      return; 
    if (this.mScrollState == paramInt)
      return; 
    this.mScrollState = paramInt;
    ViewPager2.OnPageChangeCallback onPageChangeCallback = this.mCallback;
    if (onPageChangeCallback != null)
      onPageChangeCallback.onPageScrollStateChanged(paramInt); 
  }
  
  private int getPosition() {
    return this.mLayoutManager.findFirstVisibleItemPosition();
  }
  
  private boolean isInAnyDraggingState() {
    int i = this.mAdapterState;
    boolean bool2 = true;
    boolean bool1 = bool2;
    if (i != 1)
      if (i == 4) {
        bool1 = bool2;
      } else {
        bool1 = false;
      }  
    return bool1;
  }
  
  private void resetState() {
    this.mAdapterState = 0;
    this.mScrollState = 0;
    this.mScrollValues.reset();
    this.mDragStartPosition = -1;
    this.mTarget = -1;
    this.mDispatchSelected = false;
    this.mScrollHappened = false;
    this.mFakeDragging = false;
    this.mDataSetChangeHappened = false;
  }
  
  private void startDrag(boolean paramBoolean) {
    this.mFakeDragging = paramBoolean;
    if (paramBoolean) {
      i = 4;
    } else {
      i = 1;
    } 
    this.mAdapterState = i;
    int i = this.mTarget;
    if (i != -1) {
      this.mDragStartPosition = i;
      this.mTarget = -1;
    } else if (this.mDragStartPosition == -1) {
      this.mDragStartPosition = getPosition();
    } 
    dispatchStateChanged(1);
  }
  
  private void updateScrollEventValues() {
    float f;
    ScrollEventValues scrollEventValues = this.mScrollValues;
    scrollEventValues.mPosition = this.mLayoutManager.findFirstVisibleItemPosition();
    if (scrollEventValues.mPosition == -1) {
      scrollEventValues.reset();
      return;
    } 
    View view = this.mLayoutManager.findViewByPosition(scrollEventValues.mPosition);
    if (view == null) {
      scrollEventValues.reset();
      return;
    } 
    int i3 = this.mLayoutManager.getLeftDecorationWidth(view);
    int i2 = this.mLayoutManager.getRightDecorationWidth(view);
    int i1 = this.mLayoutManager.getTopDecorationHeight(view);
    int n = this.mLayoutManager.getBottomDecorationHeight(view);
    ViewGroup.LayoutParams layoutParams = view.getLayoutParams();
    int k = i3;
    int j = i2;
    int i = i1;
    int m = n;
    if (layoutParams instanceof ViewGroup.MarginLayoutParams) {
      ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams)layoutParams;
      k = i3 + marginLayoutParams.leftMargin;
      j = i2 + marginLayoutParams.rightMargin;
      i = i1 + marginLayoutParams.topMargin;
      m = n + marginLayoutParams.bottomMargin;
    } 
    m = view.getHeight() + i + m;
    n = view.getWidth();
    if (this.mLayoutManager.getOrientation() == 0) {
      m = view.getLeft() - k - this.mRecyclerView.getPaddingLeft();
      i = m;
      if (this.mViewPager.isRtl())
        i = -m; 
      k = n + k + j;
      j = i;
      i = k;
    } else {
      j = view.getTop() - i - this.mRecyclerView.getPaddingTop();
      i = m;
    } 
    scrollEventValues.mOffsetPx = -j;
    if (scrollEventValues.mOffsetPx < 0) {
      if ((new AnimateLayoutChangeDetector(this.mLayoutManager)).mayHaveInterferingAnimations())
        throw new IllegalStateException("Page(s) contain a ViewGroup with a LayoutTransition (or animateLayoutChanges=\"true\"), which interferes with the scrolling animation. Make sure to call getLayoutTransition().setAnimateParentHierarchy(false) on all ViewGroups with a LayoutTransition before an animation is started."); 
      throw new IllegalStateException(String.format(Locale.US, "Page can only be offset by a positive amount, not by %d", new Object[] { Integer.valueOf(scrollEventValues.mOffsetPx) }));
    } 
    if (i == 0) {
      f = 0.0F;
    } else {
      f = scrollEventValues.mOffsetPx / i;
    } 
    scrollEventValues.mOffset = f;
  }
  
  double getRelativeScrollPosition() {
    updateScrollEventValues();
    return this.mScrollValues.mPosition + this.mScrollValues.mOffset;
  }
  
  int getScrollState() {
    return this.mScrollState;
  }
  
  boolean isDragging() {
    int i = this.mScrollState;
    boolean bool = true;
    if (i != 1)
      bool = false; 
    return bool;
  }
  
  boolean isFakeDragging() {
    return this.mFakeDragging;
  }
  
  boolean isIdle() {
    boolean bool;
    if (this.mScrollState == 0) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  void notifyBeginFakeDrag() {
    this.mAdapterState = 4;
    startDrag(true);
  }
  
  void notifyDataSetChangeHappened() {
    this.mDataSetChangeHappened = true;
  }
  
  void notifyEndFakeDrag() {
    if (isDragging() && !this.mFakeDragging)
      return; 
    this.mFakeDragging = false;
    updateScrollEventValues();
    if (this.mScrollValues.mOffsetPx == 0) {
      if (this.mScrollValues.mPosition != this.mDragStartPosition)
        dispatchSelected(this.mScrollValues.mPosition); 
      dispatchStateChanged(0);
      resetState();
    } else {
      dispatchStateChanged(2);
    } 
  }
  
  void notifyProgrammaticScroll(int paramInt, boolean paramBoolean) {
    if (paramBoolean) {
      b = 2;
    } else {
      b = 3;
    } 
    this.mAdapterState = b;
    byte b = 0;
    this.mFakeDragging = false;
    if (this.mTarget != paramInt)
      b = 1; 
    this.mTarget = paramInt;
    dispatchStateChanged(2);
    if (b != 0)
      dispatchSelected(paramInt); 
  }
  
  public void onScrollStateChanged(RecyclerView paramRecyclerView, int paramInt) {
    // Byte code:
    //   0: aload_0
    //   1: getfield mAdapterState : I
    //   4: iconst_1
    //   5: if_icmpne -> 16
    //   8: aload_0
    //   9: getfield mScrollState : I
    //   12: iconst_1
    //   13: if_icmpeq -> 27
    //   16: iload_2
    //   17: iconst_1
    //   18: if_icmpne -> 27
    //   21: aload_0
    //   22: iconst_0
    //   23: invokespecial startDrag : (Z)V
    //   26: return
    //   27: aload_0
    //   28: invokespecial isInAnyDraggingState : ()Z
    //   31: ifeq -> 57
    //   34: iload_2
    //   35: iconst_2
    //   36: if_icmpne -> 57
    //   39: aload_0
    //   40: getfield mScrollHappened : Z
    //   43: ifeq -> 56
    //   46: aload_0
    //   47: iconst_2
    //   48: invokespecial dispatchStateChanged : (I)V
    //   51: aload_0
    //   52: iconst_1
    //   53: putfield mDispatchSelected : Z
    //   56: return
    //   57: aload_0
    //   58: invokespecial isInAnyDraggingState : ()Z
    //   61: ifeq -> 150
    //   64: iload_2
    //   65: ifne -> 150
    //   68: aload_0
    //   69: invokespecial updateScrollEventValues : ()V
    //   72: aload_0
    //   73: getfield mScrollHappened : Z
    //   76: ifne -> 106
    //   79: aload_0
    //   80: getfield mScrollValues : Landroidx/viewpager2/widget/ScrollEventAdapter$ScrollEventValues;
    //   83: getfield mPosition : I
    //   86: iconst_m1
    //   87: if_icmpeq -> 141
    //   90: aload_0
    //   91: aload_0
    //   92: getfield mScrollValues : Landroidx/viewpager2/widget/ScrollEventAdapter$ScrollEventValues;
    //   95: getfield mPosition : I
    //   98: fconst_0
    //   99: iconst_0
    //   100: invokespecial dispatchScrolled : (IFI)V
    //   103: goto -> 141
    //   106: aload_0
    //   107: getfield mScrollValues : Landroidx/viewpager2/widget/ScrollEventAdapter$ScrollEventValues;
    //   110: getfield mOffsetPx : I
    //   113: ifne -> 150
    //   116: aload_0
    //   117: getfield mDragStartPosition : I
    //   120: aload_0
    //   121: getfield mScrollValues : Landroidx/viewpager2/widget/ScrollEventAdapter$ScrollEventValues;
    //   124: getfield mPosition : I
    //   127: if_icmpeq -> 141
    //   130: aload_0
    //   131: aload_0
    //   132: getfield mScrollValues : Landroidx/viewpager2/widget/ScrollEventAdapter$ScrollEventValues;
    //   135: getfield mPosition : I
    //   138: invokespecial dispatchSelected : (I)V
    //   141: aload_0
    //   142: iconst_0
    //   143: invokespecial dispatchStateChanged : (I)V
    //   146: aload_0
    //   147: invokespecial resetState : ()V
    //   150: aload_0
    //   151: getfield mAdapterState : I
    //   154: iconst_2
    //   155: if_icmpne -> 235
    //   158: iload_2
    //   159: ifne -> 235
    //   162: aload_0
    //   163: getfield mDataSetChangeHappened : Z
    //   166: ifeq -> 235
    //   169: aload_0
    //   170: invokespecial updateScrollEventValues : ()V
    //   173: aload_0
    //   174: getfield mScrollValues : Landroidx/viewpager2/widget/ScrollEventAdapter$ScrollEventValues;
    //   177: getfield mOffsetPx : I
    //   180: ifne -> 235
    //   183: aload_0
    //   184: getfield mTarget : I
    //   187: aload_0
    //   188: getfield mScrollValues : Landroidx/viewpager2/widget/ScrollEventAdapter$ScrollEventValues;
    //   191: getfield mPosition : I
    //   194: if_icmpeq -> 226
    //   197: aload_0
    //   198: getfield mScrollValues : Landroidx/viewpager2/widget/ScrollEventAdapter$ScrollEventValues;
    //   201: getfield mPosition : I
    //   204: iconst_m1
    //   205: if_icmpne -> 213
    //   208: iconst_0
    //   209: istore_2
    //   210: goto -> 221
    //   213: aload_0
    //   214: getfield mScrollValues : Landroidx/viewpager2/widget/ScrollEventAdapter$ScrollEventValues;
    //   217: getfield mPosition : I
    //   220: istore_2
    //   221: aload_0
    //   222: iload_2
    //   223: invokespecial dispatchSelected : (I)V
    //   226: aload_0
    //   227: iconst_0
    //   228: invokespecial dispatchStateChanged : (I)V
    //   231: aload_0
    //   232: invokespecial resetState : ()V
    //   235: return
  }
  
  public void onScrolled(RecyclerView paramRecyclerView, int paramInt1, int paramInt2) {
    // Byte code:
    //   0: aload_0
    //   1: iconst_1
    //   2: putfield mScrollHappened : Z
    //   5: aload_0
    //   6: invokespecial updateScrollEventValues : ()V
    //   9: aload_0
    //   10: getfield mDispatchSelected : Z
    //   13: ifeq -> 106
    //   16: aload_0
    //   17: iconst_0
    //   18: putfield mDispatchSelected : Z
    //   21: iload_3
    //   22: ifgt -> 54
    //   25: iload_3
    //   26: ifne -> 77
    //   29: iload_2
    //   30: ifge -> 39
    //   33: iconst_1
    //   34: istore #4
    //   36: goto -> 42
    //   39: iconst_0
    //   40: istore #4
    //   42: iload #4
    //   44: aload_0
    //   45: getfield mViewPager : Landroidx/viewpager2/widget/ViewPager2;
    //   48: invokevirtual isRtl : ()Z
    //   51: if_icmpne -> 77
    //   54: aload_0
    //   55: getfield mScrollValues : Landroidx/viewpager2/widget/ScrollEventAdapter$ScrollEventValues;
    //   58: getfield mOffsetPx : I
    //   61: ifeq -> 77
    //   64: aload_0
    //   65: getfield mScrollValues : Landroidx/viewpager2/widget/ScrollEventAdapter$ScrollEventValues;
    //   68: getfield mPosition : I
    //   71: iconst_1
    //   72: iadd
    //   73: istore_2
    //   74: goto -> 85
    //   77: aload_0
    //   78: getfield mScrollValues : Landroidx/viewpager2/widget/ScrollEventAdapter$ScrollEventValues;
    //   81: getfield mPosition : I
    //   84: istore_2
    //   85: aload_0
    //   86: iload_2
    //   87: putfield mTarget : I
    //   90: aload_0
    //   91: getfield mDragStartPosition : I
    //   94: iload_2
    //   95: if_icmpeq -> 135
    //   98: aload_0
    //   99: iload_2
    //   100: invokespecial dispatchSelected : (I)V
    //   103: goto -> 135
    //   106: aload_0
    //   107: getfield mAdapterState : I
    //   110: ifne -> 135
    //   113: aload_0
    //   114: getfield mScrollValues : Landroidx/viewpager2/widget/ScrollEventAdapter$ScrollEventValues;
    //   117: getfield mPosition : I
    //   120: istore_3
    //   121: iload_3
    //   122: istore_2
    //   123: iload_3
    //   124: iconst_m1
    //   125: if_icmpne -> 130
    //   128: iconst_0
    //   129: istore_2
    //   130: aload_0
    //   131: iload_2
    //   132: invokespecial dispatchSelected : (I)V
    //   135: aload_0
    //   136: getfield mScrollValues : Landroidx/viewpager2/widget/ScrollEventAdapter$ScrollEventValues;
    //   139: getfield mPosition : I
    //   142: iconst_m1
    //   143: if_icmpne -> 151
    //   146: iconst_0
    //   147: istore_2
    //   148: goto -> 159
    //   151: aload_0
    //   152: getfield mScrollValues : Landroidx/viewpager2/widget/ScrollEventAdapter$ScrollEventValues;
    //   155: getfield mPosition : I
    //   158: istore_2
    //   159: aload_0
    //   160: iload_2
    //   161: aload_0
    //   162: getfield mScrollValues : Landroidx/viewpager2/widget/ScrollEventAdapter$ScrollEventValues;
    //   165: getfield mOffset : F
    //   168: aload_0
    //   169: getfield mScrollValues : Landroidx/viewpager2/widget/ScrollEventAdapter$ScrollEventValues;
    //   172: getfield mOffsetPx : I
    //   175: invokespecial dispatchScrolled : (IFI)V
    //   178: aload_0
    //   179: getfield mScrollValues : Landroidx/viewpager2/widget/ScrollEventAdapter$ScrollEventValues;
    //   182: getfield mPosition : I
    //   185: istore_3
    //   186: aload_0
    //   187: getfield mTarget : I
    //   190: istore_2
    //   191: iload_3
    //   192: iload_2
    //   193: if_icmpeq -> 201
    //   196: iload_2
    //   197: iconst_m1
    //   198: if_icmpne -> 228
    //   201: aload_0
    //   202: getfield mScrollValues : Landroidx/viewpager2/widget/ScrollEventAdapter$ScrollEventValues;
    //   205: getfield mOffsetPx : I
    //   208: ifne -> 228
    //   211: aload_0
    //   212: getfield mScrollState : I
    //   215: iconst_1
    //   216: if_icmpeq -> 228
    //   219: aload_0
    //   220: iconst_0
    //   221: invokespecial dispatchStateChanged : (I)V
    //   224: aload_0
    //   225: invokespecial resetState : ()V
    //   228: return
  }
  
  void setOnPageChangeCallback(ViewPager2.OnPageChangeCallback paramOnPageChangeCallback) {
    this.mCallback = paramOnPageChangeCallback;
  }
  
  private static final class ScrollEventValues {
    float mOffset;
    
    int mOffsetPx;
    
    int mPosition;
    
    void reset() {
      this.mPosition = -1;
      this.mOffset = 0.0F;
      this.mOffsetPx = 0;
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\androidx\viewpager2\widget\ScrollEventAdapter.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */