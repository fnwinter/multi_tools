package com.ltwoo.estep.view;

import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.Rect;
import android.util.AttributeSet;
import android.util.DisplayMetrics;
import android.view.GestureDetector;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import androidx.core.view.GestureDetectorCompat;
import androidx.core.view.ViewCompat;
import androidx.customview.widget.ViewDragHelper;
import com.ltwoo.estep.R;

public class SwipeRevealLayout extends ViewGroup {
  private static final int DEFAULT_MIN_DIST_REQUEST_DISALLOW_PARENT = 1;
  
  private static final int DEFAULT_MIN_FLING_VELOCITY = 300;
  
  public static final int DRAG_EDGE_BOTTOM = 8;
  
  public static final int DRAG_EDGE_LEFT = 1;
  
  public static final int DRAG_EDGE_RIGHT = 2;
  
  public static final int DRAG_EDGE_TOP = 4;
  
  public static final int MODE_NORMAL = 0;
  
  public static final int MODE_SAME_LEVEL = 1;
  
  protected static final int STATE_CLOSE = 0;
  
  protected static final int STATE_CLOSING = 1;
  
  protected static final int STATE_DRAGGING = 4;
  
  protected static final int STATE_OPEN = 2;
  
  protected static final int STATE_OPENING = 3;
  
  private volatile boolean mAborted = false;
  
  private float mDragDist = 0.0F;
  
  private int mDragEdge = 1;
  
  private ViewDragHelper mDragHelper;
  
  private final ViewDragHelper.Callback mDragHelperCallback = new ViewDragHelper.Callback() {
      final SwipeRevealLayout this$0;
      
      private float getSlideOffset() {
        int i = SwipeRevealLayout.-$$Nest$fgetmDragEdge(SwipeRevealLayout.this);
        if (i != 1) {
          if (i != 2) {
            if (i != 4) {
              if (i != 8)
                return 0.0F; 
              float f3 = ((SwipeRevealLayout.-$$Nest$fgetmRectMainClose(SwipeRevealLayout.this)).top - SwipeRevealLayout.-$$Nest$fgetmMainView(SwipeRevealLayout.this).getTop());
              i = SwipeRevealLayout.-$$Nest$fgetmSecondaryView(SwipeRevealLayout.this).getHeight();
              return f3 / i;
            } 
            float f2 = (SwipeRevealLayout.-$$Nest$fgetmMainView(SwipeRevealLayout.this).getTop() - (SwipeRevealLayout.-$$Nest$fgetmRectMainClose(SwipeRevealLayout.this)).top);
            i = SwipeRevealLayout.-$$Nest$fgetmSecondaryView(SwipeRevealLayout.this).getHeight();
            return f2 / i;
          } 
          float f1 = ((SwipeRevealLayout.-$$Nest$fgetmRectMainClose(SwipeRevealLayout.this)).left - SwipeRevealLayout.-$$Nest$fgetmMainView(SwipeRevealLayout.this).getLeft());
          i = SwipeRevealLayout.-$$Nest$fgetmSecondaryView(SwipeRevealLayout.this).getWidth();
          return f1 / i;
        } 
        float f = (SwipeRevealLayout.-$$Nest$fgetmMainView(SwipeRevealLayout.this).getLeft() - (SwipeRevealLayout.-$$Nest$fgetmRectMainClose(SwipeRevealLayout.this)).left);
        i = SwipeRevealLayout.-$$Nest$fgetmSecondaryView(SwipeRevealLayout.this).getWidth();
        return f / i;
      }
      
      public int clampViewPositionHorizontal(View param1View, int param1Int1, int param1Int2) {
        param1Int2 = SwipeRevealLayout.-$$Nest$fgetmDragEdge(SwipeRevealLayout.this);
        return (param1Int2 != 1) ? ((param1Int2 != 2) ? param1View.getLeft() : Math.max(Math.min(param1Int1, (SwipeRevealLayout.-$$Nest$fgetmRectMainClose(SwipeRevealLayout.this)).left), (SwipeRevealLayout.-$$Nest$fgetmRectMainClose(SwipeRevealLayout.this)).left - SwipeRevealLayout.-$$Nest$fgetmSecondaryView(SwipeRevealLayout.this).getWidth())) : Math.max(Math.min(param1Int1, (SwipeRevealLayout.-$$Nest$fgetmRectMainClose(SwipeRevealLayout.this)).left + SwipeRevealLayout.-$$Nest$fgetmSecondaryView(SwipeRevealLayout.this).getWidth()), (SwipeRevealLayout.-$$Nest$fgetmRectMainClose(SwipeRevealLayout.this)).left);
      }
      
      public int clampViewPositionVertical(View param1View, int param1Int1, int param1Int2) {
        param1Int2 = SwipeRevealLayout.-$$Nest$fgetmDragEdge(SwipeRevealLayout.this);
        return (param1Int2 != 4) ? ((param1Int2 != 8) ? param1View.getTop() : Math.max(Math.min(param1Int1, (SwipeRevealLayout.-$$Nest$fgetmRectMainClose(SwipeRevealLayout.this)).top), (SwipeRevealLayout.-$$Nest$fgetmRectMainClose(SwipeRevealLayout.this)).top - SwipeRevealLayout.-$$Nest$fgetmSecondaryView(SwipeRevealLayout.this).getHeight())) : Math.max(Math.min(param1Int1, (SwipeRevealLayout.-$$Nest$fgetmRectMainClose(SwipeRevealLayout.this)).top + SwipeRevealLayout.-$$Nest$fgetmSecondaryView(SwipeRevealLayout.this).getHeight()), (SwipeRevealLayout.-$$Nest$fgetmRectMainClose(SwipeRevealLayout.this)).top);
      }
      
      public void onEdgeDragStarted(int param1Int1, int param1Int2) {
        boolean bool1;
        boolean bool2;
        super.onEdgeDragStarted(param1Int1, param1Int2);
        if (SwipeRevealLayout.-$$Nest$fgetmLockDrag(SwipeRevealLayout.this))
          return; 
        int i = SwipeRevealLayout.-$$Nest$fgetmDragEdge(SwipeRevealLayout.this);
        boolean bool4 = false;
        if (i == 2 && param1Int1 == 1) {
          i = 1;
        } else {
          i = 0;
        } 
        if (SwipeRevealLayout.-$$Nest$fgetmDragEdge(SwipeRevealLayout.this) == 1 && param1Int1 == 2) {
          bool1 = true;
        } else {
          bool1 = false;
        } 
        if (SwipeRevealLayout.-$$Nest$fgetmDragEdge(SwipeRevealLayout.this) == 8 && param1Int1 == 4) {
          bool2 = true;
        } else {
          bool2 = false;
        } 
        boolean bool3 = bool4;
        if (SwipeRevealLayout.-$$Nest$fgetmDragEdge(SwipeRevealLayout.this) == 4) {
          bool3 = bool4;
          if (param1Int1 == 8)
            bool3 = true; 
        } 
        if (i != 0 || bool1 || bool2 || bool3)
          SwipeRevealLayout.-$$Nest$fgetmDragHelper(SwipeRevealLayout.this).captureChildView(SwipeRevealLayout.-$$Nest$fgetmMainView(SwipeRevealLayout.this), param1Int2); 
      }
      
      public void onViewDragStateChanged(int param1Int) {
        super.onViewDragStateChanged(param1Int);
        int i = SwipeRevealLayout.-$$Nest$fgetmState(SwipeRevealLayout.this);
        if (param1Int != 0) {
          if (param1Int == 1)
            SwipeRevealLayout.-$$Nest$fputmState(SwipeRevealLayout.this, 4); 
        } else if (SwipeRevealLayout.-$$Nest$fgetmDragEdge(SwipeRevealLayout.this) == 1 || SwipeRevealLayout.-$$Nest$fgetmDragEdge(SwipeRevealLayout.this) == 2) {
          if (SwipeRevealLayout.-$$Nest$fgetmMainView(SwipeRevealLayout.this).getLeft() == (SwipeRevealLayout.-$$Nest$fgetmRectMainClose(SwipeRevealLayout.this)).left) {
            SwipeRevealLayout.-$$Nest$fputmState(SwipeRevealLayout.this, 0);
          } else {
            SwipeRevealLayout.-$$Nest$fputmState(SwipeRevealLayout.this, 2);
          } 
        } else if (SwipeRevealLayout.-$$Nest$fgetmMainView(SwipeRevealLayout.this).getTop() == (SwipeRevealLayout.-$$Nest$fgetmRectMainClose(SwipeRevealLayout.this)).top) {
          SwipeRevealLayout.-$$Nest$fputmState(SwipeRevealLayout.this, 0);
        } else {
          SwipeRevealLayout.-$$Nest$fputmState(SwipeRevealLayout.this, 2);
        } 
        if (SwipeRevealLayout.-$$Nest$fgetmDragStateChangeListener(SwipeRevealLayout.this) != null && !SwipeRevealLayout.-$$Nest$fgetmAborted(SwipeRevealLayout.this) && i != SwipeRevealLayout.-$$Nest$fgetmState(SwipeRevealLayout.this))
          SwipeRevealLayout.-$$Nest$fgetmDragStateChangeListener(SwipeRevealLayout.this).onDragStateChanged(SwipeRevealLayout.-$$Nest$fgetmState(SwipeRevealLayout.this)); 
      }
      
      public void onViewPositionChanged(View param1View, int param1Int1, int param1Int2, int param1Int3, int param1Int4) {
        super.onViewPositionChanged(param1View, param1Int1, param1Int2, param1Int3, param1Int4);
        param1Int1 = SwipeRevealLayout.-$$Nest$fgetmMode(SwipeRevealLayout.this);
        param1Int2 = 1;
        if (param1Int1 == 1)
          if (SwipeRevealLayout.-$$Nest$fgetmDragEdge(SwipeRevealLayout.this) == 1 || SwipeRevealLayout.-$$Nest$fgetmDragEdge(SwipeRevealLayout.this) == 2) {
            SwipeRevealLayout.-$$Nest$fgetmSecondaryView(SwipeRevealLayout.this).offsetLeftAndRight(param1Int3);
          } else {
            SwipeRevealLayout.-$$Nest$fgetmSecondaryView(SwipeRevealLayout.this).offsetTopAndBottom(param1Int4);
          }  
        param1Int1 = param1Int2;
        if (SwipeRevealLayout.-$$Nest$fgetmMainView(SwipeRevealLayout.this).getLeft() == SwipeRevealLayout.-$$Nest$fgetmLastMainLeft(SwipeRevealLayout.this))
          if (SwipeRevealLayout.-$$Nest$fgetmMainView(SwipeRevealLayout.this).getTop() != SwipeRevealLayout.-$$Nest$fgetmLastMainTop(SwipeRevealLayout.this)) {
            param1Int1 = param1Int2;
          } else {
            param1Int1 = 0;
          }  
        if (SwipeRevealLayout.-$$Nest$fgetmSwipeListener(SwipeRevealLayout.this) != null && param1Int1 != 0)
          if (SwipeRevealLayout.-$$Nest$fgetmMainView(SwipeRevealLayout.this).getLeft() == (SwipeRevealLayout.-$$Nest$fgetmRectMainClose(SwipeRevealLayout.this)).left && SwipeRevealLayout.-$$Nest$fgetmMainView(SwipeRevealLayout.this).getTop() == (SwipeRevealLayout.-$$Nest$fgetmRectMainClose(SwipeRevealLayout.this)).top) {
            SwipeRevealLayout.-$$Nest$fgetmSwipeListener(SwipeRevealLayout.this).onClosed(SwipeRevealLayout.this);
          } else if (SwipeRevealLayout.-$$Nest$fgetmMainView(SwipeRevealLayout.this).getLeft() == (SwipeRevealLayout.-$$Nest$fgetmRectMainOpen(SwipeRevealLayout.this)).left && SwipeRevealLayout.-$$Nest$fgetmMainView(SwipeRevealLayout.this).getTop() == (SwipeRevealLayout.-$$Nest$fgetmRectMainOpen(SwipeRevealLayout.this)).top) {
            SwipeRevealLayout.-$$Nest$fgetmSwipeListener(SwipeRevealLayout.this).onOpened(SwipeRevealLayout.this);
          } else {
            SwipeRevealLayout.-$$Nest$fgetmSwipeListener(SwipeRevealLayout.this).onSlide(SwipeRevealLayout.this, getSlideOffset());
          }  
        SwipeRevealLayout swipeRevealLayout = SwipeRevealLayout.this;
        SwipeRevealLayout.-$$Nest$fputmLastMainLeft(swipeRevealLayout, SwipeRevealLayout.-$$Nest$fgetmMainView(swipeRevealLayout).getLeft());
        swipeRevealLayout = SwipeRevealLayout.this;
        SwipeRevealLayout.-$$Nest$fputmLastMainTop(swipeRevealLayout, SwipeRevealLayout.-$$Nest$fgetmMainView(swipeRevealLayout).getTop());
        ViewCompat.postInvalidateOnAnimation((View)SwipeRevealLayout.this);
      }
      
      public void onViewReleased(View param1View, float param1Float1, float param1Float2) {
        SwipeRevealLayout swipeRevealLayout = SwipeRevealLayout.this;
        int j = (int)param1Float1;
        int k = SwipeRevealLayout.-$$Nest$mpxToDp(swipeRevealLayout, j);
        int i = SwipeRevealLayout.-$$Nest$fgetmMinFlingVelocity(SwipeRevealLayout.this);
        boolean bool = false;
        if (k >= i) {
          i = 1;
        } else {
          i = 0;
        } 
        if (SwipeRevealLayout.-$$Nest$mpxToDp(SwipeRevealLayout.this, j) <= -SwipeRevealLayout.-$$Nest$fgetmMinFlingVelocity(SwipeRevealLayout.this)) {
          j = 1;
        } else {
          j = 0;
        } 
        swipeRevealLayout = SwipeRevealLayout.this;
        int m = (int)param1Float2;
        if (SwipeRevealLayout.-$$Nest$mpxToDp(swipeRevealLayout, m) <= -SwipeRevealLayout.-$$Nest$fgetmMinFlingVelocity(SwipeRevealLayout.this)) {
          k = 1;
        } else {
          k = 0;
        } 
        if (SwipeRevealLayout.-$$Nest$mpxToDp(SwipeRevealLayout.this, m) >= SwipeRevealLayout.-$$Nest$fgetmMinFlingVelocity(SwipeRevealLayout.this))
          bool = true; 
        int n = SwipeRevealLayout.-$$Nest$mgetHalfwayPivotHorizontal(SwipeRevealLayout.this);
        int i1 = SwipeRevealLayout.-$$Nest$mgetHalfwayPivotVertical(SwipeRevealLayout.this);
        m = SwipeRevealLayout.-$$Nest$fgetmDragEdge(SwipeRevealLayout.this);
        if (m != 1) {
          if (m != 2) {
            if (m != 4) {
              if (m == 8)
                if (k != 0) {
                  SwipeRevealLayout.this.open(true);
                } else if (bool) {
                  SwipeRevealLayout.this.close(true);
                } else if (SwipeRevealLayout.-$$Nest$fgetmMainView(SwipeRevealLayout.this).getBottom() < i1) {
                  SwipeRevealLayout.this.open(true);
                } else {
                  SwipeRevealLayout.this.close(true);
                }  
            } else if (k != 0) {
              SwipeRevealLayout.this.close(true);
            } else if (bool) {
              SwipeRevealLayout.this.open(true);
            } else if (SwipeRevealLayout.-$$Nest$fgetmMainView(SwipeRevealLayout.this).getTop() < i1) {
              SwipeRevealLayout.this.close(true);
            } else {
              SwipeRevealLayout.this.open(true);
            } 
          } else if (i != 0) {
            SwipeRevealLayout.this.close(true);
          } else if (j != 0) {
            SwipeRevealLayout.this.open(true);
          } else if (SwipeRevealLayout.-$$Nest$fgetmMainView(SwipeRevealLayout.this).getRight() < n) {
            SwipeRevealLayout.this.open(true);
          } else {
            SwipeRevealLayout.this.close(true);
          } 
        } else if (i != 0) {
          SwipeRevealLayout.this.open(true);
        } else if (j != 0) {
          SwipeRevealLayout.this.close(true);
        } else if (SwipeRevealLayout.-$$Nest$fgetmMainView(SwipeRevealLayout.this).getLeft() < n) {
          SwipeRevealLayout.this.close(true);
        } else {
          SwipeRevealLayout.this.open(true);
        } 
      }
      
      public boolean tryCaptureView(View param1View, int param1Int) {
        SwipeRevealLayout.-$$Nest$fputmAborted(SwipeRevealLayout.this, false);
        if (SwipeRevealLayout.-$$Nest$fgetmLockDrag(SwipeRevealLayout.this))
          return false; 
        SwipeRevealLayout.-$$Nest$fgetmDragHelper(SwipeRevealLayout.this).captureChildView(SwipeRevealLayout.-$$Nest$fgetmMainView(SwipeRevealLayout.this), param1Int);
        return false;
      }
    };
  
  private DragStateChangeListener mDragStateChangeListener;
  
  private GestureDetectorCompat mGestureDetector;
  
  private final GestureDetector.OnGestureListener mGestureListener = (GestureDetector.OnGestureListener)new GestureDetector.SimpleOnGestureListener() {
      boolean hasDisallowed = false;
      
      final SwipeRevealLayout this$0;
      
      public boolean onDown(MotionEvent param1MotionEvent) {
        SwipeRevealLayout.-$$Nest$fputmIsScrolling(SwipeRevealLayout.this, false);
        this.hasDisallowed = false;
        return true;
      }
      
      public boolean onFling(MotionEvent param1MotionEvent1, MotionEvent param1MotionEvent2, float param1Float1, float param1Float2) {
        SwipeRevealLayout.-$$Nest$fputmIsScrolling(SwipeRevealLayout.this, true);
        return false;
      }
      
      public boolean onScroll(MotionEvent param1MotionEvent1, MotionEvent param1MotionEvent2, float param1Float1, float param1Float2) {
        SwipeRevealLayout swipeRevealLayout = SwipeRevealLayout.this;
        boolean bool = true;
        SwipeRevealLayout.-$$Nest$fputmIsScrolling(swipeRevealLayout, true);
        if (SwipeRevealLayout.this.getParent() != null) {
          if (!this.hasDisallowed) {
            if (SwipeRevealLayout.-$$Nest$mgetDistToClosestEdge(SwipeRevealLayout.this) >= SwipeRevealLayout.-$$Nest$fgetmMinDistRequestDisallowParent(SwipeRevealLayout.this)) {
              bool = true;
            } else {
              bool = false;
            } 
            if (bool)
              this.hasDisallowed = true; 
          } 
          SwipeRevealLayout.this.getParent().requestDisallowInterceptTouchEvent(bool);
        } 
        return false;
      }
    };
  
  private boolean mIsOpenBeforeInit = false;
  
  private volatile boolean mIsScrolling = false;
  
  private int mLastMainLeft = 0;
  
  private int mLastMainTop = 0;
  
  private volatile boolean mLockDrag = false;
  
  private View mMainView;
  
  private int mMinDistRequestDisallowParent = 0;
  
  private int mMinFlingVelocity = 300;
  
  private int mMode = 0;
  
  private int mOnLayoutCount = 0;
  
  private float mPrevX = -1.0F;
  
  private float mPrevY = -1.0F;
  
  private Rect mRectMainClose = new Rect();
  
  private Rect mRectMainOpen = new Rect();
  
  private Rect mRectSecClose = new Rect();
  
  private Rect mRectSecOpen = new Rect();
  
  private View mSecondaryView;
  
  private int mState = 0;
  
  private SwipeListener mSwipeListener;
  
  public SwipeRevealLayout(Context paramContext) {
    super(paramContext);
    init(paramContext, (AttributeSet)null);
  }
  
  public SwipeRevealLayout(Context paramContext, AttributeSet paramAttributeSet) {
    super(paramContext, paramAttributeSet);
    init(paramContext, paramAttributeSet);
  }
  
  public SwipeRevealLayout(Context paramContext, AttributeSet paramAttributeSet, int paramInt) {
    super(paramContext, paramAttributeSet, paramInt);
  }
  
  private void accumulateDragDist(MotionEvent paramMotionEvent) {
    float f;
    if (paramMotionEvent.getAction() == 0) {
      this.mDragDist = 0.0F;
      return;
    } 
    if (getDragEdge() == 1 || getDragEdge() == 2) {
      f = Math.abs(paramMotionEvent.getX() - this.mPrevX);
    } else {
      f = Math.abs(paramMotionEvent.getY() - this.mPrevY);
    } 
    this.mDragDist += f;
  }
  
  private boolean couldBecomeClick(MotionEvent paramMotionEvent) {
    boolean bool;
    if (isInMainView(paramMotionEvent) && !shouldInitiateADrag()) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  private int dpToPx(int paramInt) {
    DisplayMetrics displayMetrics = getContext().getResources().getDisplayMetrics();
    return (int)(paramInt * displayMetrics.densityDpi / 160.0F);
  }
  
  private int getDistToClosestEdge() {
    int i = this.mDragEdge;
    if (i != 1) {
      if (i != 2) {
        if (i != 4) {
          if (i != 8)
            return 0; 
          int m = this.mRectMainClose.bottom;
          i = this.mSecondaryView.getHeight();
          return Math.min(this.mRectMainClose.bottom - this.mMainView.getBottom(), this.mMainView.getBottom() - m - i);
        } 
        i = this.mRectMainClose.top + this.mSecondaryView.getHeight();
        return Math.min(this.mMainView.getBottom() - i, i - this.mMainView.getTop());
      } 
      int k = this.mRectMainClose.right;
      i = this.mSecondaryView.getWidth();
      return Math.min(this.mMainView.getRight() - k - i, this.mRectMainClose.right - this.mMainView.getRight());
    } 
    i = this.mRectMainClose.left;
    int j = this.mSecondaryView.getWidth();
    return Math.min(this.mMainView.getLeft() - this.mRectMainClose.left, i + j - this.mMainView.getLeft());
  }
  
  private int getHalfwayPivotHorizontal() {
    return (this.mDragEdge == 1) ? (this.mRectMainClose.left + this.mSecondaryView.getWidth() / 2) : (this.mRectMainClose.right - this.mSecondaryView.getWidth() / 2);
  }
  
  private int getHalfwayPivotVertical() {
    return (this.mDragEdge == 4) ? (this.mRectMainClose.top + this.mSecondaryView.getHeight() / 2) : (this.mRectMainClose.bottom - this.mSecondaryView.getHeight() / 2);
  }
  
  private int getMainOpenLeft() {
    int i = this.mDragEdge;
    return (i != 1) ? ((i != 2) ? ((i != 4) ? ((i != 8) ? 0 : this.mRectMainClose.left) : this.mRectMainClose.left) : (this.mRectMainClose.left - this.mSecondaryView.getWidth())) : (this.mRectMainClose.left + this.mSecondaryView.getWidth());
  }
  
  private int getMainOpenTop() {
    int i = this.mDragEdge;
    return (i != 1) ? ((i != 2) ? ((i != 4) ? ((i != 8) ? 0 : (this.mRectMainClose.top - this.mSecondaryView.getHeight())) : (this.mRectMainClose.top + this.mSecondaryView.getHeight())) : this.mRectMainClose.top) : this.mRectMainClose.top;
  }
  
  private int getSecOpenLeft() {
    if (this.mMode != 0) {
      int i = this.mDragEdge;
      if (i != 8 && i != 4)
        return (i == 1) ? (this.mRectSecClose.left + this.mSecondaryView.getWidth()) : (this.mRectSecClose.left - this.mSecondaryView.getWidth()); 
    } 
    return this.mRectSecClose.left;
  }
  
  private int getSecOpenTop() {
    if (this.mMode != 0) {
      int i = this.mDragEdge;
      if (i != 1 && i != 2)
        return (i == 4) ? (this.mRectSecClose.top + this.mSecondaryView.getHeight()) : (this.mRectSecClose.top - this.mSecondaryView.getHeight()); 
    } 
    return this.mRectSecClose.top;
  }
  
  public static String getStateString(int paramInt) {
    return (paramInt != 0) ? ((paramInt != 1) ? ((paramInt != 2) ? ((paramInt != 3) ? ((paramInt != 4) ? "undefined" : "state_dragging") : "state_opening") : "state_open") : "state_closing") : "state_close";
  }
  
  private void init(Context paramContext, AttributeSet paramAttributeSet) {
    if (paramAttributeSet != null && paramContext != null) {
      TypedArray typedArray = paramContext.getTheme().obtainStyledAttributes(paramAttributeSet, R.styleable.SwipeRevealLayout, 0, 0);
      this.mDragEdge = typedArray.getInteger(R.styleable.SwipeRevealLayout_dragEdge, 1);
      this.mMinFlingVelocity = typedArray.getInteger(R.styleable.SwipeRevealLayout_flingVelocity, 300);
      this.mMode = typedArray.getInteger(R.styleable.SwipeRevealLayout_mode, 0);
      this.mMinDistRequestDisallowParent = typedArray.getDimensionPixelSize(R.styleable.SwipeRevealLayout_minDistRequestDisallowParent, dpToPx(1));
    } 
    ViewDragHelper viewDragHelper = ViewDragHelper.create(this, 1.0F, this.mDragHelperCallback);
    this.mDragHelper = viewDragHelper;
    viewDragHelper.setEdgeTrackingEnabled(15);
    this.mGestureDetector = new GestureDetectorCompat(paramContext, this.mGestureListener);
  }
  
  private void initRects() {
    this.mRectMainClose.set(this.mMainView.getLeft(), this.mMainView.getTop(), this.mMainView.getRight(), this.mMainView.getBottom());
    this.mRectSecClose.set(this.mSecondaryView.getLeft(), this.mSecondaryView.getTop(), this.mSecondaryView.getRight(), this.mSecondaryView.getBottom());
    this.mRectMainOpen.set(getMainOpenLeft(), getMainOpenTop(), getMainOpenLeft() + this.mMainView.getWidth(), getMainOpenTop() + this.mMainView.getHeight());
    this.mRectSecOpen.set(getSecOpenLeft(), getSecOpenTop(), getSecOpenLeft() + this.mSecondaryView.getWidth(), getSecOpenTop() + this.mSecondaryView.getHeight());
  }
  
  private boolean isInMainView(MotionEvent paramMotionEvent) {
    boolean bool1;
    boolean bool2;
    float f1 = paramMotionEvent.getX();
    float f2 = paramMotionEvent.getY();
    float f3 = this.mMainView.getTop();
    boolean bool3 = true;
    if (f3 <= f2 && f2 <= this.mMainView.getBottom()) {
      bool1 = true;
    } else {
      bool1 = false;
    } 
    if (this.mMainView.getLeft() <= f1 && f1 <= this.mMainView.getRight()) {
      bool2 = true;
    } else {
      bool2 = false;
    } 
    if (!bool1 || !bool2)
      bool3 = false; 
    return bool3;
  }
  
  private int pxToDp(int paramInt) {
    DisplayMetrics displayMetrics = getContext().getResources().getDisplayMetrics();
    return (int)(paramInt / displayMetrics.densityDpi / 160.0F);
  }
  
  private boolean shouldInitiateADrag() {
    boolean bool;
    float f = this.mDragHelper.getTouchSlop();
    if (this.mDragDist >= f) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  protected void abort() {
    this.mAborted = true;
    this.mDragHelper.abort();
  }
  
  public void close(boolean paramBoolean) {
    this.mIsOpenBeforeInit = false;
    this.mAborted = false;
    if (paramBoolean) {
      this.mState = 1;
      this.mDragHelper.smoothSlideViewTo(this.mMainView, this.mRectMainClose.left, this.mRectMainClose.top);
      DragStateChangeListener dragStateChangeListener = this.mDragStateChangeListener;
      if (dragStateChangeListener != null)
        dragStateChangeListener.onDragStateChanged(this.mState); 
    } else {
      this.mState = 0;
      this.mDragHelper.abort();
      this.mMainView.layout(this.mRectMainClose.left, this.mRectMainClose.top, this.mRectMainClose.right, this.mRectMainClose.bottom);
      this.mSecondaryView.layout(this.mRectSecClose.left, this.mRectSecClose.top, this.mRectSecClose.right, this.mRectSecClose.bottom);
    } 
    ViewCompat.postInvalidateOnAnimation((View)this);
  }
  
  public void computeScroll() {
    if (this.mDragHelper.continueSettling(true))
      ViewCompat.postInvalidateOnAnimation((View)this); 
  }
  
  public int getDragEdge() {
    return this.mDragEdge;
  }
  
  public int getMinFlingVelocity() {
    return this.mMinFlingVelocity;
  }
  
  public boolean isClosed() {
    boolean bool;
    if (this.mState == 0) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public boolean isDragLocked() {
    return this.mLockDrag;
  }
  
  public boolean isOpened() {
    boolean bool;
    if (this.mState == 2) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  protected void onFinishInflate() {
    super.onFinishInflate();
    if (getChildCount() >= 2) {
      this.mSecondaryView = getChildAt(0);
      this.mMainView = getChildAt(1);
    } else if (getChildCount() == 1) {
      this.mMainView = getChildAt(0);
    } 
  }
  
  public boolean onInterceptTouchEvent(MotionEvent paramMotionEvent) {
    boolean bool1;
    if (isDragLocked())
      return super.onInterceptTouchEvent(paramMotionEvent); 
    this.mDragHelper.processTouchEvent(paramMotionEvent);
    this.mGestureDetector.onTouchEvent(paramMotionEvent);
    accumulateDragDist(paramMotionEvent);
    null = couldBecomeClick(paramMotionEvent);
    int i = this.mDragHelper.getViewDragState();
    boolean bool2 = true;
    if (i == 2) {
      i = 1;
    } else {
      i = 0;
    } 
    if (this.mDragHelper.getViewDragState() == 0 && this.mIsScrolling) {
      bool1 = true;
    } else {
      bool1 = false;
    } 
    this.mPrevX = paramMotionEvent.getX();
    this.mPrevY = paramMotionEvent.getY();
    if (!null) {
      null = bool2;
      if (i == 0) {
        if (bool1)
          return bool2; 
      } else {
        return null;
      } 
    } 
    return false;
  }
  
  protected void onLayout(boolean paramBoolean, int paramInt1, int paramInt2, int paramInt3, int paramInt4) {
    this.mAborted = false;
    for (byte b = 0; b < getChildCount(); b++) {
      View view = getChildAt(b);
      int i4 = getPaddingLeft();
      int i2 = Math.max(paramInt3 - getPaddingRight() - paramInt1, 0);
      int i3 = getPaddingTop();
      int i1 = Math.max(paramInt4 - getPaddingBottom() - paramInt2, 0);
      int n = view.getMeasuredHeight();
      int m = view.getMeasuredWidth();
      ViewGroup.LayoutParams layoutParams = view.getLayoutParams();
      if (layoutParams != null) {
        boolean bool;
        if (layoutParams.height == -1 || layoutParams.height == -1) {
          bool = true;
        } else {
          bool = false;
        } 
        if (layoutParams.width == -1 || layoutParams.width == -1) {
          i = 1;
          k = bool;
        } else {
          i = 0;
          k = bool;
        } 
      } else {
        i = 0;
        k = 0;
      } 
      int j = n;
      if (k) {
        j = i1 - i3;
        layoutParams.height = j;
      } 
      int k = m;
      if (i) {
        k = i2 - i4;
        layoutParams.width = k;
      } 
      int i = this.mDragEdge;
      if (i != 1) {
        if (i != 2) {
          if (i != 4) {
            if (i != 8) {
              i = 0;
              j = 0;
              k = 0;
              m = 0;
            } else {
              i = Math.min(getPaddingLeft(), i2);
              j = Math.max(paramInt4 - j - getPaddingBottom() - paramInt2, i3);
              k = Math.min(k + getPaddingLeft(), i2);
              m = Math.max(paramInt4 - getPaddingBottom() - paramInt2, i3);
            } 
          } else {
            i = Math.min(getPaddingLeft(), i2);
            m = Math.min(getPaddingTop(), i1);
            k = Math.min(k + getPaddingLeft(), i2);
            n = Math.min(j + getPaddingTop(), i1);
            j = m;
            m = n;
          } 
        } else {
          i = Math.max(paramInt3 - k - getPaddingRight() - paramInt1, i4);
          k = Math.min(getPaddingTop(), i1);
          m = Math.max(paramInt3 - getPaddingRight() - paramInt1, i4);
          n = Math.min(j + getPaddingTop(), i1);
          j = k;
          k = m;
          m = n;
        } 
      } else {
        i = Math.min(getPaddingLeft(), i2);
        n = Math.min(getPaddingTop(), i1);
        k = Math.min(k + getPaddingLeft(), i2);
        m = Math.min(j + getPaddingTop(), i1);
        j = n;
      } 
      view.layout(i, j, k, m);
    } 
    if (this.mMode == 1) {
      paramInt1 = this.mDragEdge;
      if (paramInt1 != 1) {
        if (paramInt1 != 2) {
          if (paramInt1 != 4) {
            if (paramInt1 == 8) {
              View view = this.mSecondaryView;
              view.offsetTopAndBottom(view.getHeight());
            } 
          } else {
            View view = this.mSecondaryView;
            view.offsetTopAndBottom(-view.getHeight());
          } 
        } else {
          View view = this.mSecondaryView;
          view.offsetLeftAndRight(view.getWidth());
        } 
      } else {
        View view = this.mSecondaryView;
        view.offsetLeftAndRight(-view.getWidth());
      } 
    } 
    initRects();
    if (this.mIsOpenBeforeInit) {
      open(false);
    } else {
      close(false);
    } 
    this.mLastMainLeft = this.mMainView.getLeft();
    this.mLastMainTop = this.mMainView.getTop();
    this.mOnLayoutCount++;
  }
  
  protected void onMeasure(int paramInt1, int paramInt2) {
    if (getChildCount() >= 2) {
      ViewGroup.LayoutParams layoutParams = getLayoutParams();
      int n = View.MeasureSpec.getMode(paramInt1);
      int m = View.MeasureSpec.getMode(paramInt2);
      boolean bool = false;
      int k = 0;
      int j = 0;
      int i = j;
      while (k < getChildCount()) {
        View view = getChildAt(k);
        measureChild(view, paramInt1, paramInt2);
        j = Math.max(view.getMeasuredWidth(), j);
        i = Math.max(view.getMeasuredHeight(), i);
        k++;
      } 
      int i2 = View.MeasureSpec.makeMeasureSpec(j, n);
      int i1 = View.MeasureSpec.makeMeasureSpec(i, m);
      k = View.MeasureSpec.getSize(i2);
      paramInt2 = View.MeasureSpec.getSize(i1);
      for (paramInt1 = bool; paramInt1 < getChildCount(); paramInt1++) {
        View view = getChildAt(paramInt1);
        ViewGroup.LayoutParams layoutParams1 = view.getLayoutParams();
        if (layoutParams1 != null) {
          if (layoutParams1.height == -1)
            view.setMinimumHeight(paramInt2); 
          if (layoutParams1.width == -1)
            view.setMinimumWidth(k); 
        } 
        measureChild(view, i2, i1);
        j = Math.max(view.getMeasuredWidth(), j);
        i = Math.max(view.getMeasuredHeight(), i);
      } 
      paramInt1 = j + getPaddingLeft() + getPaddingRight();
      i += getPaddingTop() + getPaddingBottom();
      if (n != 1073741824) {
        if (layoutParams.width == -1)
          paramInt1 = k; 
        if (n != Integer.MIN_VALUE || paramInt1 <= k)
          k = paramInt1; 
      } 
      if (m == 1073741824) {
        paramInt1 = paramInt2;
      } else {
        paramInt1 = i;
        if (layoutParams.height == -1)
          paramInt1 = paramInt2; 
        if (m == Integer.MIN_VALUE && paramInt1 > paramInt2)
          paramInt1 = paramInt2; 
      } 
      setMeasuredDimension(k, paramInt1);
      return;
    } 
    throw new RuntimeException("Layout must have two children");
  }
  
  public boolean onTouchEvent(MotionEvent paramMotionEvent) {
    this.mGestureDetector.onTouchEvent(paramMotionEvent);
    this.mDragHelper.processTouchEvent(paramMotionEvent);
    return true;
  }
  
  public void open(boolean paramBoolean) {
    this.mIsOpenBeforeInit = true;
    this.mAborted = false;
    if (paramBoolean) {
      this.mState = 3;
      this.mDragHelper.smoothSlideViewTo(this.mMainView, this.mRectMainOpen.left, this.mRectMainOpen.top);
      DragStateChangeListener dragStateChangeListener = this.mDragStateChangeListener;
      if (dragStateChangeListener != null)
        dragStateChangeListener.onDragStateChanged(this.mState); 
    } else {
      this.mState = 2;
      this.mDragHelper.abort();
      this.mMainView.layout(this.mRectMainOpen.left, this.mRectMainOpen.top, this.mRectMainOpen.right, this.mRectMainOpen.bottom);
      this.mSecondaryView.layout(this.mRectSecOpen.left, this.mRectSecOpen.top, this.mRectSecOpen.right, this.mRectSecOpen.bottom);
    } 
    ViewCompat.postInvalidateOnAnimation((View)this);
  }
  
  public void setDragEdge(int paramInt) {
    this.mDragEdge = paramInt;
  }
  
  void setDragStateChangeListener(DragStateChangeListener paramDragStateChangeListener) {
    this.mDragStateChangeListener = paramDragStateChangeListener;
  }
  
  public void setLockDrag(boolean paramBoolean) {
    this.mLockDrag = paramBoolean;
  }
  
  public void setMinFlingVelocity(int paramInt) {
    this.mMinFlingVelocity = paramInt;
  }
  
  public void setSwipeListener(SwipeListener paramSwipeListener) {
    this.mSwipeListener = paramSwipeListener;
  }
  
  protected boolean shouldRequestLayout() {
    boolean bool;
    if (this.mOnLayoutCount < 2) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  static interface DragStateChangeListener {
    void onDragStateChanged(int param1Int);
  }
  
  public static class SimpleSwipeListener implements SwipeListener {
    public void onClosed(SwipeRevealLayout param1SwipeRevealLayout) {}
    
    public void onOpened(SwipeRevealLayout param1SwipeRevealLayout) {}
    
    public void onSlide(SwipeRevealLayout param1SwipeRevealLayout, float param1Float) {}
  }
  
  public static interface SwipeListener {
    void onClosed(SwipeRevealLayout param1SwipeRevealLayout);
    
    void onOpened(SwipeRevealLayout param1SwipeRevealLayout);
    
    void onSlide(SwipeRevealLayout param1SwipeRevealLayout, float param1Float);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\view\SwipeRevealLayout.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */