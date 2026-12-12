package androidx.viewpager.widget;

import android.content.Context;
import android.content.res.TypedArray;
import android.database.DataSetObserver;
import android.graphics.Canvas;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.os.Bundle;
import android.os.Parcel;
import android.os.Parcelable;
import android.os.SystemClock;
import android.util.AttributeSet;
import android.util.Log;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.VelocityTracker;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.view.accessibility.AccessibilityEvent;
import android.view.animation.Interpolator;
import android.widget.EdgeEffect;
import android.widget.Scroller;
import androidx.core.content.ContextCompat;
import androidx.core.view.AccessibilityDelegateCompat;
import androidx.core.view.OnApplyWindowInsetsListener;
import androidx.core.view.ViewCompat;
import androidx.core.view.WindowInsetsCompat;
import androidx.core.view.accessibility.AccessibilityNodeInfoCompat;
import androidx.customview.view.AbsSavedState;
import java.lang.annotation.ElementType;
import java.lang.annotation.Inherited;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;
import java.lang.annotation.Target;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.List;

public class ViewPager extends ViewGroup {
  private static final int CLOSE_ENOUGH = 2;
  
  private static final Comparator<ItemInfo> COMPARATOR;
  
  private static final boolean DEBUG = false;
  
  private static final int DEFAULT_GUTTER_SIZE = 16;
  
  private static final int DEFAULT_OFFSCREEN_PAGES = 1;
  
  private static final int DRAW_ORDER_DEFAULT = 0;
  
  private static final int DRAW_ORDER_FORWARD = 1;
  
  private static final int DRAW_ORDER_REVERSE = 2;
  
  private static final int INVALID_POINTER = -1;
  
  static final int[] LAYOUT_ATTRS = new int[] { 16842931 };
  
  private static final int MAX_SETTLE_DURATION = 600;
  
  private static final int MIN_DISTANCE_FOR_FLING = 25;
  
  private static final int MIN_FLING_VELOCITY = 400;
  
  public static final int SCROLL_STATE_DRAGGING = 1;
  
  public static final int SCROLL_STATE_IDLE = 0;
  
  public static final int SCROLL_STATE_SETTLING = 2;
  
  private static final String TAG = "ViewPager";
  
  private static final boolean USE_CACHE = false;
  
  private static final Interpolator sInterpolator;
  
  private static final ViewPositionComparator sPositionComparator;
  
  private int mActivePointerId = -1;
  
  PagerAdapter mAdapter;
  
  private List<OnAdapterChangeListener> mAdapterChangeListeners;
  
  private int mBottomPageBounds;
  
  private boolean mCalledSuper;
  
  private int mChildHeightMeasureSpec;
  
  private int mChildWidthMeasureSpec;
  
  private int mCloseEnough;
  
  int mCurItem;
  
  private int mDecorChildCount;
  
  private int mDefaultGutterSize;
  
  private int mDrawingOrder;
  
  private ArrayList<View> mDrawingOrderedChildren;
  
  private final Runnable mEndScrollRunnable = new Runnable() {
      final ViewPager this$0;
      
      public void run() {
        ViewPager.this.setScrollState(0);
        ViewPager.this.populate();
      }
    };
  
  private int mExpectedAdapterCount;
  
  private long mFakeDragBeginTime;
  
  private boolean mFakeDragging;
  
  private boolean mFirstLayout = true;
  
  private float mFirstOffset = -3.4028235E38F;
  
  private int mFlingDistance;
  
  private int mGutterSize;
  
  private boolean mInLayout;
  
  private float mInitialMotionX;
  
  private float mInitialMotionY;
  
  private OnPageChangeListener mInternalPageChangeListener;
  
  private boolean mIsBeingDragged;
  
  private boolean mIsScrollStarted;
  
  private boolean mIsUnableToDrag;
  
  private final ArrayList<ItemInfo> mItems = new ArrayList<>();
  
  private float mLastMotionX;
  
  private float mLastMotionY;
  
  private float mLastOffset = Float.MAX_VALUE;
  
  private EdgeEffect mLeftEdge;
  
  private Drawable mMarginDrawable;
  
  private int mMaximumVelocity;
  
  private int mMinimumVelocity;
  
  private boolean mNeedCalculatePageOffsets = false;
  
  private PagerObserver mObserver;
  
  private int mOffscreenPageLimit = 1;
  
  private OnPageChangeListener mOnPageChangeListener;
  
  private List<OnPageChangeListener> mOnPageChangeListeners;
  
  private int mPageMargin;
  
  private PageTransformer mPageTransformer;
  
  private int mPageTransformerLayerType;
  
  private boolean mPopulatePending;
  
  private Parcelable mRestoredAdapterState = null;
  
  private ClassLoader mRestoredClassLoader = null;
  
  private int mRestoredCurItem = -1;
  
  private EdgeEffect mRightEdge;
  
  private int mScrollState = 0;
  
  private Scroller mScroller;
  
  private boolean mScrollingCacheEnabled;
  
  private final ItemInfo mTempItem = new ItemInfo();
  
  private final Rect mTempRect = new Rect();
  
  private int mTopPageBounds;
  
  private int mTouchSlop;
  
  private VelocityTracker mVelocityTracker;
  
  static {
    COMPARATOR = new Comparator<ItemInfo>() {
        public int compare(ViewPager.ItemInfo param1ItemInfo1, ViewPager.ItemInfo param1ItemInfo2) {
          return param1ItemInfo1.position - param1ItemInfo2.position;
        }
      };
    sInterpolator = new Interpolator() {
        public float getInterpolation(float param1Float) {
          param1Float--;
          return param1Float * param1Float * param1Float * param1Float * param1Float + 1.0F;
        }
      };
    sPositionComparator = new ViewPositionComparator();
  }
  
  public ViewPager(Context paramContext) {
    super(paramContext);
    initViewPager();
  }
  
  public ViewPager(Context paramContext, AttributeSet paramAttributeSet) {
    super(paramContext, paramAttributeSet);
    initViewPager();
  }
  
  private void calculatePageOffsets(ItemInfo paramItemInfo1, int paramInt, ItemInfo paramItemInfo2) {
    float f2;
    int m = this.mAdapter.getCount();
    int i = getClientWidth();
    if (i > 0) {
      f2 = this.mPageMargin / i;
    } else {
      f2 = 0.0F;
    } 
    if (paramItemInfo2 != null) {
      i = paramItemInfo2.position;
      if (i < paramItemInfo1.position) {
        f1 = paramItemInfo2.offset + paramItemInfo2.widthFactor + f2;
        i++;
        byte b = 0;
        while (i <= paramItemInfo1.position && b < this.mItems.size()) {
          float f;
          int n;
          paramItemInfo2 = this.mItems.get(b);
          while (true) {
            n = i;
            f = f1;
            if (i > paramItemInfo2.position) {
              n = i;
              f = f1;
              if (b < this.mItems.size() - 1) {
                paramItemInfo2 = this.mItems.get(++b);
                continue;
              } 
            } 
            break;
          } 
          while (n < paramItemInfo2.position) {
            f += this.mAdapter.getPageWidth(n) + f2;
            n++;
          } 
          paramItemInfo2.offset = f;
          f1 = f + paramItemInfo2.widthFactor + f2;
          i = n + 1;
        } 
      } else if (i > paramItemInfo1.position) {
        int n = this.mItems.size() - 1;
        f1 = paramItemInfo2.offset;
        while (--i >= paramItemInfo1.position && n >= 0) {
          float f;
          int i1;
          paramItemInfo2 = this.mItems.get(n);
          while (true) {
            i1 = i;
            f = f1;
            if (i < paramItemInfo2.position) {
              i1 = i;
              f = f1;
              if (n > 0) {
                paramItemInfo2 = this.mItems.get(--n);
                continue;
              } 
            } 
            break;
          } 
          while (i1 > paramItemInfo2.position) {
            f -= this.mAdapter.getPageWidth(i1) + f2;
            i1--;
          } 
          f1 = f - paramItemInfo2.widthFactor + f2;
          paramItemInfo2.offset = f1;
          i = i1 - 1;
        } 
      } 
    } 
    int k = this.mItems.size();
    float f3 = paramItemInfo1.offset;
    i = paramItemInfo1.position - 1;
    if (paramItemInfo1.position == 0) {
      f1 = paramItemInfo1.offset;
    } else {
      f1 = -3.4028235E38F;
    } 
    this.mFirstOffset = f1;
    int j = paramItemInfo1.position;
    if (j == --m) {
      f1 = paramItemInfo1.offset + paramItemInfo1.widthFactor - 1.0F;
    } else {
      f1 = Float.MAX_VALUE;
    } 
    this.mLastOffset = f1;
    j = paramInt - 1;
    float f1 = f3;
    while (j >= 0) {
      paramItemInfo2 = this.mItems.get(j);
      while (i > paramItemInfo2.position) {
        f1 -= this.mAdapter.getPageWidth(i) + f2;
        i--;
      } 
      f1 -= paramItemInfo2.widthFactor + f2;
      paramItemInfo2.offset = f1;
      if (paramItemInfo2.position == 0)
        this.mFirstOffset = f1; 
      j--;
      i--;
    } 
    f1 = paramItemInfo1.offset + paramItemInfo1.widthFactor + f2;
    j = paramItemInfo1.position + 1;
    i = paramInt + 1;
    for (paramInt = j; i < k; paramInt++) {
      paramItemInfo1 = this.mItems.get(i);
      while (paramInt < paramItemInfo1.position) {
        f1 += this.mAdapter.getPageWidth(paramInt) + f2;
        paramInt++;
      } 
      if (paramItemInfo1.position == m)
        this.mLastOffset = paramItemInfo1.widthFactor + f1 - 1.0F; 
      paramItemInfo1.offset = f1;
      f1 += paramItemInfo1.widthFactor + f2;
      i++;
    } 
    this.mNeedCalculatePageOffsets = false;
  }
  
  private void completeScroll(boolean paramBoolean) {
    boolean bool;
    if (this.mScrollState == 2) {
      bool = true;
    } else {
      bool = false;
    } 
    if (bool) {
      setScrollingCacheEnabled(false);
      if (!this.mScroller.isFinished()) {
        this.mScroller.abortAnimation();
        int i = getScrollX();
        int j = getScrollY();
        int m = this.mScroller.getCurrX();
        int k = this.mScroller.getCurrY();
        if (i != m || j != k) {
          scrollTo(m, k);
          if (m != i)
            pageScrolled(m); 
        } 
      } 
    } 
    this.mPopulatePending = false;
    for (byte b = 0; b < this.mItems.size(); b++) {
      ItemInfo itemInfo = this.mItems.get(b);
      if (itemInfo.scrolling) {
        itemInfo.scrolling = false;
        bool = true;
      } 
    } 
    if (bool)
      if (paramBoolean) {
        ViewCompat.postOnAnimation((View)this, this.mEndScrollRunnable);
      } else {
        this.mEndScrollRunnable.run();
      }  
  }
  
  private int determineTargetPage(int paramInt1, float paramFloat, int paramInt2, int paramInt3) {
    if (Math.abs(paramInt3) > this.mFlingDistance && Math.abs(paramInt2) > this.mMinimumVelocity) {
      if (paramInt2 <= 0)
        paramInt1++; 
    } else {
      float f;
      if (paramInt1 >= this.mCurItem) {
        f = 0.4F;
      } else {
        f = 0.6F;
      } 
      paramInt1 += (int)(paramFloat + f);
    } 
    paramInt2 = paramInt1;
    if (this.mItems.size() > 0) {
      ItemInfo itemInfo1 = this.mItems.get(0);
      ArrayList<ItemInfo> arrayList = this.mItems;
      ItemInfo itemInfo2 = arrayList.get(arrayList.size() - 1);
      paramInt2 = Math.max(itemInfo1.position, Math.min(paramInt1, itemInfo2.position));
    } 
    return paramInt2;
  }
  
  private void dispatchOnPageScrolled(int paramInt1, float paramFloat, int paramInt2) {
    OnPageChangeListener onPageChangeListener2 = this.mOnPageChangeListener;
    if (onPageChangeListener2 != null)
      onPageChangeListener2.onPageScrolled(paramInt1, paramFloat, paramInt2); 
    List<OnPageChangeListener> list = this.mOnPageChangeListeners;
    if (list != null) {
      int i = list.size();
      for (byte b = 0; b < i; b++) {
        OnPageChangeListener onPageChangeListener = this.mOnPageChangeListeners.get(b);
        if (onPageChangeListener != null)
          onPageChangeListener.onPageScrolled(paramInt1, paramFloat, paramInt2); 
      } 
    } 
    OnPageChangeListener onPageChangeListener1 = this.mInternalPageChangeListener;
    if (onPageChangeListener1 != null)
      onPageChangeListener1.onPageScrolled(paramInt1, paramFloat, paramInt2); 
  }
  
  private void dispatchOnPageSelected(int paramInt) {
    OnPageChangeListener onPageChangeListener2 = this.mOnPageChangeListener;
    if (onPageChangeListener2 != null)
      onPageChangeListener2.onPageSelected(paramInt); 
    List<OnPageChangeListener> list = this.mOnPageChangeListeners;
    if (list != null) {
      int i = list.size();
      for (byte b = 0; b < i; b++) {
        OnPageChangeListener onPageChangeListener = this.mOnPageChangeListeners.get(b);
        if (onPageChangeListener != null)
          onPageChangeListener.onPageSelected(paramInt); 
      } 
    } 
    OnPageChangeListener onPageChangeListener1 = this.mInternalPageChangeListener;
    if (onPageChangeListener1 != null)
      onPageChangeListener1.onPageSelected(paramInt); 
  }
  
  private void dispatchOnScrollStateChanged(int paramInt) {
    OnPageChangeListener onPageChangeListener2 = this.mOnPageChangeListener;
    if (onPageChangeListener2 != null)
      onPageChangeListener2.onPageScrollStateChanged(paramInt); 
    List<OnPageChangeListener> list = this.mOnPageChangeListeners;
    if (list != null) {
      int i = list.size();
      for (byte b = 0; b < i; b++) {
        OnPageChangeListener onPageChangeListener = this.mOnPageChangeListeners.get(b);
        if (onPageChangeListener != null)
          onPageChangeListener.onPageScrollStateChanged(paramInt); 
      } 
    } 
    OnPageChangeListener onPageChangeListener1 = this.mInternalPageChangeListener;
    if (onPageChangeListener1 != null)
      onPageChangeListener1.onPageScrollStateChanged(paramInt); 
  }
  
  private void enableLayers(boolean paramBoolean) {
    int i = getChildCount();
    for (byte b = 0; b < i; b++) {
      boolean bool;
      if (paramBoolean) {
        bool = this.mPageTransformerLayerType;
      } else {
        bool = false;
      } 
      getChildAt(b).setLayerType(bool, null);
    } 
  }
  
  private void endDrag() {
    this.mIsBeingDragged = false;
    this.mIsUnableToDrag = false;
    VelocityTracker velocityTracker = this.mVelocityTracker;
    if (velocityTracker != null) {
      velocityTracker.recycle();
      this.mVelocityTracker = null;
    } 
  }
  
  private Rect getChildRectInPagerCoordinates(Rect paramRect, View paramView) {
    Rect rect = paramRect;
    if (paramRect == null)
      rect = new Rect(); 
    if (paramView == null) {
      rect.set(0, 0, 0, 0);
      return rect;
    } 
    rect.left = paramView.getLeft();
    rect.right = paramView.getRight();
    rect.top = paramView.getTop();
    rect.bottom = paramView.getBottom();
    ViewParent viewParent = paramView.getParent();
    while (viewParent instanceof ViewGroup && viewParent != this) {
      ViewGroup viewGroup = (ViewGroup)viewParent;
      rect.left += viewGroup.getLeft();
      rect.right += viewGroup.getRight();
      rect.top += viewGroup.getTop();
      rect.bottom += viewGroup.getBottom();
      ViewParent viewParent1 = viewGroup.getParent();
    } 
    return rect;
  }
  
  private int getClientWidth() {
    return getMeasuredWidth() - getPaddingLeft() - getPaddingRight();
  }
  
  private ItemInfo infoForCurrentScrollPosition() {
    float f1;
    float f2;
    int i = getClientWidth();
    float f4 = 0.0F;
    if (i > 0) {
      f1 = getScrollX() / i;
    } else {
      f1 = 0.0F;
    } 
    if (i > 0) {
      f2 = this.mPageMargin / i;
    } else {
      f2 = 0.0F;
    } 
    i = 0;
    boolean bool = true;
    ItemInfo itemInfo = null;
    int j = -1;
    float f3 = 0.0F;
    while (i < this.mItems.size()) {
      ItemInfo itemInfo2 = this.mItems.get(i);
      int k = i;
      ItemInfo itemInfo1 = itemInfo2;
      if (!bool) {
        int m = itemInfo2.position;
        j++;
        k = i;
        itemInfo1 = itemInfo2;
        if (m != j) {
          itemInfo1 = this.mTempItem;
          itemInfo1.offset = f4 + f3 + f2;
          itemInfo1.position = j;
          itemInfo1.widthFactor = this.mAdapter.getPageWidth(itemInfo1.position);
          k = i - 1;
        } 
      } 
      f4 = itemInfo1.offset;
      f3 = itemInfo1.widthFactor;
      if (bool || f1 >= f4) {
        if (f1 < f3 + f4 + f2 || k == this.mItems.size() - 1)
          return itemInfo1; 
        j = itemInfo1.position;
        f3 = itemInfo1.widthFactor;
        i = k + 1;
        bool = false;
        itemInfo = itemInfo1;
        continue;
      } 
      return itemInfo;
    } 
    return itemInfo;
  }
  
  private static boolean isDecorView(View paramView) {
    boolean bool;
    if (paramView.getClass().getAnnotation(DecorView.class) != null) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  private boolean isGutterDrag(float paramFloat1, float paramFloat2) {
    boolean bool;
    if ((paramFloat1 < this.mGutterSize && paramFloat2 > 0.0F) || (paramFloat1 > (getWidth() - this.mGutterSize) && paramFloat2 < 0.0F)) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  private void onSecondaryPointerUp(MotionEvent paramMotionEvent) {
    int i = paramMotionEvent.getActionIndex();
    if (paramMotionEvent.getPointerId(i) == this.mActivePointerId) {
      if (i == 0) {
        i = 1;
      } else {
        i = 0;
      } 
      this.mLastMotionX = paramMotionEvent.getX(i);
      this.mActivePointerId = paramMotionEvent.getPointerId(i);
      VelocityTracker velocityTracker = this.mVelocityTracker;
      if (velocityTracker != null)
        velocityTracker.clear(); 
    } 
  }
  
  private boolean pageScrolled(int paramInt) {
    if (this.mItems.size() == 0) {
      if (this.mFirstLayout)
        return false; 
      this.mCalledSuper = false;
      onPageScrolled(0, 0.0F, 0);
      if (this.mCalledSuper)
        return false; 
      throw new IllegalStateException("onPageScrolled did not call superclass implementation");
    } 
    ItemInfo itemInfo = infoForCurrentScrollPosition();
    int j = getClientWidth();
    int k = this.mPageMargin;
    float f2 = k;
    float f1 = j;
    f2 /= f1;
    int i = itemInfo.position;
    f1 = (paramInt / f1 - itemInfo.offset) / (itemInfo.widthFactor + f2);
    paramInt = (int)((j + k) * f1);
    this.mCalledSuper = false;
    onPageScrolled(i, f1, paramInt);
    if (this.mCalledSuper)
      return true; 
    throw new IllegalStateException("onPageScrolled did not call superclass implementation");
  }
  
  private boolean performDrag(float paramFloat) {
    boolean bool1;
    float f1 = this.mLastMotionX;
    this.mLastMotionX = paramFloat;
    float f2 = getScrollX() + f1 - paramFloat;
    float f3 = getClientWidth();
    paramFloat = this.mFirstOffset * f3;
    f1 = this.mLastOffset * f3;
    ArrayList<ItemInfo> arrayList1 = this.mItems;
    boolean bool3 = false;
    boolean bool2 = false;
    boolean bool4 = false;
    ItemInfo itemInfo1 = arrayList1.get(0);
    ArrayList<ItemInfo> arrayList2 = this.mItems;
    ItemInfo itemInfo2 = arrayList2.get(arrayList2.size() - 1);
    if (itemInfo1.position != 0) {
      paramFloat = itemInfo1.offset * f3;
      i = 0;
    } else {
      i = 1;
    } 
    if (itemInfo2.position != this.mAdapter.getCount() - 1) {
      f1 = itemInfo2.offset * f3;
      bool1 = false;
    } else {
      bool1 = true;
    } 
    if (f2 < paramFloat) {
      bool2 = bool4;
      if (i) {
        this.mLeftEdge.onPull(Math.abs(paramFloat - f2) / f3);
        bool2 = true;
      } 
    } else {
      paramFloat = f2;
      if (f2 > f1) {
        bool2 = bool3;
        if (bool1) {
          this.mRightEdge.onPull(Math.abs(f2 - f1) / f3);
          bool2 = true;
        } 
        paramFloat = f1;
      } 
    } 
    f1 = this.mLastMotionX;
    int i = (int)paramFloat;
    this.mLastMotionX = f1 + paramFloat - i;
    scrollTo(i, getScrollY());
    pageScrolled(i);
    return bool2;
  }
  
  private void recomputeScrollPosition(int paramInt1, int paramInt2, int paramInt3, int paramInt4) {
    if (paramInt2 > 0 && !this.mItems.isEmpty()) {
      if (!this.mScroller.isFinished()) {
        this.mScroller.setFinalX(getCurrentItem() * getClientWidth());
      } else {
        int m = getPaddingLeft();
        int k = getPaddingRight();
        int j = getPaddingLeft();
        int i = getPaddingRight();
        scrollTo((int)(getScrollX() / (paramInt2 - j - i + paramInt4) * (paramInt1 - m - k + paramInt3)), getScrollY());
      } 
    } else {
      float f;
      ItemInfo itemInfo = infoForPosition(this.mCurItem);
      if (itemInfo != null) {
        f = Math.min(itemInfo.offset, this.mLastOffset);
      } else {
        f = 0.0F;
      } 
      paramInt1 = (int)(f * (paramInt1 - getPaddingLeft() - getPaddingRight()));
      if (paramInt1 != getScrollX()) {
        completeScroll(false);
        scrollTo(paramInt1, getScrollY());
      } 
    } 
  }
  
  private void removeNonDecorViews() {
    for (int i = 0; i < getChildCount(); i = j + 1) {
      int j = i;
      if (!((LayoutParams)getChildAt(i).getLayoutParams()).isDecor) {
        removeViewAt(i);
        j = i - 1;
      } 
    } 
  }
  
  private void requestParentDisallowInterceptTouchEvent(boolean paramBoolean) {
    ViewParent viewParent = getParent();
    if (viewParent != null)
      viewParent.requestDisallowInterceptTouchEvent(paramBoolean); 
  }
  
  private boolean resetTouch() {
    this.mActivePointerId = -1;
    endDrag();
    this.mLeftEdge.onRelease();
    this.mRightEdge.onRelease();
    return (this.mLeftEdge.isFinished() || this.mRightEdge.isFinished());
  }
  
  private void scrollToItem(int paramInt1, boolean paramBoolean1, int paramInt2, boolean paramBoolean2) {
    boolean bool;
    ItemInfo itemInfo = infoForPosition(paramInt1);
    if (itemInfo != null) {
      bool = (int)(getClientWidth() * Math.max(this.mFirstOffset, Math.min(itemInfo.offset, this.mLastOffset)));
    } else {
      bool = false;
    } 
    if (paramBoolean1) {
      smoothScrollTo(bool, 0, paramInt2);
      if (paramBoolean2)
        dispatchOnPageSelected(paramInt1); 
    } else {
      if (paramBoolean2)
        dispatchOnPageSelected(paramInt1); 
      completeScroll(false);
      scrollTo(bool, 0);
      pageScrolled(bool);
    } 
  }
  
  private void setScrollingCacheEnabled(boolean paramBoolean) {
    if (this.mScrollingCacheEnabled != paramBoolean)
      this.mScrollingCacheEnabled = paramBoolean; 
  }
  
  private void sortChildDrawingOrder() {
    if (this.mDrawingOrder != 0) {
      ArrayList<View> arrayList = this.mDrawingOrderedChildren;
      if (arrayList == null) {
        this.mDrawingOrderedChildren = new ArrayList<>();
      } else {
        arrayList.clear();
      } 
      int i = getChildCount();
      for (byte b = 0; b < i; b++) {
        View view = getChildAt(b);
        this.mDrawingOrderedChildren.add(view);
      } 
      Collections.sort(this.mDrawingOrderedChildren, sPositionComparator);
    } 
  }
  
  public void addFocusables(ArrayList<View> paramArrayList, int paramInt1, int paramInt2) {
    int i = paramArrayList.size();
    int j = getDescendantFocusability();
    if (j != 393216)
      for (byte b = 0; b < getChildCount(); b++) {
        View view = getChildAt(b);
        if (view.getVisibility() == 0) {
          ItemInfo itemInfo = infoForChild(view);
          if (itemInfo != null && itemInfo.position == this.mCurItem)
            view.addFocusables(paramArrayList, paramInt1, paramInt2); 
        } 
      }  
    if (j != 262144 || i == paramArrayList.size()) {
      if (!isFocusable())
        return; 
      if ((paramInt2 & 0x1) == 1 && isInTouchMode() && !isFocusableInTouchMode())
        return; 
      if (paramArrayList != null)
        paramArrayList.add(this); 
    } 
  }
  
  ItemInfo addNewItem(int paramInt1, int paramInt2) {
    ItemInfo itemInfo = new ItemInfo();
    itemInfo.position = paramInt1;
    itemInfo.object = this.mAdapter.instantiateItem(this, paramInt1);
    itemInfo.widthFactor = this.mAdapter.getPageWidth(paramInt1);
    if (paramInt2 < 0 || paramInt2 >= this.mItems.size()) {
      this.mItems.add(itemInfo);
      return itemInfo;
    } 
    this.mItems.add(paramInt2, itemInfo);
    return itemInfo;
  }
  
  public void addOnAdapterChangeListener(OnAdapterChangeListener paramOnAdapterChangeListener) {
    if (this.mAdapterChangeListeners == null)
      this.mAdapterChangeListeners = new ArrayList<>(); 
    this.mAdapterChangeListeners.add(paramOnAdapterChangeListener);
  }
  
  public void addOnPageChangeListener(OnPageChangeListener paramOnPageChangeListener) {
    if (this.mOnPageChangeListeners == null)
      this.mOnPageChangeListeners = new ArrayList<>(); 
    this.mOnPageChangeListeners.add(paramOnPageChangeListener);
  }
  
  public void addTouchables(ArrayList<View> paramArrayList) {
    for (byte b = 0; b < getChildCount(); b++) {
      View view = getChildAt(b);
      if (view.getVisibility() == 0) {
        ItemInfo itemInfo = infoForChild(view);
        if (itemInfo != null && itemInfo.position == this.mCurItem)
          view.addTouchables(paramArrayList); 
      } 
    } 
  }
  
  public void addView(View paramView, int paramInt, ViewGroup.LayoutParams paramLayoutParams) {
    ViewGroup.LayoutParams layoutParams = paramLayoutParams;
    if (!checkLayoutParams(paramLayoutParams))
      layoutParams = generateLayoutParams(paramLayoutParams); 
    paramLayoutParams = layoutParams;
    ((LayoutParams)paramLayoutParams).isDecor |= isDecorView(paramView);
    if (this.mInLayout) {
      if (paramLayoutParams == null || !((LayoutParams)paramLayoutParams).isDecor) {
        ((LayoutParams)paramLayoutParams).needsMeasure = true;
        addViewInLayout(paramView, paramInt, layoutParams);
        return;
      } 
      throw new IllegalStateException("Cannot add pager decor view during layout");
    } 
    super.addView(paramView, paramInt, layoutParams);
  }
  
  public boolean arrowScroll(int paramInt) {
    // Byte code:
    //   0: aload_0
    //   1: invokevirtual findFocus : ()Landroid/view/View;
    //   4: astore #6
    //   6: aload #6
    //   8: aload_0
    //   9: if_acmpne -> 18
    //   12: aconst_null
    //   13: astore #5
    //   15: goto -> 167
    //   18: aload #6
    //   20: astore #5
    //   22: aload #6
    //   24: ifnull -> 167
    //   27: aload #6
    //   29: invokevirtual getParent : ()Landroid/view/ViewParent;
    //   32: astore #5
    //   34: aload #5
    //   36: instanceof android/view/ViewGroup
    //   39: ifeq -> 67
    //   42: aload #5
    //   44: aload_0
    //   45: if_acmpne -> 55
    //   48: aload #6
    //   50: astore #5
    //   52: goto -> 167
    //   55: aload #5
    //   57: invokeinterface getParent : ()Landroid/view/ViewParent;
    //   62: astore #5
    //   64: goto -> 34
    //   67: new java/lang/StringBuilder
    //   70: dup
    //   71: invokespecial <init> : ()V
    //   74: astore #7
    //   76: aload #7
    //   78: aload #6
    //   80: invokevirtual getClass : ()Ljava/lang/Class;
    //   83: invokevirtual getSimpleName : ()Ljava/lang/String;
    //   86: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   89: pop
    //   90: aload #6
    //   92: invokevirtual getParent : ()Landroid/view/ViewParent;
    //   95: astore #5
    //   97: aload #5
    //   99: instanceof android/view/ViewGroup
    //   102: ifeq -> 137
    //   105: aload #7
    //   107: ldc_w ' => '
    //   110: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   113: aload #5
    //   115: invokevirtual getClass : ()Ljava/lang/Class;
    //   118: invokevirtual getSimpleName : ()Ljava/lang/String;
    //   121: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   124: pop
    //   125: aload #5
    //   127: invokeinterface getParent : ()Landroid/view/ViewParent;
    //   132: astore #5
    //   134: goto -> 97
    //   137: ldc 'ViewPager'
    //   139: new java/lang/StringBuilder
    //   142: dup
    //   143: ldc_w 'arrowScroll tried to find focus based on non-child current focused view '
    //   146: invokespecial <init> : (Ljava/lang/String;)V
    //   149: aload #7
    //   151: invokevirtual toString : ()Ljava/lang/String;
    //   154: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   157: invokevirtual toString : ()Ljava/lang/String;
    //   160: invokestatic e : (Ljava/lang/String;Ljava/lang/String;)I
    //   163: pop
    //   164: goto -> 12
    //   167: invokestatic getInstance : ()Landroid/view/FocusFinder;
    //   170: aload_0
    //   171: aload #5
    //   173: iload_1
    //   174: invokevirtual findNextFocus : (Landroid/view/ViewGroup;Landroid/view/View;I)Landroid/view/View;
    //   177: astore #6
    //   179: aload #6
    //   181: ifnull -> 317
    //   184: aload #6
    //   186: aload #5
    //   188: if_acmpeq -> 317
    //   191: iload_1
    //   192: bipush #17
    //   194: if_icmpne -> 254
    //   197: aload_0
    //   198: aload_0
    //   199: getfield mTempRect : Landroid/graphics/Rect;
    //   202: aload #6
    //   204: invokespecial getChildRectInPagerCoordinates : (Landroid/graphics/Rect;Landroid/view/View;)Landroid/graphics/Rect;
    //   207: getfield left : I
    //   210: istore_3
    //   211: aload_0
    //   212: aload_0
    //   213: getfield mTempRect : Landroid/graphics/Rect;
    //   216: aload #5
    //   218: invokespecial getChildRectInPagerCoordinates : (Landroid/graphics/Rect;Landroid/view/View;)Landroid/graphics/Rect;
    //   221: getfield left : I
    //   224: istore_2
    //   225: aload #5
    //   227: ifnull -> 244
    //   230: iload_3
    //   231: iload_2
    //   232: if_icmplt -> 244
    //   235: aload_0
    //   236: invokevirtual pageLeft : ()Z
    //   239: istore #4
    //   241: goto -> 366
    //   244: aload #6
    //   246: invokevirtual requestFocus : ()Z
    //   249: istore #4
    //   251: goto -> 366
    //   254: iload_1
    //   255: bipush #66
    //   257: if_icmpne -> 345
    //   260: aload_0
    //   261: aload_0
    //   262: getfield mTempRect : Landroid/graphics/Rect;
    //   265: aload #6
    //   267: invokespecial getChildRectInPagerCoordinates : (Landroid/graphics/Rect;Landroid/view/View;)Landroid/graphics/Rect;
    //   270: getfield left : I
    //   273: istore_3
    //   274: aload_0
    //   275: aload_0
    //   276: getfield mTempRect : Landroid/graphics/Rect;
    //   279: aload #5
    //   281: invokespecial getChildRectInPagerCoordinates : (Landroid/graphics/Rect;Landroid/view/View;)Landroid/graphics/Rect;
    //   284: getfield left : I
    //   287: istore_2
    //   288: aload #5
    //   290: ifnull -> 307
    //   293: iload_3
    //   294: iload_2
    //   295: if_icmpgt -> 307
    //   298: aload_0
    //   299: invokevirtual pageRight : ()Z
    //   302: istore #4
    //   304: goto -> 366
    //   307: aload #6
    //   309: invokevirtual requestFocus : ()Z
    //   312: istore #4
    //   314: goto -> 366
    //   317: iload_1
    //   318: bipush #17
    //   320: if_icmpeq -> 360
    //   323: iload_1
    //   324: iconst_1
    //   325: if_icmpne -> 331
    //   328: goto -> 360
    //   331: iload_1
    //   332: bipush #66
    //   334: if_icmpeq -> 351
    //   337: iload_1
    //   338: iconst_2
    //   339: if_icmpne -> 345
    //   342: goto -> 351
    //   345: iconst_0
    //   346: istore #4
    //   348: goto -> 366
    //   351: aload_0
    //   352: invokevirtual pageRight : ()Z
    //   355: istore #4
    //   357: goto -> 366
    //   360: aload_0
    //   361: invokevirtual pageLeft : ()Z
    //   364: istore #4
    //   366: iload #4
    //   368: ifeq -> 379
    //   371: aload_0
    //   372: iload_1
    //   373: invokestatic getContantForFocusDirection : (I)I
    //   376: invokevirtual playSoundEffect : (I)V
    //   379: iload #4
    //   381: ireturn
  }
  
  public boolean beginFakeDrag() {
    if (this.mIsBeingDragged)
      return false; 
    this.mFakeDragging = true;
    setScrollState(1);
    this.mLastMotionX = 0.0F;
    this.mInitialMotionX = 0.0F;
    VelocityTracker velocityTracker = this.mVelocityTracker;
    if (velocityTracker == null) {
      this.mVelocityTracker = VelocityTracker.obtain();
    } else {
      velocityTracker.clear();
    } 
    long l = SystemClock.uptimeMillis();
    MotionEvent motionEvent = MotionEvent.obtain(l, l, 0, 0.0F, 0.0F, 0);
    this.mVelocityTracker.addMovement(motionEvent);
    motionEvent.recycle();
    this.mFakeDragBeginTime = l;
    return true;
  }
  
  protected boolean canScroll(View paramView, boolean paramBoolean, int paramInt1, int paramInt2, int paramInt3) {
    boolean bool1 = paramView instanceof ViewGroup;
    boolean bool = true;
    if (bool1) {
      ViewGroup viewGroup = (ViewGroup)paramView;
      int j = paramView.getScrollX();
      int k = paramView.getScrollY();
      for (int i = viewGroup.getChildCount() - 1; i >= 0; i--) {
        View view = viewGroup.getChildAt(i);
        int m = paramInt2 + j;
        if (m >= view.getLeft() && m < view.getRight()) {
          int n = paramInt3 + k;
          if (n >= view.getTop() && n < view.getBottom() && canScroll(view, true, paramInt1, m - view.getLeft(), n - view.getTop()))
            return true; 
        } 
      } 
    } 
    if (paramBoolean && paramView.canScrollHorizontally(-paramInt1)) {
      paramBoolean = bool;
    } else {
      paramBoolean = false;
    } 
    return paramBoolean;
  }
  
  public boolean canScrollHorizontally(int paramInt) {
    PagerAdapter pagerAdapter = this.mAdapter;
    boolean bool2 = false;
    boolean bool1 = false;
    if (pagerAdapter == null)
      return false; 
    int i = getClientWidth();
    int j = getScrollX();
    if (paramInt < 0) {
      if (j > (int)(i * this.mFirstOffset))
        bool1 = true; 
      return bool1;
    } 
    bool1 = bool2;
    if (paramInt > 0) {
      bool1 = bool2;
      if (j < (int)(i * this.mLastOffset))
        bool1 = true; 
    } 
    return bool1;
  }
  
  protected boolean checkLayoutParams(ViewGroup.LayoutParams paramLayoutParams) {
    boolean bool;
    if (paramLayoutParams instanceof LayoutParams && super.checkLayoutParams(paramLayoutParams)) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public void clearOnPageChangeListeners() {
    List<OnPageChangeListener> list = this.mOnPageChangeListeners;
    if (list != null)
      list.clear(); 
  }
  
  public void computeScroll() {
    this.mIsScrollStarted = true;
    if (!this.mScroller.isFinished() && this.mScroller.computeScrollOffset()) {
      int i = getScrollX();
      int j = getScrollY();
      int k = this.mScroller.getCurrX();
      int m = this.mScroller.getCurrY();
      if (i != k || j != m) {
        scrollTo(k, m);
        if (!pageScrolled(k)) {
          this.mScroller.abortAnimation();
          scrollTo(0, m);
        } 
      } 
      ViewCompat.postInvalidateOnAnimation((View)this);
      return;
    } 
    completeScroll(true);
  }
  
  void dataSetChanged() {
    Object object;
    byte b;
    int k;
    int n = this.mAdapter.getCount();
    this.mExpectedAdapterCount = n;
    if (this.mItems.size() < this.mOffscreenPageLimit * 2 + 1 && this.mItems.size() < n) {
      k = 1;
    } else {
      k = 0;
    } 
    int i = this.mCurItem;
    int j = 0;
    boolean bool = false;
    int m = k;
    while (j < this.mItems.size()) {
      ItemInfo itemInfo = this.mItems.get(j);
      int i2 = this.mAdapter.getItemPosition(itemInfo.object);
      if (i2 == -1) {
        k = i;
        int i3 = j;
        Object object1 = object;
        continue;
      } 
      if (i2 == -2) {
        byte b2;
        this.mItems.remove(j);
        m = j - 1;
        Object object1 = object;
        if (object == null) {
          this.mAdapter.startUpdate(this);
          b2 = 1;
        } 
        this.mAdapter.destroyItem(this, itemInfo.position, itemInfo.object);
        j = m;
        b = b2;
        if (this.mCurItem == itemInfo.position) {
          i = Math.max(0, Math.min(this.mCurItem, n - 1));
          b = b2;
          j = m;
        } 
      } else {
        k = i;
        int i3 = j;
        byte b2 = b;
        if (itemInfo.position != i2) {
          if (itemInfo.position == this.mCurItem)
            i = i2; 
          itemInfo.position = i2;
        } else {
          continue;
        } 
      } 
      m = 1;
      k = i;
      int i1 = j;
      byte b1 = b;
      continue;
      j = SYNTHETIC_LOCAL_VARIABLE_7 + 1;
      i = k;
      object = SYNTHETIC_LOCAL_VARIABLE_6;
    } 
    if (b)
      this.mAdapter.finishUpdate(this); 
    Collections.sort(this.mItems, COMPARATOR);
    if (m != 0) {
      j = getChildCount();
      for (b = 0; b < j; b++) {
        LayoutParams layoutParams = (LayoutParams)getChildAt(b).getLayoutParams();
        if (!layoutParams.isDecor)
          layoutParams.widthFactor = 0.0F; 
      } 
      setCurrentItemInternal(i, false, true);
      requestLayout();
    } 
  }
  
  public boolean dispatchKeyEvent(KeyEvent paramKeyEvent) {
    return (super.dispatchKeyEvent(paramKeyEvent) || executeKeyEvent(paramKeyEvent));
  }
  
  public boolean dispatchPopulateAccessibilityEvent(AccessibilityEvent paramAccessibilityEvent) {
    if (paramAccessibilityEvent.getEventType() == 4096)
      return super.dispatchPopulateAccessibilityEvent(paramAccessibilityEvent); 
    int i = getChildCount();
    for (byte b = 0; b < i; b++) {
      View view = getChildAt(b);
      if (view.getVisibility() == 0) {
        ItemInfo itemInfo = infoForChild(view);
        if (itemInfo != null && itemInfo.position == this.mCurItem && view.dispatchPopulateAccessibilityEvent(paramAccessibilityEvent))
          return true; 
      } 
    } 
    return false;
  }
  
  float distanceInfluenceForSnapDuration(float paramFloat) {
    return (float)Math.sin(((paramFloat - 0.5F) * 0.47123894F));
  }
  
  public void draw(Canvas paramCanvas) {
    // Byte code:
    //   0: aload_0
    //   1: aload_1
    //   2: invokespecial draw : (Landroid/graphics/Canvas;)V
    //   5: aload_0
    //   6: invokevirtual getOverScrollMode : ()I
    //   9: istore_2
    //   10: iconst_0
    //   11: istore #8
    //   13: iconst_0
    //   14: istore #7
    //   16: iload_2
    //   17: ifeq -> 65
    //   20: iload_2
    //   21: iconst_1
    //   22: if_icmpne -> 48
    //   25: aload_0
    //   26: getfield mAdapter : Landroidx/viewpager/widget/PagerAdapter;
    //   29: astore #9
    //   31: aload #9
    //   33: ifnull -> 48
    //   36: aload #9
    //   38: invokevirtual getCount : ()I
    //   41: iconst_1
    //   42: if_icmple -> 48
    //   45: goto -> 65
    //   48: aload_0
    //   49: getfield mLeftEdge : Landroid/widget/EdgeEffect;
    //   52: invokevirtual finish : ()V
    //   55: aload_0
    //   56: getfield mRightEdge : Landroid/widget/EdgeEffect;
    //   59: invokevirtual finish : ()V
    //   62: goto -> 257
    //   65: aload_0
    //   66: getfield mLeftEdge : Landroid/widget/EdgeEffect;
    //   69: invokevirtual isFinished : ()Z
    //   72: ifne -> 153
    //   75: aload_1
    //   76: invokevirtual save : ()I
    //   79: istore_2
    //   80: aload_0
    //   81: invokevirtual getHeight : ()I
    //   84: aload_0
    //   85: invokevirtual getPaddingTop : ()I
    //   88: isub
    //   89: aload_0
    //   90: invokevirtual getPaddingBottom : ()I
    //   93: isub
    //   94: istore #4
    //   96: aload_0
    //   97: invokevirtual getWidth : ()I
    //   100: istore_3
    //   101: aload_1
    //   102: ldc_w 270.0
    //   105: invokevirtual rotate : (F)V
    //   108: aload_1
    //   109: iload #4
    //   111: ineg
    //   112: aload_0
    //   113: invokevirtual getPaddingTop : ()I
    //   116: iadd
    //   117: i2f
    //   118: aload_0
    //   119: getfield mFirstOffset : F
    //   122: iload_3
    //   123: i2f
    //   124: fmul
    //   125: invokevirtual translate : (FF)V
    //   128: aload_0
    //   129: getfield mLeftEdge : Landroid/widget/EdgeEffect;
    //   132: iload #4
    //   134: iload_3
    //   135: invokevirtual setSize : (II)V
    //   138: aload_0
    //   139: getfield mLeftEdge : Landroid/widget/EdgeEffect;
    //   142: aload_1
    //   143: invokevirtual draw : (Landroid/graphics/Canvas;)Z
    //   146: istore #7
    //   148: aload_1
    //   149: iload_2
    //   150: invokevirtual restoreToCount : (I)V
    //   153: iload #7
    //   155: istore #8
    //   157: aload_0
    //   158: getfield mRightEdge : Landroid/widget/EdgeEffect;
    //   161: invokevirtual isFinished : ()Z
    //   164: ifne -> 257
    //   167: aload_1
    //   168: invokevirtual save : ()I
    //   171: istore_3
    //   172: aload_0
    //   173: invokevirtual getWidth : ()I
    //   176: istore #6
    //   178: aload_0
    //   179: invokevirtual getHeight : ()I
    //   182: istore #4
    //   184: aload_0
    //   185: invokevirtual getPaddingTop : ()I
    //   188: istore #5
    //   190: aload_0
    //   191: invokevirtual getPaddingBottom : ()I
    //   194: istore_2
    //   195: aload_1
    //   196: ldc_w 90.0
    //   199: invokevirtual rotate : (F)V
    //   202: aload_1
    //   203: aload_0
    //   204: invokevirtual getPaddingTop : ()I
    //   207: ineg
    //   208: i2f
    //   209: aload_0
    //   210: getfield mLastOffset : F
    //   213: fconst_1
    //   214: fadd
    //   215: fneg
    //   216: iload #6
    //   218: i2f
    //   219: fmul
    //   220: invokevirtual translate : (FF)V
    //   223: aload_0
    //   224: getfield mRightEdge : Landroid/widget/EdgeEffect;
    //   227: iload #4
    //   229: iload #5
    //   231: isub
    //   232: iload_2
    //   233: isub
    //   234: iload #6
    //   236: invokevirtual setSize : (II)V
    //   239: iload #7
    //   241: aload_0
    //   242: getfield mRightEdge : Landroid/widget/EdgeEffect;
    //   245: aload_1
    //   246: invokevirtual draw : (Landroid/graphics/Canvas;)Z
    //   249: ior
    //   250: istore #8
    //   252: aload_1
    //   253: iload_3
    //   254: invokevirtual restoreToCount : (I)V
    //   257: iload #8
    //   259: ifeq -> 266
    //   262: aload_0
    //   263: invokestatic postInvalidateOnAnimation : (Landroid/view/View;)V
    //   266: return
  }
  
  protected void drawableStateChanged() {
    super.drawableStateChanged();
    Drawable drawable = this.mMarginDrawable;
    if (drawable != null && drawable.isStateful())
      drawable.setState(getDrawableState()); 
  }
  
  public void endFakeDrag() {
    if (this.mFakeDragging) {
      if (this.mAdapter != null) {
        VelocityTracker velocityTracker = this.mVelocityTracker;
        velocityTracker.computeCurrentVelocity(1000, this.mMaximumVelocity);
        int k = (int)velocityTracker.getXVelocity(this.mActivePointerId);
        this.mPopulatePending = true;
        int i = getClientWidth();
        int j = getScrollX();
        ItemInfo itemInfo = infoForCurrentScrollPosition();
        setCurrentItemInternal(determineTargetPage(itemInfo.position, (j / i - itemInfo.offset) / itemInfo.widthFactor, k, (int)(this.mLastMotionX - this.mInitialMotionX)), true, true, k);
      } 
      endDrag();
      this.mFakeDragging = false;
      return;
    } 
    throw new IllegalStateException("No fake drag in progress. Call beginFakeDrag first.");
  }
  
  public boolean executeKeyEvent(KeyEvent paramKeyEvent) {
    // Byte code:
    //   0: aload_1
    //   1: invokevirtual getAction : ()I
    //   4: ifne -> 118
    //   7: aload_1
    //   8: invokevirtual getKeyCode : ()I
    //   11: istore_2
    //   12: iload_2
    //   13: bipush #21
    //   15: if_icmpeq -> 92
    //   18: iload_2
    //   19: bipush #22
    //   21: if_icmpeq -> 66
    //   24: iload_2
    //   25: bipush #61
    //   27: if_icmpeq -> 33
    //   30: goto -> 118
    //   33: aload_1
    //   34: invokevirtual hasNoModifiers : ()Z
    //   37: ifeq -> 49
    //   40: aload_0
    //   41: iconst_2
    //   42: invokevirtual arrowScroll : (I)Z
    //   45: istore_3
    //   46: goto -> 120
    //   49: aload_1
    //   50: iconst_1
    //   51: invokevirtual hasModifiers : (I)Z
    //   54: ifeq -> 118
    //   57: aload_0
    //   58: iconst_1
    //   59: invokevirtual arrowScroll : (I)Z
    //   62: istore_3
    //   63: goto -> 120
    //   66: aload_1
    //   67: iconst_2
    //   68: invokevirtual hasModifiers : (I)Z
    //   71: ifeq -> 82
    //   74: aload_0
    //   75: invokevirtual pageRight : ()Z
    //   78: istore_3
    //   79: goto -> 120
    //   82: aload_0
    //   83: bipush #66
    //   85: invokevirtual arrowScroll : (I)Z
    //   88: istore_3
    //   89: goto -> 120
    //   92: aload_1
    //   93: iconst_2
    //   94: invokevirtual hasModifiers : (I)Z
    //   97: ifeq -> 108
    //   100: aload_0
    //   101: invokevirtual pageLeft : ()Z
    //   104: istore_3
    //   105: goto -> 120
    //   108: aload_0
    //   109: bipush #17
    //   111: invokevirtual arrowScroll : (I)Z
    //   114: istore_3
    //   115: goto -> 120
    //   118: iconst_0
    //   119: istore_3
    //   120: iload_3
    //   121: ireturn
  }
  
  public void fakeDragBy(float paramFloat) {
    if (this.mFakeDragging) {
      if (this.mAdapter == null)
        return; 
      this.mLastMotionX += paramFloat;
      float f2 = getScrollX() - paramFloat;
      float f3 = getClientWidth();
      paramFloat = this.mFirstOffset * f3;
      float f1 = this.mLastOffset * f3;
      ItemInfo itemInfo1 = this.mItems.get(0);
      ArrayList<ItemInfo> arrayList = this.mItems;
      ItemInfo itemInfo2 = arrayList.get(arrayList.size() - 1);
      if (itemInfo1.position != 0)
        paramFloat = itemInfo1.offset * f3; 
      if (itemInfo2.position != this.mAdapter.getCount() - 1)
        f1 = itemInfo2.offset * f3; 
      if (f2 >= paramFloat) {
        paramFloat = f2;
        if (f2 > f1)
          paramFloat = f1; 
      } 
      f1 = this.mLastMotionX;
      int i = (int)paramFloat;
      this.mLastMotionX = f1 + paramFloat - i;
      scrollTo(i, getScrollY());
      pageScrolled(i);
      long l = SystemClock.uptimeMillis();
      MotionEvent motionEvent = MotionEvent.obtain(this.mFakeDragBeginTime, l, 2, this.mLastMotionX, 0.0F, 0);
      this.mVelocityTracker.addMovement(motionEvent);
      motionEvent.recycle();
      return;
    } 
    throw new IllegalStateException("No fake drag in progress. Call beginFakeDrag first.");
  }
  
  protected ViewGroup.LayoutParams generateDefaultLayoutParams() {
    return new LayoutParams();
  }
  
  public ViewGroup.LayoutParams generateLayoutParams(AttributeSet paramAttributeSet) {
    return new LayoutParams(getContext(), paramAttributeSet);
  }
  
  protected ViewGroup.LayoutParams generateLayoutParams(ViewGroup.LayoutParams paramLayoutParams) {
    return generateDefaultLayoutParams();
  }
  
  public PagerAdapter getAdapter() {
    return this.mAdapter;
  }
  
  protected int getChildDrawingOrder(int paramInt1, int paramInt2) {
    int i = paramInt2;
    if (this.mDrawingOrder == 2)
      i = paramInt1 - 1 - paramInt2; 
    return ((LayoutParams)((View)this.mDrawingOrderedChildren.get(i)).getLayoutParams()).childIndex;
  }
  
  public int getCurrentItem() {
    return this.mCurItem;
  }
  
  public int getOffscreenPageLimit() {
    return this.mOffscreenPageLimit;
  }
  
  public int getPageMargin() {
    return this.mPageMargin;
  }
  
  ItemInfo infoForAnyChild(View paramView) {
    while (true) {
      ViewParent viewParent = paramView.getParent();
      if (viewParent != this) {
        if (viewParent != null) {
          if (!(viewParent instanceof View))
            return null; 
          paramView = (View)viewParent;
          continue;
        } 
        continue;
      } 
      return infoForChild(paramView);
    } 
  }
  
  ItemInfo infoForChild(View paramView) {
    for (byte b = 0; b < this.mItems.size(); b++) {
      ItemInfo itemInfo = this.mItems.get(b);
      if (this.mAdapter.isViewFromObject(paramView, itemInfo.object))
        return itemInfo; 
    } 
    return null;
  }
  
  ItemInfo infoForPosition(int paramInt) {
    for (byte b = 0; b < this.mItems.size(); b++) {
      ItemInfo itemInfo = this.mItems.get(b);
      if (itemInfo.position == paramInt)
        return itemInfo; 
    } 
    return null;
  }
  
  void initViewPager() {
    setWillNotDraw(false);
    setDescendantFocusability(262144);
    setFocusable(true);
    Context context = getContext();
    this.mScroller = new Scroller(context, sInterpolator);
    ViewConfiguration viewConfiguration = ViewConfiguration.get(context);
    float f = (context.getResources().getDisplayMetrics()).density;
    this.mTouchSlop = viewConfiguration.getScaledPagingTouchSlop();
    this.mMinimumVelocity = (int)(400.0F * f);
    this.mMaximumVelocity = viewConfiguration.getScaledMaximumFlingVelocity();
    this.mLeftEdge = new EdgeEffect(context);
    this.mRightEdge = new EdgeEffect(context);
    this.mFlingDistance = (int)(25.0F * f);
    this.mCloseEnough = (int)(2.0F * f);
    this.mDefaultGutterSize = (int)(f * 16.0F);
    ViewCompat.setAccessibilityDelegate((View)this, new MyAccessibilityDelegate());
    if (ViewCompat.getImportantForAccessibility((View)this) == 0)
      ViewCompat.setImportantForAccessibility((View)this, 1); 
    ViewCompat.setOnApplyWindowInsetsListener((View)this, new OnApplyWindowInsetsListener() {
          private final Rect mTempRect = new Rect();
          
          final ViewPager this$0;
          
          public WindowInsetsCompat onApplyWindowInsets(View param1View, WindowInsetsCompat param1WindowInsetsCompat) {
            param1WindowInsetsCompat = ViewCompat.onApplyWindowInsets(param1View, param1WindowInsetsCompat);
            if (param1WindowInsetsCompat.isConsumed())
              return param1WindowInsetsCompat; 
            Rect rect = this.mTempRect;
            rect.left = param1WindowInsetsCompat.getSystemWindowInsetLeft();
            rect.top = param1WindowInsetsCompat.getSystemWindowInsetTop();
            rect.right = param1WindowInsetsCompat.getSystemWindowInsetRight();
            rect.bottom = param1WindowInsetsCompat.getSystemWindowInsetBottom();
            int i = ViewPager.this.getChildCount();
            for (byte b = 0; b < i; b++) {
              WindowInsetsCompat windowInsetsCompat = ViewCompat.dispatchApplyWindowInsets(ViewPager.this.getChildAt(b), param1WindowInsetsCompat);
              rect.left = Math.min(windowInsetsCompat.getSystemWindowInsetLeft(), rect.left);
              rect.top = Math.min(windowInsetsCompat.getSystemWindowInsetTop(), rect.top);
              rect.right = Math.min(windowInsetsCompat.getSystemWindowInsetRight(), rect.right);
              rect.bottom = Math.min(windowInsetsCompat.getSystemWindowInsetBottom(), rect.bottom);
            } 
            return param1WindowInsetsCompat.replaceSystemWindowInsets(rect.left, rect.top, rect.right, rect.bottom);
          }
        });
  }
  
  public boolean isFakeDragging() {
    return this.mFakeDragging;
  }
  
  protected void onAttachedToWindow() {
    super.onAttachedToWindow();
    this.mFirstLayout = true;
  }
  
  protected void onDetachedFromWindow() {
    removeCallbacks(this.mEndScrollRunnable);
    Scroller scroller = this.mScroller;
    if (scroller != null && !scroller.isFinished())
      this.mScroller.abortAnimation(); 
    super.onDetachedFromWindow();
  }
  
  protected void onDraw(Canvas paramCanvas) {
    super.onDraw(paramCanvas);
    if (this.mPageMargin > 0 && this.mMarginDrawable != null && this.mItems.size() > 0 && this.mAdapter != null) {
      int m = getScrollX();
      int n = getWidth();
      float f1 = this.mPageMargin;
      float f3 = n;
      float f2 = f1 / f3;
      ArrayList<ItemInfo> arrayList = this.mItems;
      byte b = 0;
      ItemInfo itemInfo = arrayList.get(0);
      f1 = itemInfo.offset;
      int k = this.mItems.size();
      int i = itemInfo.position;
      int j = ((ItemInfo)this.mItems.get(k - 1)).position;
      while (i < j) {
        float f;
        ItemInfo itemInfo1;
        while (i > itemInfo.position && b < k) {
          ArrayList<ItemInfo> arrayList1 = this.mItems;
          itemInfo1 = arrayList1.get(++b);
        } 
        if (i == itemInfo1.position) {
          f = (itemInfo1.offset + itemInfo1.widthFactor) * f3;
          f1 = itemInfo1.offset + itemInfo1.widthFactor + f2;
        } else {
          float f4 = this.mAdapter.getPageWidth(i);
          f = f1 + f4 + f2;
          f4 = (f1 + f4) * f3;
          f1 = f;
          f = f4;
        } 
        if (this.mPageMargin + f > m) {
          this.mMarginDrawable.setBounds(Math.round(f), this.mTopPageBounds, Math.round(this.mPageMargin + f), this.mBottomPageBounds);
          this.mMarginDrawable.draw(paramCanvas);
        } 
        if (f > (m + n))
          break; 
        i++;
      } 
    } 
  }
  
  public boolean onInterceptTouchEvent(MotionEvent paramMotionEvent) {
    int i = paramMotionEvent.getAction() & 0xFF;
    if (i == 3 || i == 1) {
      resetTouch();
      return false;
    } 
    if (i != 0) {
      if (this.mIsBeingDragged)
        return true; 
      if (this.mIsUnableToDrag)
        return false; 
    } 
    if (i != 0) {
      if (i != 2) {
        if (i == 6)
          onSecondaryPointerUp(paramMotionEvent); 
      } else {
        i = this.mActivePointerId;
        if (i != -1) {
          i = paramMotionEvent.findPointerIndex(i);
          float f3 = paramMotionEvent.getX(i);
          float f5 = f3 - this.mLastMotionX;
          float f1 = Math.abs(f5);
          float f2 = paramMotionEvent.getY(i);
          float f4 = Math.abs(f2 - this.mInitialMotionY);
          int j = f5 cmp 0.0F;
          if (j != 0 && !isGutterDrag(this.mLastMotionX, f5) && canScroll((View)this, false, (int)f5, (int)f3, (int)f2)) {
            this.mLastMotionX = f3;
            this.mLastMotionY = f2;
            this.mIsUnableToDrag = true;
            return false;
          } 
          i = this.mTouchSlop;
          if (f1 > i && f1 * 0.5F > f4) {
            this.mIsBeingDragged = true;
            requestParentDisallowInterceptTouchEvent(true);
            setScrollState(1);
            f1 = this.mInitialMotionX;
            f4 = this.mTouchSlop;
            if (j > 0) {
              f1 += f4;
            } else {
              f1 -= f4;
            } 
            this.mLastMotionX = f1;
            this.mLastMotionY = f2;
            setScrollingCacheEnabled(true);
          } else if (f4 > i) {
            this.mIsUnableToDrag = true;
          } 
          if (this.mIsBeingDragged && performDrag(f3))
            ViewCompat.postInvalidateOnAnimation((View)this); 
        } 
      } 
    } else {
      float f = paramMotionEvent.getX();
      this.mInitialMotionX = f;
      this.mLastMotionX = f;
      f = paramMotionEvent.getY();
      this.mInitialMotionY = f;
      this.mLastMotionY = f;
      this.mActivePointerId = paramMotionEvent.getPointerId(0);
      this.mIsUnableToDrag = false;
      this.mIsScrollStarted = true;
      this.mScroller.computeScrollOffset();
      if (this.mScrollState == 2 && Math.abs(this.mScroller.getFinalX() - this.mScroller.getCurrX()) > this.mCloseEnough) {
        this.mScroller.abortAnimation();
        this.mPopulatePending = false;
        populate();
        this.mIsBeingDragged = true;
        requestParentDisallowInterceptTouchEvent(true);
        setScrollState(1);
      } else {
        completeScroll(false);
        this.mIsBeingDragged = false;
      } 
    } 
    if (this.mVelocityTracker == null)
      this.mVelocityTracker = VelocityTracker.obtain(); 
    this.mVelocityTracker.addMovement(paramMotionEvent);
    return this.mIsBeingDragged;
  }
  
  protected void onLayout(boolean paramBoolean, int paramInt1, int paramInt2, int paramInt3, int paramInt4) {
    int k = getChildCount();
    int m = paramInt3 - paramInt1;
    int n = paramInt4 - paramInt2;
    paramInt2 = getPaddingLeft();
    paramInt1 = getPaddingTop();
    paramInt4 = getPaddingRight();
    paramInt3 = getPaddingBottom();
    int i1 = getScrollX();
    int j = 0;
    int i;
    for (i = 0; j < k; i = i2) {
      View view = getChildAt(j);
      int i6 = paramInt2;
      int i5 = paramInt1;
      int i4 = paramInt4;
      int i3 = paramInt3;
      int i2 = i;
      if (view.getVisibility() != 8) {
        LayoutParams layoutParams = (LayoutParams)view.getLayoutParams();
        i6 = paramInt2;
        i5 = paramInt1;
        i4 = paramInt4;
        i3 = paramInt3;
        i2 = i;
        if (layoutParams.isDecor) {
          i2 = layoutParams.gravity & 0x7;
          i4 = layoutParams.gravity & 0x70;
          if (i2 != 1) {
            if (i2 != 3) {
              if (i2 != 5) {
                i2 = paramInt2;
                i3 = paramInt2;
                paramInt2 = i2;
              } else {
                i2 = m - paramInt4 - view.getMeasuredWidth();
                paramInt4 += view.getMeasuredWidth();
                i3 = i2;
              } 
            } else {
              i2 = view.getMeasuredWidth() + paramInt2;
              i3 = paramInt2;
              paramInt2 = i2;
            } 
          } else {
            i2 = Math.max((m - view.getMeasuredWidth()) / 2, paramInt2);
            i3 = i2;
          } 
          if (i4 != 16) {
            if (i4 != 48) {
              if (i4 != 80) {
                i4 = paramInt1;
                i2 = paramInt1;
                paramInt1 = i4;
              } else {
                i2 = n - paramInt3 - view.getMeasuredHeight();
                paramInt3 += view.getMeasuredHeight();
              } 
            } else {
              i4 = view.getMeasuredHeight() + paramInt1;
              i2 = paramInt1;
              paramInt1 = i4;
            } 
          } else {
            i2 = Math.max((n - view.getMeasuredHeight()) / 2, paramInt1);
          } 
          i3 += i1;
          view.layout(i3, i2, view.getMeasuredWidth() + i3, i2 + view.getMeasuredHeight());
          i2 = i + 1;
          i3 = paramInt3;
          i4 = paramInt4;
          i5 = paramInt1;
          i6 = paramInt2;
        } 
      } 
      j++;
      paramInt2 = i6;
      paramInt1 = i5;
      paramInt4 = i4;
      paramInt3 = i3;
    } 
    for (byte b = 0; b < k; b++) {
      View view = getChildAt(b);
      if (view.getVisibility() != 8) {
        LayoutParams layoutParams = (LayoutParams)view.getLayoutParams();
        if (!layoutParams.isDecor) {
          ItemInfo itemInfo = infoForChild(view);
          if (itemInfo != null) {
            float f = (m - paramInt2 - paramInt4);
            j = (int)(itemInfo.offset * f) + paramInt2;
            if (layoutParams.needsMeasure) {
              layoutParams.needsMeasure = false;
              view.measure(View.MeasureSpec.makeMeasureSpec((int)(f * layoutParams.widthFactor), 1073741824), View.MeasureSpec.makeMeasureSpec(n - paramInt1 - paramInt3, 1073741824));
            } 
            view.layout(j, paramInt1, view.getMeasuredWidth() + j, view.getMeasuredHeight() + paramInt1);
          } 
        } 
      } 
    } 
    this.mTopPageBounds = paramInt1;
    this.mBottomPageBounds = n - paramInt3;
    this.mDecorChildCount = i;
    if (this.mFirstLayout)
      scrollToItem(this.mCurItem, false, 0, false); 
    this.mFirstLayout = false;
  }
  
  protected void onMeasure(int paramInt1, int paramInt2) {
    setMeasuredDimension(getDefaultSize(0, paramInt1), getDefaultSize(0, paramInt2));
    paramInt1 = getMeasuredWidth();
    this.mGutterSize = Math.min(paramInt1 / 10, this.mDefaultGutterSize);
    paramInt1 = paramInt1 - getPaddingLeft() - getPaddingRight();
    paramInt2 = getMeasuredHeight() - getPaddingTop() - getPaddingBottom();
    int i = getChildCount();
    byte b = 0;
    while (true) {
      int k = 1;
      int m = 1073741824;
      if (b < i) {
        View view = getChildAt(b);
        int i1 = paramInt1;
        int n = paramInt2;
        if (view.getVisibility() != 8) {
          LayoutParams layoutParams = (LayoutParams)view.getLayoutParams();
          i1 = paramInt1;
          n = paramInt2;
          if (layoutParams != null) {
            i1 = paramInt1;
            n = paramInt2;
            if (layoutParams.isDecor) {
              boolean bool;
              n = layoutParams.gravity & 0x7;
              i1 = layoutParams.gravity & 0x70;
              if (i1 == 48 || i1 == 80) {
                bool = true;
              } else {
                bool = false;
              } 
              int i2 = k;
              if (n != 3)
                if (n == 5) {
                  i2 = k;
                } else {
                  i2 = 0;
                }  
              i1 = Integer.MIN_VALUE;
              if (bool) {
                n = Integer.MIN_VALUE;
                i1 = 1073741824;
              } else if (i2) {
                n = 1073741824;
              } else {
                n = Integer.MIN_VALUE;
              } 
              if (layoutParams.width != -2) {
                if (layoutParams.width != -1) {
                  i1 = layoutParams.width;
                } else {
                  i1 = paramInt1;
                } 
                int i3 = 1073741824;
                k = i1;
                i1 = i3;
              } else {
                k = paramInt1;
              } 
              if (layoutParams.height != -2) {
                if (layoutParams.height != -1) {
                  n = layoutParams.height;
                } else {
                  n = paramInt2;
                } 
              } else {
                int i3 = paramInt2;
                m = n;
                n = i3;
              } 
              view.measure(View.MeasureSpec.makeMeasureSpec(k, i1), View.MeasureSpec.makeMeasureSpec(n, m));
              if (bool) {
                n = paramInt2 - view.getMeasuredHeight();
                i1 = paramInt1;
              } else {
                i1 = paramInt1;
                n = paramInt2;
                if (i2 != 0) {
                  i1 = paramInt1 - view.getMeasuredWidth();
                  n = paramInt2;
                } 
              } 
            } 
          } 
        } 
        b++;
        paramInt1 = i1;
        paramInt2 = n;
        continue;
      } 
      this.mChildWidthMeasureSpec = View.MeasureSpec.makeMeasureSpec(paramInt1, 1073741824);
      this.mChildHeightMeasureSpec = View.MeasureSpec.makeMeasureSpec(paramInt2, 1073741824);
      this.mInLayout = true;
      populate();
      paramInt2 = 0;
      this.mInLayout = false;
      int j = getChildCount();
      while (paramInt2 < j) {
        View view = getChildAt(paramInt2);
        if (view.getVisibility() != 8) {
          LayoutParams layoutParams = (LayoutParams)view.getLayoutParams();
          if (layoutParams == null || !layoutParams.isDecor)
            view.measure(View.MeasureSpec.makeMeasureSpec((int)(paramInt1 * layoutParams.widthFactor), 1073741824), this.mChildHeightMeasureSpec); 
        } 
        paramInt2++;
      } 
      return;
    } 
  }
  
  protected void onPageScrolled(int paramInt1, float paramFloat, int paramInt2) {
    int i = this.mDecorChildCount;
    boolean bool = false;
    if (i > 0) {
      int n = getScrollX();
      i = getPaddingLeft();
      int j = getPaddingRight();
      int m = getWidth();
      int k = getChildCount();
      for (byte b = 0; b < k; b++) {
        View view = getChildAt(b);
        LayoutParams layoutParams = (LayoutParams)view.getLayoutParams();
        if (layoutParams.isDecor) {
          int i1 = layoutParams.gravity & 0x7;
          if (i1 != 1) {
            if (i1 != 3) {
              if (i1 != 5) {
                int i2 = i;
                i1 = i;
                i = i2;
              } else {
                i1 = m - j - view.getMeasuredWidth();
                j += view.getMeasuredWidth();
              } 
            } else {
              int i2 = view.getWidth() + i;
              i1 = i;
              i = i2;
            } 
          } else {
            i1 = Math.max((m - view.getMeasuredWidth()) / 2, i);
          } 
          i1 = i1 + n - view.getLeft();
          if (i1 != 0)
            view.offsetLeftAndRight(i1); 
        } 
      } 
    } 
    dispatchOnPageScrolled(paramInt1, paramFloat, paramInt2);
    if (this.mPageTransformer != null) {
      i = getScrollX();
      paramInt2 = getChildCount();
      for (paramInt1 = bool; paramInt1 < paramInt2; paramInt1++) {
        View view = getChildAt(paramInt1);
        if (!((LayoutParams)view.getLayoutParams()).isDecor) {
          paramFloat = (view.getLeft() - i) / getClientWidth();
          this.mPageTransformer.transformPage(view, paramFloat);
        } 
      } 
    } 
    this.mCalledSuper = true;
  }
  
  protected boolean onRequestFocusInDescendants(int paramInt, Rect paramRect) {
    int i;
    byte b;
    int j = getChildCount();
    if ((paramInt & 0x2) != 0) {
      i = 0;
      b = 1;
    } else {
      i = j - 1;
      j = -1;
      b = -1;
    } 
    while (i != j) {
      View view = getChildAt(i);
      if (view.getVisibility() == 0) {
        ItemInfo itemInfo = infoForChild(view);
        if (itemInfo != null && itemInfo.position == this.mCurItem && view.requestFocus(paramInt, paramRect))
          return true; 
      } 
      i += b;
    } 
    return false;
  }
  
  public void onRestoreInstanceState(Parcelable paramParcelable) {
    if (!(paramParcelable instanceof SavedState)) {
      super.onRestoreInstanceState(paramParcelable);
      return;
    } 
    SavedState savedState = (SavedState)paramParcelable;
    super.onRestoreInstanceState(savedState.getSuperState());
    PagerAdapter pagerAdapter = this.mAdapter;
    if (pagerAdapter != null) {
      pagerAdapter.restoreState(savedState.adapterState, savedState.loader);
      setCurrentItemInternal(savedState.position, false, true);
    } else {
      this.mRestoredCurItem = savedState.position;
      this.mRestoredAdapterState = savedState.adapterState;
      this.mRestoredClassLoader = savedState.loader;
    } 
  }
  
  public Parcelable onSaveInstanceState() {
    SavedState savedState = new SavedState(super.onSaveInstanceState());
    savedState.position = this.mCurItem;
    PagerAdapter pagerAdapter = this.mAdapter;
    if (pagerAdapter != null)
      savedState.adapterState = pagerAdapter.saveState(); 
    return (Parcelable)savedState;
  }
  
  protected void onSizeChanged(int paramInt1, int paramInt2, int paramInt3, int paramInt4) {
    super.onSizeChanged(paramInt1, paramInt2, paramInt3, paramInt4);
    if (paramInt1 != paramInt3) {
      paramInt2 = this.mPageMargin;
      recomputeScrollPosition(paramInt1, paramInt3, paramInt2, paramInt2);
    } 
  }
  
  public boolean onTouchEvent(MotionEvent paramMotionEvent) {
    // Byte code:
    //   0: aload_0
    //   1: getfield mFakeDragging : Z
    //   4: ifeq -> 9
    //   7: iconst_1
    //   8: ireturn
    //   9: aload_1
    //   10: invokevirtual getAction : ()I
    //   13: istore #6
    //   15: iconst_0
    //   16: istore #9
    //   18: iload #6
    //   20: ifne -> 32
    //   23: aload_1
    //   24: invokevirtual getEdgeFlags : ()I
    //   27: ifeq -> 32
    //   30: iconst_0
    //   31: ireturn
    //   32: aload_0
    //   33: getfield mAdapter : Landroidx/viewpager/widget/PagerAdapter;
    //   36: astore #10
    //   38: aload #10
    //   40: ifnull -> 611
    //   43: aload #10
    //   45: invokevirtual getCount : ()I
    //   48: ifne -> 54
    //   51: goto -> 611
    //   54: aload_0
    //   55: getfield mVelocityTracker : Landroid/view/VelocityTracker;
    //   58: ifnonnull -> 68
    //   61: aload_0
    //   62: invokestatic obtain : ()Landroid/view/VelocityTracker;
    //   65: putfield mVelocityTracker : Landroid/view/VelocityTracker;
    //   68: aload_0
    //   69: getfield mVelocityTracker : Landroid/view/VelocityTracker;
    //   72: aload_1
    //   73: invokevirtual addMovement : (Landroid/view/MotionEvent;)V
    //   76: aload_1
    //   77: invokevirtual getAction : ()I
    //   80: sipush #255
    //   83: iand
    //   84: istore #6
    //   86: iload #6
    //   88: ifeq -> 545
    //   91: iload #6
    //   93: iconst_1
    //   94: if_icmpeq -> 405
    //   97: iload #6
    //   99: iconst_2
    //   100: if_icmpeq -> 205
    //   103: iload #6
    //   105: iconst_3
    //   106: if_icmpeq -> 178
    //   109: iload #6
    //   111: iconst_5
    //   112: if_icmpeq -> 149
    //   115: iload #6
    //   117: bipush #6
    //   119: if_icmpeq -> 125
    //   122: goto -> 600
    //   125: aload_0
    //   126: aload_1
    //   127: invokespecial onSecondaryPointerUp : (Landroid/view/MotionEvent;)V
    //   130: aload_0
    //   131: aload_1
    //   132: aload_1
    //   133: aload_0
    //   134: getfield mActivePointerId : I
    //   137: invokevirtual findPointerIndex : (I)I
    //   140: invokevirtual getX : (I)F
    //   143: putfield mLastMotionX : F
    //   146: goto -> 600
    //   149: aload_1
    //   150: invokevirtual getActionIndex : ()I
    //   153: istore #6
    //   155: aload_0
    //   156: aload_1
    //   157: iload #6
    //   159: invokevirtual getX : (I)F
    //   162: putfield mLastMotionX : F
    //   165: aload_0
    //   166: aload_1
    //   167: iload #6
    //   169: invokevirtual getPointerId : (I)I
    //   172: putfield mActivePointerId : I
    //   175: goto -> 600
    //   178: aload_0
    //   179: getfield mIsBeingDragged : Z
    //   182: ifeq -> 600
    //   185: aload_0
    //   186: aload_0
    //   187: getfield mCurItem : I
    //   190: iconst_1
    //   191: iconst_0
    //   192: iconst_0
    //   193: invokespecial scrollToItem : (IZIZ)V
    //   196: aload_0
    //   197: invokespecial resetTouch : ()Z
    //   200: istore #9
    //   202: goto -> 600
    //   205: aload_0
    //   206: getfield mIsBeingDragged : Z
    //   209: ifne -> 377
    //   212: aload_1
    //   213: aload_0
    //   214: getfield mActivePointerId : I
    //   217: invokevirtual findPointerIndex : (I)I
    //   220: istore #6
    //   222: iload #6
    //   224: iconst_m1
    //   225: if_icmpne -> 237
    //   228: aload_0
    //   229: invokespecial resetTouch : ()Z
    //   232: istore #9
    //   234: goto -> 600
    //   237: aload_1
    //   238: iload #6
    //   240: invokevirtual getX : (I)F
    //   243: fstore_2
    //   244: fload_2
    //   245: aload_0
    //   246: getfield mLastMotionX : F
    //   249: fsub
    //   250: invokestatic abs : (F)F
    //   253: fstore #5
    //   255: aload_1
    //   256: iload #6
    //   258: invokevirtual getY : (I)F
    //   261: fstore_3
    //   262: fload_3
    //   263: aload_0
    //   264: getfield mLastMotionY : F
    //   267: fsub
    //   268: invokestatic abs : (F)F
    //   271: fstore #4
    //   273: fload #5
    //   275: aload_0
    //   276: getfield mTouchSlop : I
    //   279: i2f
    //   280: fcmpl
    //   281: ifle -> 377
    //   284: fload #5
    //   286: fload #4
    //   288: fcmpl
    //   289: ifle -> 377
    //   292: aload_0
    //   293: iconst_1
    //   294: putfield mIsBeingDragged : Z
    //   297: aload_0
    //   298: iconst_1
    //   299: invokespecial requestParentDisallowInterceptTouchEvent : (Z)V
    //   302: aload_0
    //   303: getfield mInitialMotionX : F
    //   306: fstore #4
    //   308: fload_2
    //   309: fload #4
    //   311: fsub
    //   312: fconst_0
    //   313: fcmpl
    //   314: ifle -> 329
    //   317: fload #4
    //   319: aload_0
    //   320: getfield mTouchSlop : I
    //   323: i2f
    //   324: fadd
    //   325: fstore_2
    //   326: goto -> 338
    //   329: fload #4
    //   331: aload_0
    //   332: getfield mTouchSlop : I
    //   335: i2f
    //   336: fsub
    //   337: fstore_2
    //   338: aload_0
    //   339: fload_2
    //   340: putfield mLastMotionX : F
    //   343: aload_0
    //   344: fload_3
    //   345: putfield mLastMotionY : F
    //   348: aload_0
    //   349: iconst_1
    //   350: invokevirtual setScrollState : (I)V
    //   353: aload_0
    //   354: iconst_1
    //   355: invokespecial setScrollingCacheEnabled : (Z)V
    //   358: aload_0
    //   359: invokevirtual getParent : ()Landroid/view/ViewParent;
    //   362: astore #10
    //   364: aload #10
    //   366: ifnull -> 377
    //   369: aload #10
    //   371: iconst_1
    //   372: invokeinterface requestDisallowInterceptTouchEvent : (Z)V
    //   377: aload_0
    //   378: getfield mIsBeingDragged : Z
    //   381: ifeq -> 600
    //   384: aload_0
    //   385: aload_1
    //   386: aload_1
    //   387: aload_0
    //   388: getfield mActivePointerId : I
    //   391: invokevirtual findPointerIndex : (I)I
    //   394: invokevirtual getX : (I)F
    //   397: invokespecial performDrag : (F)Z
    //   400: istore #9
    //   402: goto -> 600
    //   405: aload_0
    //   406: getfield mIsBeingDragged : Z
    //   409: ifeq -> 600
    //   412: aload_0
    //   413: getfield mVelocityTracker : Landroid/view/VelocityTracker;
    //   416: astore #10
    //   418: aload #10
    //   420: sipush #1000
    //   423: aload_0
    //   424: getfield mMaximumVelocity : I
    //   427: i2f
    //   428: invokevirtual computeCurrentVelocity : (IF)V
    //   431: aload #10
    //   433: aload_0
    //   434: getfield mActivePointerId : I
    //   437: invokevirtual getXVelocity : (I)F
    //   440: f2i
    //   441: istore #6
    //   443: aload_0
    //   444: iconst_1
    //   445: putfield mPopulatePending : Z
    //   448: aload_0
    //   449: invokespecial getClientWidth : ()I
    //   452: istore #8
    //   454: aload_0
    //   455: invokevirtual getScrollX : ()I
    //   458: istore #7
    //   460: aload_0
    //   461: invokespecial infoForCurrentScrollPosition : ()Landroidx/viewpager/widget/ViewPager$ItemInfo;
    //   464: astore #10
    //   466: aload_0
    //   467: getfield mPageMargin : I
    //   470: i2f
    //   471: fstore_3
    //   472: iload #8
    //   474: i2f
    //   475: fstore_2
    //   476: fload_3
    //   477: fload_2
    //   478: fdiv
    //   479: fstore_3
    //   480: aload_0
    //   481: aload_0
    //   482: aload #10
    //   484: getfield position : I
    //   487: iload #7
    //   489: i2f
    //   490: fload_2
    //   491: fdiv
    //   492: aload #10
    //   494: getfield offset : F
    //   497: fsub
    //   498: aload #10
    //   500: getfield widthFactor : F
    //   503: fload_3
    //   504: fadd
    //   505: fdiv
    //   506: iload #6
    //   508: aload_1
    //   509: aload_1
    //   510: aload_0
    //   511: getfield mActivePointerId : I
    //   514: invokevirtual findPointerIndex : (I)I
    //   517: invokevirtual getX : (I)F
    //   520: aload_0
    //   521: getfield mInitialMotionX : F
    //   524: fsub
    //   525: f2i
    //   526: invokespecial determineTargetPage : (IFII)I
    //   529: iconst_1
    //   530: iconst_1
    //   531: iload #6
    //   533: invokevirtual setCurrentItemInternal : (IZZI)V
    //   536: aload_0
    //   537: invokespecial resetTouch : ()Z
    //   540: istore #9
    //   542: goto -> 600
    //   545: aload_0
    //   546: getfield mScroller : Landroid/widget/Scroller;
    //   549: invokevirtual abortAnimation : ()V
    //   552: aload_0
    //   553: iconst_0
    //   554: putfield mPopulatePending : Z
    //   557: aload_0
    //   558: invokevirtual populate : ()V
    //   561: aload_1
    //   562: invokevirtual getX : ()F
    //   565: fstore_2
    //   566: aload_0
    //   567: fload_2
    //   568: putfield mInitialMotionX : F
    //   571: aload_0
    //   572: fload_2
    //   573: putfield mLastMotionX : F
    //   576: aload_1
    //   577: invokevirtual getY : ()F
    //   580: fstore_2
    //   581: aload_0
    //   582: fload_2
    //   583: putfield mInitialMotionY : F
    //   586: aload_0
    //   587: fload_2
    //   588: putfield mLastMotionY : F
    //   591: aload_0
    //   592: aload_1
    //   593: iconst_0
    //   594: invokevirtual getPointerId : (I)I
    //   597: putfield mActivePointerId : I
    //   600: iload #9
    //   602: ifeq -> 609
    //   605: aload_0
    //   606: invokestatic postInvalidateOnAnimation : (Landroid/view/View;)V
    //   609: iconst_1
    //   610: ireturn
    //   611: iconst_0
    //   612: ireturn
  }
  
  boolean pageLeft() {
    int i = this.mCurItem;
    if (i > 0) {
      setCurrentItem(i - 1, true);
      return true;
    } 
    return false;
  }
  
  boolean pageRight() {
    PagerAdapter pagerAdapter = this.mAdapter;
    if (pagerAdapter != null && this.mCurItem < pagerAdapter.getCount() - 1) {
      setCurrentItem(this.mCurItem + 1, true);
      return true;
    } 
    return false;
  }
  
  void populate() {
    populate(this.mCurItem);
  }
  
  void populate(int paramInt) {
    // Byte code:
    //   0: aload_0
    //   1: getfield mCurItem : I
    //   4: istore #5
    //   6: iload #5
    //   8: iload_1
    //   9: if_icmpeq -> 28
    //   12: aload_0
    //   13: iload #5
    //   15: invokevirtual infoForPosition : (I)Landroidx/viewpager/widget/ViewPager$ItemInfo;
    //   18: astore #14
    //   20: aload_0
    //   21: iload_1
    //   22: putfield mCurItem : I
    //   25: goto -> 31
    //   28: aconst_null
    //   29: astore #14
    //   31: aload_0
    //   32: getfield mAdapter : Landroidx/viewpager/widget/PagerAdapter;
    //   35: ifnonnull -> 43
    //   38: aload_0
    //   39: invokespecial sortChildDrawingOrder : ()V
    //   42: return
    //   43: aload_0
    //   44: getfield mPopulatePending : Z
    //   47: ifeq -> 55
    //   50: aload_0
    //   51: invokespecial sortChildDrawingOrder : ()V
    //   54: return
    //   55: aload_0
    //   56: invokevirtual getWindowToken : ()Landroid/os/IBinder;
    //   59: ifnonnull -> 63
    //   62: return
    //   63: aload_0
    //   64: getfield mAdapter : Landroidx/viewpager/widget/PagerAdapter;
    //   67: aload_0
    //   68: invokevirtual startUpdate : (Landroid/view/ViewGroup;)V
    //   71: aload_0
    //   72: getfield mOffscreenPageLimit : I
    //   75: istore_1
    //   76: iconst_0
    //   77: aload_0
    //   78: getfield mCurItem : I
    //   81: iload_1
    //   82: isub
    //   83: invokestatic max : (II)I
    //   86: istore #11
    //   88: aload_0
    //   89: getfield mAdapter : Landroidx/viewpager/widget/PagerAdapter;
    //   92: invokevirtual getCount : ()I
    //   95: istore #9
    //   97: iload #9
    //   99: iconst_1
    //   100: isub
    //   101: aload_0
    //   102: getfield mCurItem : I
    //   105: iload_1
    //   106: iadd
    //   107: invokestatic min : (II)I
    //   110: istore #10
    //   112: iload #9
    //   114: aload_0
    //   115: getfield mExpectedAdapterCount : I
    //   118: if_icmpne -> 1192
    //   121: iconst_0
    //   122: istore_1
    //   123: iload_1
    //   124: aload_0
    //   125: getfield mItems : Ljava/util/ArrayList;
    //   128: invokevirtual size : ()I
    //   131: if_icmpge -> 180
    //   134: aload_0
    //   135: getfield mItems : Ljava/util/ArrayList;
    //   138: iload_1
    //   139: invokevirtual get : (I)Ljava/lang/Object;
    //   142: checkcast androidx/viewpager/widget/ViewPager$ItemInfo
    //   145: astore #13
    //   147: aload #13
    //   149: getfield position : I
    //   152: aload_0
    //   153: getfield mCurItem : I
    //   156: if_icmplt -> 174
    //   159: aload #13
    //   161: getfield position : I
    //   164: aload_0
    //   165: getfield mCurItem : I
    //   168: if_icmpne -> 180
    //   171: goto -> 183
    //   174: iinc #1, 1
    //   177: goto -> 123
    //   180: aconst_null
    //   181: astore #13
    //   183: aload #13
    //   185: astore #15
    //   187: aload #13
    //   189: ifnonnull -> 212
    //   192: aload #13
    //   194: astore #15
    //   196: iload #9
    //   198: ifle -> 212
    //   201: aload_0
    //   202: aload_0
    //   203: getfield mCurItem : I
    //   206: iload_1
    //   207: invokevirtual addNewItem : (II)Landroidx/viewpager/widget/ViewPager$ItemInfo;
    //   210: astore #15
    //   212: aload #15
    //   214: ifnull -> 976
    //   217: iload_1
    //   218: iconst_1
    //   219: isub
    //   220: istore #5
    //   222: iload #5
    //   224: iflt -> 244
    //   227: aload_0
    //   228: getfield mItems : Ljava/util/ArrayList;
    //   231: iload #5
    //   233: invokevirtual get : (I)Ljava/lang/Object;
    //   236: checkcast androidx/viewpager/widget/ViewPager$ItemInfo
    //   239: astore #13
    //   241: goto -> 247
    //   244: aconst_null
    //   245: astore #13
    //   247: aload_0
    //   248: invokespecial getClientWidth : ()I
    //   251: istore #12
    //   253: iload #12
    //   255: ifgt -> 264
    //   258: fconst_0
    //   259: fstore #4
    //   261: goto -> 283
    //   264: fconst_2
    //   265: aload #15
    //   267: getfield widthFactor : F
    //   270: fsub
    //   271: aload_0
    //   272: invokevirtual getPaddingLeft : ()I
    //   275: i2f
    //   276: iload #12
    //   278: i2f
    //   279: fdiv
    //   280: fadd
    //   281: fstore #4
    //   283: aload_0
    //   284: getfield mCurItem : I
    //   287: iconst_1
    //   288: isub
    //   289: istore #8
    //   291: fconst_0
    //   292: fstore_3
    //   293: aload #13
    //   295: astore #16
    //   297: iload #8
    //   299: iflt -> 579
    //   302: fload_3
    //   303: fload #4
    //   305: fcmpl
    //   306: iflt -> 432
    //   309: iload #8
    //   311: iload #11
    //   313: if_icmpge -> 432
    //   316: aload #16
    //   318: ifnonnull -> 324
    //   321: goto -> 579
    //   324: iload_1
    //   325: istore #7
    //   327: iload #5
    //   329: istore #6
    //   331: aload #16
    //   333: astore #13
    //   335: fload_3
    //   336: fstore_2
    //   337: iload #8
    //   339: aload #16
    //   341: getfield position : I
    //   344: if_icmpne -> 560
    //   347: iload_1
    //   348: istore #7
    //   350: iload #5
    //   352: istore #6
    //   354: aload #16
    //   356: astore #13
    //   358: fload_3
    //   359: fstore_2
    //   360: aload #16
    //   362: getfield scrolling : Z
    //   365: ifne -> 560
    //   368: aload_0
    //   369: getfield mItems : Ljava/util/ArrayList;
    //   372: iload #5
    //   374: invokevirtual remove : (I)Ljava/lang/Object;
    //   377: pop
    //   378: aload_0
    //   379: getfield mAdapter : Landroidx/viewpager/widget/PagerAdapter;
    //   382: aload_0
    //   383: iload #8
    //   385: aload #16
    //   387: getfield object : Ljava/lang/Object;
    //   390: invokevirtual destroyItem : (Landroid/view/ViewGroup;ILjava/lang/Object;)V
    //   393: iinc #5, -1
    //   396: iinc #1, -1
    //   399: iload_1
    //   400: istore #6
    //   402: iload #5
    //   404: istore #7
    //   406: fload_3
    //   407: fstore_2
    //   408: iload #5
    //   410: iflt -> 543
    //   413: aload_0
    //   414: getfield mItems : Ljava/util/ArrayList;
    //   417: iload #5
    //   419: invokevirtual get : (I)Ljava/lang/Object;
    //   422: checkcast androidx/viewpager/widget/ViewPager$ItemInfo
    //   425: astore #13
    //   427: fload_3
    //   428: fstore_2
    //   429: goto -> 553
    //   432: aload #16
    //   434: ifnull -> 491
    //   437: iload #8
    //   439: aload #16
    //   441: getfield position : I
    //   444: if_icmpne -> 491
    //   447: fload_3
    //   448: aload #16
    //   450: getfield widthFactor : F
    //   453: fadd
    //   454: fstore_3
    //   455: iinc #5, -1
    //   458: iload_1
    //   459: istore #6
    //   461: iload #5
    //   463: istore #7
    //   465: fload_3
    //   466: fstore_2
    //   467: iload #5
    //   469: iflt -> 543
    //   472: aload_0
    //   473: getfield mItems : Ljava/util/ArrayList;
    //   476: iload #5
    //   478: invokevirtual get : (I)Ljava/lang/Object;
    //   481: checkcast androidx/viewpager/widget/ViewPager$ItemInfo
    //   484: astore #13
    //   486: fload_3
    //   487: fstore_2
    //   488: goto -> 553
    //   491: fload_3
    //   492: aload_0
    //   493: iload #8
    //   495: iload #5
    //   497: iconst_1
    //   498: iadd
    //   499: invokevirtual addNewItem : (II)Landroidx/viewpager/widget/ViewPager$ItemInfo;
    //   502: getfield widthFactor : F
    //   505: fadd
    //   506: fstore_3
    //   507: iinc #1, 1
    //   510: iload_1
    //   511: istore #6
    //   513: iload #5
    //   515: istore #7
    //   517: fload_3
    //   518: fstore_2
    //   519: iload #5
    //   521: iflt -> 543
    //   524: aload_0
    //   525: getfield mItems : Ljava/util/ArrayList;
    //   528: iload #5
    //   530: invokevirtual get : (I)Ljava/lang/Object;
    //   533: checkcast androidx/viewpager/widget/ViewPager$ItemInfo
    //   536: astore #13
    //   538: fload_3
    //   539: fstore_2
    //   540: goto -> 553
    //   543: aconst_null
    //   544: astore #13
    //   546: iload #7
    //   548: istore #5
    //   550: iload #6
    //   552: istore_1
    //   553: iload #5
    //   555: istore #6
    //   557: iload_1
    //   558: istore #7
    //   560: iinc #8, -1
    //   563: iload #7
    //   565: istore_1
    //   566: iload #6
    //   568: istore #5
    //   570: aload #13
    //   572: astore #16
    //   574: fload_2
    //   575: fstore_3
    //   576: goto -> 297
    //   579: aload #15
    //   581: getfield widthFactor : F
    //   584: fstore_3
    //   585: iload_1
    //   586: iconst_1
    //   587: iadd
    //   588: istore #6
    //   590: fload_3
    //   591: fconst_2
    //   592: fcmpg
    //   593: ifge -> 950
    //   596: iload #6
    //   598: aload_0
    //   599: getfield mItems : Ljava/util/ArrayList;
    //   602: invokevirtual size : ()I
    //   605: if_icmpge -> 625
    //   608: aload_0
    //   609: getfield mItems : Ljava/util/ArrayList;
    //   612: iload #6
    //   614: invokevirtual get : (I)Ljava/lang/Object;
    //   617: checkcast androidx/viewpager/widget/ViewPager$ItemInfo
    //   620: astore #13
    //   622: goto -> 628
    //   625: aconst_null
    //   626: astore #13
    //   628: iload #12
    //   630: ifgt -> 639
    //   633: fconst_0
    //   634: fstore #4
    //   636: goto -> 652
    //   639: aload_0
    //   640: invokevirtual getPaddingRight : ()I
    //   643: i2f
    //   644: iload #12
    //   646: i2f
    //   647: fdiv
    //   648: fconst_2
    //   649: fadd
    //   650: fstore #4
    //   652: aload_0
    //   653: getfield mCurItem : I
    //   656: istore #5
    //   658: aload #13
    //   660: astore #16
    //   662: iload #5
    //   664: iconst_1
    //   665: iadd
    //   666: istore #7
    //   668: iload #7
    //   670: iload #9
    //   672: if_icmpge -> 950
    //   675: fload_3
    //   676: fload #4
    //   678: fcmpl
    //   679: iflt -> 807
    //   682: iload #7
    //   684: iload #10
    //   686: if_icmple -> 807
    //   689: aload #16
    //   691: ifnonnull -> 697
    //   694: goto -> 950
    //   697: fload_3
    //   698: fstore_2
    //   699: iload #6
    //   701: istore #5
    //   703: aload #16
    //   705: astore #13
    //   707: iload #7
    //   709: aload #16
    //   711: getfield position : I
    //   714: if_icmpne -> 933
    //   717: fload_3
    //   718: fstore_2
    //   719: iload #6
    //   721: istore #5
    //   723: aload #16
    //   725: astore #13
    //   727: aload #16
    //   729: getfield scrolling : Z
    //   732: ifne -> 933
    //   735: aload_0
    //   736: getfield mItems : Ljava/util/ArrayList;
    //   739: iload #6
    //   741: invokevirtual remove : (I)Ljava/lang/Object;
    //   744: pop
    //   745: aload_0
    //   746: getfield mAdapter : Landroidx/viewpager/widget/PagerAdapter;
    //   749: aload_0
    //   750: iload #7
    //   752: aload #16
    //   754: getfield object : Ljava/lang/Object;
    //   757: invokevirtual destroyItem : (Landroid/view/ViewGroup;ILjava/lang/Object;)V
    //   760: fload_3
    //   761: fstore_2
    //   762: iload #6
    //   764: istore #5
    //   766: iload #6
    //   768: aload_0
    //   769: getfield mItems : Ljava/util/ArrayList;
    //   772: invokevirtual size : ()I
    //   775: if_icmpge -> 801
    //   778: aload_0
    //   779: getfield mItems : Ljava/util/ArrayList;
    //   782: iload #6
    //   784: invokevirtual get : (I)Ljava/lang/Object;
    //   787: checkcast androidx/viewpager/widget/ViewPager$ItemInfo
    //   790: astore #13
    //   792: fload_3
    //   793: fstore_2
    //   794: iload #6
    //   796: istore #5
    //   798: goto -> 933
    //   801: aconst_null
    //   802: astore #13
    //   804: goto -> 933
    //   807: aload #16
    //   809: ifnull -> 874
    //   812: iload #7
    //   814: aload #16
    //   816: getfield position : I
    //   819: if_icmpne -> 874
    //   822: fload_3
    //   823: aload #16
    //   825: getfield widthFactor : F
    //   828: fadd
    //   829: fstore_3
    //   830: iinc #6, 1
    //   833: fload_3
    //   834: fstore_2
    //   835: iload #6
    //   837: istore #5
    //   839: iload #6
    //   841: aload_0
    //   842: getfield mItems : Ljava/util/ArrayList;
    //   845: invokevirtual size : ()I
    //   848: if_icmpge -> 801
    //   851: aload_0
    //   852: getfield mItems : Ljava/util/ArrayList;
    //   855: iload #6
    //   857: invokevirtual get : (I)Ljava/lang/Object;
    //   860: checkcast androidx/viewpager/widget/ViewPager$ItemInfo
    //   863: astore #13
    //   865: fload_3
    //   866: fstore_2
    //   867: iload #6
    //   869: istore #5
    //   871: goto -> 933
    //   874: aload_0
    //   875: iload #7
    //   877: iload #6
    //   879: invokevirtual addNewItem : (II)Landroidx/viewpager/widget/ViewPager$ItemInfo;
    //   882: astore #13
    //   884: iinc #6, 1
    //   887: fload_3
    //   888: aload #13
    //   890: getfield widthFactor : F
    //   893: fadd
    //   894: fstore_3
    //   895: fload_3
    //   896: fstore_2
    //   897: iload #6
    //   899: istore #5
    //   901: iload #6
    //   903: aload_0
    //   904: getfield mItems : Ljava/util/ArrayList;
    //   907: invokevirtual size : ()I
    //   910: if_icmpge -> 801
    //   913: aload_0
    //   914: getfield mItems : Ljava/util/ArrayList;
    //   917: iload #6
    //   919: invokevirtual get : (I)Ljava/lang/Object;
    //   922: checkcast androidx/viewpager/widget/ViewPager$ItemInfo
    //   925: astore #13
    //   927: iload #6
    //   929: istore #5
    //   931: fload_3
    //   932: fstore_2
    //   933: fload_2
    //   934: fstore_3
    //   935: iload #5
    //   937: istore #6
    //   939: aload #13
    //   941: astore #16
    //   943: iload #7
    //   945: istore #5
    //   947: goto -> 662
    //   950: aload_0
    //   951: aload #15
    //   953: iload_1
    //   954: aload #14
    //   956: invokespecial calculatePageOffsets : (Landroidx/viewpager/widget/ViewPager$ItemInfo;ILandroidx/viewpager/widget/ViewPager$ItemInfo;)V
    //   959: aload_0
    //   960: getfield mAdapter : Landroidx/viewpager/widget/PagerAdapter;
    //   963: aload_0
    //   964: aload_0
    //   965: getfield mCurItem : I
    //   968: aload #15
    //   970: getfield object : Ljava/lang/Object;
    //   973: invokevirtual setPrimaryItem : (Landroid/view/ViewGroup;ILjava/lang/Object;)V
    //   976: aload_0
    //   977: getfield mAdapter : Landroidx/viewpager/widget/PagerAdapter;
    //   980: aload_0
    //   981: invokevirtual finishUpdate : (Landroid/view/ViewGroup;)V
    //   984: aload_0
    //   985: invokevirtual getChildCount : ()I
    //   988: istore #5
    //   990: iconst_0
    //   991: istore_1
    //   992: iload_1
    //   993: iload #5
    //   995: if_icmpge -> 1078
    //   998: aload_0
    //   999: iload_1
    //   1000: invokevirtual getChildAt : (I)Landroid/view/View;
    //   1003: astore #14
    //   1005: aload #14
    //   1007: invokevirtual getLayoutParams : ()Landroid/view/ViewGroup$LayoutParams;
    //   1010: checkcast androidx/viewpager/widget/ViewPager$LayoutParams
    //   1013: astore #13
    //   1015: aload #13
    //   1017: iload_1
    //   1018: putfield childIndex : I
    //   1021: aload #13
    //   1023: getfield isDecor : Z
    //   1026: ifne -> 1072
    //   1029: aload #13
    //   1031: getfield widthFactor : F
    //   1034: fconst_0
    //   1035: fcmpl
    //   1036: ifne -> 1072
    //   1039: aload_0
    //   1040: aload #14
    //   1042: invokevirtual infoForChild : (Landroid/view/View;)Landroidx/viewpager/widget/ViewPager$ItemInfo;
    //   1045: astore #14
    //   1047: aload #14
    //   1049: ifnull -> 1072
    //   1052: aload #13
    //   1054: aload #14
    //   1056: getfield widthFactor : F
    //   1059: putfield widthFactor : F
    //   1062: aload #13
    //   1064: aload #14
    //   1066: getfield position : I
    //   1069: putfield position : I
    //   1072: iinc #1, 1
    //   1075: goto -> 992
    //   1078: aload_0
    //   1079: invokespecial sortChildDrawingOrder : ()V
    //   1082: aload_0
    //   1083: invokevirtual hasFocus : ()Z
    //   1086: ifeq -> 1191
    //   1089: aload_0
    //   1090: invokevirtual findFocus : ()Landroid/view/View;
    //   1093: astore #13
    //   1095: aload #13
    //   1097: ifnull -> 1111
    //   1100: aload_0
    //   1101: aload #13
    //   1103: invokevirtual infoForAnyChild : (Landroid/view/View;)Landroidx/viewpager/widget/ViewPager$ItemInfo;
    //   1106: astore #13
    //   1108: goto -> 1114
    //   1111: aconst_null
    //   1112: astore #13
    //   1114: aload #13
    //   1116: ifnull -> 1131
    //   1119: aload #13
    //   1121: getfield position : I
    //   1124: aload_0
    //   1125: getfield mCurItem : I
    //   1128: if_icmpeq -> 1191
    //   1131: iconst_0
    //   1132: istore_1
    //   1133: iload_1
    //   1134: aload_0
    //   1135: invokevirtual getChildCount : ()I
    //   1138: if_icmpge -> 1191
    //   1141: aload_0
    //   1142: iload_1
    //   1143: invokevirtual getChildAt : (I)Landroid/view/View;
    //   1146: astore #13
    //   1148: aload_0
    //   1149: aload #13
    //   1151: invokevirtual infoForChild : (Landroid/view/View;)Landroidx/viewpager/widget/ViewPager$ItemInfo;
    //   1154: astore #14
    //   1156: aload #14
    //   1158: ifnull -> 1185
    //   1161: aload #14
    //   1163: getfield position : I
    //   1166: aload_0
    //   1167: getfield mCurItem : I
    //   1170: if_icmpne -> 1185
    //   1173: aload #13
    //   1175: iconst_2
    //   1176: invokevirtual requestFocus : (I)Z
    //   1179: ifeq -> 1185
    //   1182: goto -> 1191
    //   1185: iinc #1, 1
    //   1188: goto -> 1133
    //   1191: return
    //   1192: aload_0
    //   1193: invokevirtual getResources : ()Landroid/content/res/Resources;
    //   1196: aload_0
    //   1197: invokevirtual getId : ()I
    //   1200: invokevirtual getResourceName : (I)Ljava/lang/String;
    //   1203: astore #13
    //   1205: goto -> 1219
    //   1208: astore #13
    //   1210: aload_0
    //   1211: invokevirtual getId : ()I
    //   1214: invokestatic toHexString : (I)Ljava/lang/String;
    //   1217: astore #13
    //   1219: new java/lang/IllegalStateException
    //   1222: dup
    //   1223: new java/lang/StringBuilder
    //   1226: dup
    //   1227: ldc_w 'The application's PagerAdapter changed the adapter's contents without calling PagerAdapter#notifyDataSetChanged! Expected adapter item count: '
    //   1230: invokespecial <init> : (Ljava/lang/String;)V
    //   1233: aload_0
    //   1234: getfield mExpectedAdapterCount : I
    //   1237: invokevirtual append : (I)Ljava/lang/StringBuilder;
    //   1240: ldc_w ', found: '
    //   1243: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   1246: iload #9
    //   1248: invokevirtual append : (I)Ljava/lang/StringBuilder;
    //   1251: ldc_w ' Pager id: '
    //   1254: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   1257: aload #13
    //   1259: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   1262: ldc_w ' Pager class: '
    //   1265: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   1268: aload_0
    //   1269: invokevirtual getClass : ()Ljava/lang/Class;
    //   1272: invokevirtual append : (Ljava/lang/Object;)Ljava/lang/StringBuilder;
    //   1275: ldc_w ' Problematic adapter: '
    //   1278: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   1281: aload_0
    //   1282: getfield mAdapter : Landroidx/viewpager/widget/PagerAdapter;
    //   1285: invokevirtual getClass : ()Ljava/lang/Class;
    //   1288: invokevirtual append : (Ljava/lang/Object;)Ljava/lang/StringBuilder;
    //   1291: invokevirtual toString : ()Ljava/lang/String;
    //   1294: invokespecial <init> : (Ljava/lang/String;)V
    //   1297: athrow
    // Exception table:
    //   from	to	target	type
    //   1192	1205	1208	android/content/res/Resources$NotFoundException
  }
  
  public void removeOnAdapterChangeListener(OnAdapterChangeListener paramOnAdapterChangeListener) {
    List<OnAdapterChangeListener> list = this.mAdapterChangeListeners;
    if (list != null)
      list.remove(paramOnAdapterChangeListener); 
  }
  
  public void removeOnPageChangeListener(OnPageChangeListener paramOnPageChangeListener) {
    List<OnPageChangeListener> list = this.mOnPageChangeListeners;
    if (list != null)
      list.remove(paramOnPageChangeListener); 
  }
  
  public void removeView(View paramView) {
    if (this.mInLayout) {
      removeViewInLayout(paramView);
    } else {
      super.removeView(paramView);
    } 
  }
  
  public void setAdapter(PagerAdapter paramPagerAdapter) {
    PagerAdapter pagerAdapter = this.mAdapter;
    byte b = 0;
    if (pagerAdapter != null) {
      pagerAdapter.setViewPagerObserver(null);
      this.mAdapter.startUpdate(this);
      for (byte b1 = 0; b1 < this.mItems.size(); b1++) {
        ItemInfo itemInfo = this.mItems.get(b1);
        this.mAdapter.destroyItem(this, itemInfo.position, itemInfo.object);
      } 
      this.mAdapter.finishUpdate(this);
      this.mItems.clear();
      removeNonDecorViews();
      this.mCurItem = 0;
      scrollTo(0, 0);
    } 
    pagerAdapter = this.mAdapter;
    this.mAdapter = paramPagerAdapter;
    this.mExpectedAdapterCount = 0;
    if (paramPagerAdapter != null) {
      if (this.mObserver == null)
        this.mObserver = new PagerObserver(); 
      this.mAdapter.setViewPagerObserver(this.mObserver);
      this.mPopulatePending = false;
      boolean bool = this.mFirstLayout;
      this.mFirstLayout = true;
      this.mExpectedAdapterCount = this.mAdapter.getCount();
      if (this.mRestoredCurItem >= 0) {
        this.mAdapter.restoreState(this.mRestoredAdapterState, this.mRestoredClassLoader);
        setCurrentItemInternal(this.mRestoredCurItem, false, true);
        this.mRestoredCurItem = -1;
        this.mRestoredAdapterState = null;
        this.mRestoredClassLoader = null;
      } else if (!bool) {
        populate();
      } else {
        requestLayout();
      } 
    } 
    List<OnAdapterChangeListener> list = this.mAdapterChangeListeners;
    if (list != null && !list.isEmpty()) {
      int i = this.mAdapterChangeListeners.size();
      for (byte b1 = b; b1 < i; b1++)
        ((OnAdapterChangeListener)this.mAdapterChangeListeners.get(b1)).onAdapterChanged(this, pagerAdapter, paramPagerAdapter); 
    } 
  }
  
  public void setCurrentItem(int paramInt) {
    this.mPopulatePending = false;
    setCurrentItemInternal(paramInt, this.mFirstLayout ^ true, false);
  }
  
  public void setCurrentItem(int paramInt, boolean paramBoolean) {
    this.mPopulatePending = false;
    setCurrentItemInternal(paramInt, paramBoolean, false);
  }
  
  void setCurrentItemInternal(int paramInt, boolean paramBoolean1, boolean paramBoolean2) {
    setCurrentItemInternal(paramInt, paramBoolean1, paramBoolean2, 0);
  }
  
  void setCurrentItemInternal(int paramInt1, boolean paramBoolean1, boolean paramBoolean2, int paramInt2) {
    int i;
    PagerAdapter pagerAdapter = this.mAdapter;
    boolean bool = false;
    if (pagerAdapter == null || pagerAdapter.getCount() <= 0) {
      setScrollingCacheEnabled(false);
      return;
    } 
    if (!paramBoolean2 && this.mCurItem == paramInt1 && this.mItems.size() != 0) {
      setScrollingCacheEnabled(false);
      return;
    } 
    if (paramInt1 < 0) {
      i = 0;
    } else {
      i = paramInt1;
      if (paramInt1 >= this.mAdapter.getCount())
        i = this.mAdapter.getCount() - 1; 
    } 
    int j = this.mOffscreenPageLimit;
    paramInt1 = this.mCurItem;
    if (i > paramInt1 + j || i < paramInt1 - j)
      for (paramInt1 = 0; paramInt1 < this.mItems.size(); paramInt1++)
        ((ItemInfo)this.mItems.get(paramInt1)).scrolling = true;  
    paramBoolean2 = bool;
    if (this.mCurItem != i)
      paramBoolean2 = true; 
    if (this.mFirstLayout) {
      this.mCurItem = i;
      if (paramBoolean2)
        dispatchOnPageSelected(i); 
      requestLayout();
    } else {
      populate(i);
      scrollToItem(i, paramBoolean1, paramInt2, paramBoolean2);
    } 
  }
  
  OnPageChangeListener setInternalPageChangeListener(OnPageChangeListener paramOnPageChangeListener) {
    OnPageChangeListener onPageChangeListener = this.mInternalPageChangeListener;
    this.mInternalPageChangeListener = paramOnPageChangeListener;
    return onPageChangeListener;
  }
  
  public void setOffscreenPageLimit(int paramInt) {
    int i = paramInt;
    if (paramInt < 1) {
      Log.w("ViewPager", "Requested offscreen page limit " + paramInt + " too small; defaulting to 1");
      i = 1;
    } 
    if (i != this.mOffscreenPageLimit) {
      this.mOffscreenPageLimit = i;
      populate();
    } 
  }
  
  @Deprecated
  public void setOnPageChangeListener(OnPageChangeListener paramOnPageChangeListener) {
    this.mOnPageChangeListener = paramOnPageChangeListener;
  }
  
  public void setPageMargin(int paramInt) {
    int j = this.mPageMargin;
    this.mPageMargin = paramInt;
    int i = getWidth();
    recomputeScrollPosition(i, i, paramInt, j);
    requestLayout();
  }
  
  public void setPageMarginDrawable(int paramInt) {
    setPageMarginDrawable(ContextCompat.getDrawable(getContext(), paramInt));
  }
  
  public void setPageMarginDrawable(Drawable paramDrawable) {
    boolean bool;
    this.mMarginDrawable = paramDrawable;
    if (paramDrawable != null)
      refreshDrawableState(); 
    if (paramDrawable == null) {
      bool = true;
    } else {
      bool = false;
    } 
    setWillNotDraw(bool);
    invalidate();
  }
  
  public void setPageTransformer(boolean paramBoolean, PageTransformer paramPageTransformer) {
    setPageTransformer(paramBoolean, paramPageTransformer, 2);
  }
  
  public void setPageTransformer(boolean paramBoolean, PageTransformer paramPageTransformer, int paramInt) {
    boolean bool1;
    boolean bool2;
    boolean bool3;
    byte b = 1;
    if (paramPageTransformer != null) {
      bool2 = true;
    } else {
      bool2 = false;
    } 
    if (this.mPageTransformer != null) {
      bool3 = true;
    } else {
      bool3 = false;
    } 
    if (bool2 != bool3) {
      bool1 = true;
    } else {
      bool1 = false;
    } 
    this.mPageTransformer = paramPageTransformer;
    setChildrenDrawingOrderEnabled(bool2);
    if (bool2) {
      if (paramBoolean)
        b = 2; 
      this.mDrawingOrder = b;
      this.mPageTransformerLayerType = paramInt;
    } else {
      this.mDrawingOrder = 0;
    } 
    if (bool1)
      populate(); 
  }
  
  void setScrollState(int paramInt) {
    if (this.mScrollState == paramInt)
      return; 
    this.mScrollState = paramInt;
    if (this.mPageTransformer != null) {
      boolean bool;
      if (paramInt != 0) {
        bool = true;
      } else {
        bool = false;
      } 
      enableLayers(bool);
    } 
    dispatchOnScrollStateChanged(paramInt);
  }
  
  void smoothScrollTo(int paramInt1, int paramInt2) {
    smoothScrollTo(paramInt1, paramInt2, 0);
  }
  
  void smoothScrollTo(int paramInt1, int paramInt2, int paramInt3) {
    int i;
    if (getChildCount() == 0) {
      setScrollingCacheEnabled(false);
      return;
    } 
    Scroller scroller = this.mScroller;
    if (scroller != null && !scroller.isFinished()) {
      if (this.mIsScrollStarted) {
        i = this.mScroller.getCurrX();
      } else {
        i = this.mScroller.getStartX();
      } 
      this.mScroller.abortAnimation();
      setScrollingCacheEnabled(false);
    } else {
      i = getScrollX();
    } 
    int j = getScrollY();
    int k = paramInt1 - i;
    paramInt2 -= j;
    if (k == 0 && paramInt2 == 0) {
      completeScroll(false);
      populate();
      setScrollState(0);
      return;
    } 
    setScrollingCacheEnabled(true);
    setScrollState(2);
    paramInt1 = getClientWidth();
    int m = paramInt1 / 2;
    float f2 = Math.abs(k);
    float f1 = paramInt1;
    float f3 = Math.min(1.0F, f2 * 1.0F / f1);
    f2 = m;
    f3 = distanceInfluenceForSnapDuration(f3);
    paramInt1 = Math.abs(paramInt3);
    if (paramInt1 > 0) {
      paramInt1 = Math.round(Math.abs((f2 + f3 * f2) / paramInt1) * 1000.0F) * 4;
    } else {
      f2 = this.mAdapter.getPageWidth(this.mCurItem);
      paramInt1 = (int)((Math.abs(k) / (f1 * f2 + this.mPageMargin) + 1.0F) * 100.0F);
    } 
    paramInt1 = Math.min(paramInt1, 600);
    this.mIsScrollStarted = false;
    this.mScroller.startScroll(i, j, k, paramInt2, paramInt1);
    ViewCompat.postInvalidateOnAnimation((View)this);
  }
  
  protected boolean verifyDrawable(Drawable paramDrawable) {
    return (super.verifyDrawable(paramDrawable) || paramDrawable == this.mMarginDrawable);
  }
  
  @Inherited
  @Retention(RetentionPolicy.RUNTIME)
  @Target({ElementType.TYPE})
  public static @interface DecorView {}
  
  static class ItemInfo {
    Object object;
    
    float offset;
    
    int position;
    
    boolean scrolling;
    
    float widthFactor;
  }
  
  public static class LayoutParams extends ViewGroup.LayoutParams {
    int childIndex;
    
    public int gravity;
    
    public boolean isDecor;
    
    boolean needsMeasure;
    
    int position;
    
    float widthFactor = 0.0F;
    
    public LayoutParams() {
      super(-1, -1);
    }
    
    public LayoutParams(Context param1Context, AttributeSet param1AttributeSet) {
      super(param1Context, param1AttributeSet);
      TypedArray typedArray = param1Context.obtainStyledAttributes(param1AttributeSet, ViewPager.LAYOUT_ATTRS);
      this.gravity = typedArray.getInteger(0, 48);
      typedArray.recycle();
    }
  }
  
  class MyAccessibilityDelegate extends AccessibilityDelegateCompat {
    final ViewPager this$0;
    
    private boolean canScroll() {
      if (ViewPager.this.mAdapter != null) {
        int i = ViewPager.this.mAdapter.getCount();
        boolean bool = true;
        if (i > 1)
          return bool; 
      } 
      return false;
    }
    
    public void onInitializeAccessibilityEvent(View param1View, AccessibilityEvent param1AccessibilityEvent) {
      super.onInitializeAccessibilityEvent(param1View, param1AccessibilityEvent);
      param1AccessibilityEvent.setClassName(ViewPager.class.getName());
      param1AccessibilityEvent.setScrollable(canScroll());
      if (param1AccessibilityEvent.getEventType() == 4096 && ViewPager.this.mAdapter != null) {
        param1AccessibilityEvent.setItemCount(ViewPager.this.mAdapter.getCount());
        param1AccessibilityEvent.setFromIndex(ViewPager.this.mCurItem);
        param1AccessibilityEvent.setToIndex(ViewPager.this.mCurItem);
      } 
    }
    
    public void onInitializeAccessibilityNodeInfo(View param1View, AccessibilityNodeInfoCompat param1AccessibilityNodeInfoCompat) {
      super.onInitializeAccessibilityNodeInfo(param1View, param1AccessibilityNodeInfoCompat);
      param1AccessibilityNodeInfoCompat.setClassName(ViewPager.class.getName());
      param1AccessibilityNodeInfoCompat.setScrollable(canScroll());
      if (ViewPager.this.canScrollHorizontally(1))
        param1AccessibilityNodeInfoCompat.addAction(4096); 
      if (ViewPager.this.canScrollHorizontally(-1))
        param1AccessibilityNodeInfoCompat.addAction(8192); 
    }
    
    public boolean performAccessibilityAction(View param1View, int param1Int, Bundle param1Bundle) {
      if (super.performAccessibilityAction(param1View, param1Int, param1Bundle))
        return true; 
      if (param1Int != 4096) {
        if (param1Int != 8192)
          return false; 
        if (ViewPager.this.canScrollHorizontally(-1)) {
          ViewPager viewPager = ViewPager.this;
          viewPager.setCurrentItem(viewPager.mCurItem - 1);
          return true;
        } 
        return false;
      } 
      if (ViewPager.this.canScrollHorizontally(1)) {
        ViewPager viewPager = ViewPager.this;
        viewPager.setCurrentItem(viewPager.mCurItem + 1);
        return true;
      } 
      return false;
    }
  }
  
  public static interface OnAdapterChangeListener {
    void onAdapterChanged(ViewPager param1ViewPager, PagerAdapter param1PagerAdapter1, PagerAdapter param1PagerAdapter2);
  }
  
  public static interface OnPageChangeListener {
    void onPageScrollStateChanged(int param1Int);
    
    void onPageScrolled(int param1Int1, float param1Float, int param1Int2);
    
    void onPageSelected(int param1Int);
  }
  
  public static interface PageTransformer {
    void transformPage(View param1View, float param1Float);
  }
  
  private class PagerObserver extends DataSetObserver {
    final ViewPager this$0;
    
    public void onChanged() {
      ViewPager.this.dataSetChanged();
    }
    
    public void onInvalidated() {
      ViewPager.this.dataSetChanged();
    }
  }
  
  public static class SavedState extends AbsSavedState {
    public static final Parcelable.Creator<SavedState> CREATOR = (Parcelable.Creator<SavedState>)new Parcelable.ClassLoaderCreator<SavedState>() {
        public ViewPager.SavedState createFromParcel(Parcel param2Parcel) {
          return new ViewPager.SavedState(param2Parcel, null);
        }
        
        public ViewPager.SavedState createFromParcel(Parcel param2Parcel, ClassLoader param2ClassLoader) {
          return new ViewPager.SavedState(param2Parcel, param2ClassLoader);
        }
        
        public ViewPager.SavedState[] newArray(int param2Int) {
          return new ViewPager.SavedState[param2Int];
        }
      };
    
    Parcelable adapterState;
    
    ClassLoader loader;
    
    int position;
    
    SavedState(Parcel param1Parcel, ClassLoader param1ClassLoader) {
      super(param1Parcel, param1ClassLoader);
      ClassLoader classLoader = param1ClassLoader;
      if (param1ClassLoader == null)
        classLoader = getClass().getClassLoader(); 
      this.position = param1Parcel.readInt();
      this.adapterState = param1Parcel.readParcelable(classLoader);
      this.loader = classLoader;
    }
    
    public SavedState(Parcelable param1Parcelable) {
      super(param1Parcelable);
    }
    
    public String toString() {
      return "FragmentPager.SavedState{" + Integer.toHexString(System.identityHashCode(this)) + " position=" + this.position + "}";
    }
    
    public void writeToParcel(Parcel param1Parcel, int param1Int) {
      super.writeToParcel(param1Parcel, param1Int);
      param1Parcel.writeInt(this.position);
      param1Parcel.writeParcelable(this.adapterState, param1Int);
    }
  }
  
  static final class null implements Parcelable.ClassLoaderCreator<SavedState> {
    public ViewPager.SavedState createFromParcel(Parcel param1Parcel) {
      return new ViewPager.SavedState(param1Parcel, null);
    }
    
    public ViewPager.SavedState createFromParcel(Parcel param1Parcel, ClassLoader param1ClassLoader) {
      return new ViewPager.SavedState(param1Parcel, param1ClassLoader);
    }
    
    public ViewPager.SavedState[] newArray(int param1Int) {
      return new ViewPager.SavedState[param1Int];
    }
  }
  
  public static class SimpleOnPageChangeListener implements OnPageChangeListener {
    public void onPageScrollStateChanged(int param1Int) {}
    
    public void onPageScrolled(int param1Int1, float param1Float, int param1Int2) {}
    
    public void onPageSelected(int param1Int) {}
  }
  
  static class ViewPositionComparator implements Comparator<View> {
    public int compare(View param1View1, View param1View2) {
      ViewPager.LayoutParams layoutParams1 = (ViewPager.LayoutParams)param1View1.getLayoutParams();
      ViewPager.LayoutParams layoutParams2 = (ViewPager.LayoutParams)param1View2.getLayoutParams();
      if (layoutParams1.isDecor != layoutParams2.isDecor) {
        byte b;
        if (layoutParams1.isDecor) {
          b = 1;
        } else {
          b = -1;
        } 
        return b;
      } 
      return layoutParams1.position - layoutParams2.position;
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\androidx\viewpager\widget\ViewPager.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */