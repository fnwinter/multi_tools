package com.lxj.xpopup.widget;

import android.content.Context;
import android.util.AttributeSet;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import androidx.core.view.ViewCompat;
import androidx.customview.widget.ViewDragHelper;
import com.lxj.xpopup.enums.LayoutStatus;
import com.lxj.xpopup.enums.PopupPosition;

public class PopupDrawerLayout extends FrameLayout {
  ViewDragHelper.Callback callback;
  
  boolean canChildScrollLeft;
  
  float downX;
  
  float downY;
  
  ViewDragHelper dragHelper;
  
  public boolean enableDrag = true;
  
  float fraction = 0.0F;
  
  boolean hasLayout = false;
  
  public boolean isDismissOnTouchOutside;
  
  boolean isIntercept = false;
  
  boolean isToLeft;
  
  private OnCloseListener listener;
  
  View mChild;
  
  View placeHolder;
  
  public PopupPosition position = PopupPosition.Left;
  
  LayoutStatus status = null;
  
  float ty;
  
  float x;
  
  float y;
  
  public PopupDrawerLayout(Context paramContext) {
    this(paramContext, (AttributeSet)null);
  }
  
  public PopupDrawerLayout(Context paramContext, AttributeSet paramAttributeSet) {
    this(paramContext, paramAttributeSet, 0);
  }
  
  public PopupDrawerLayout(Context paramContext, AttributeSet paramAttributeSet, int paramInt) {
    super(paramContext, paramAttributeSet, paramInt);
    ViewDragHelper.Callback callback = new ViewDragHelper.Callback() {
        final PopupDrawerLayout this$0;
        
        private void calcFraction(int param1Int1, int param1Int2) {
          if (PopupDrawerLayout.this.position == PopupPosition.Left) {
            PopupDrawerLayout popupDrawerLayout = PopupDrawerLayout.this;
            popupDrawerLayout.fraction = (popupDrawerLayout.mChild.getMeasuredWidth() + param1Int1) * 1.0F / PopupDrawerLayout.this.mChild.getMeasuredWidth();
            if (param1Int1 == -PopupDrawerLayout.this.mChild.getMeasuredWidth() && PopupDrawerLayout.this.listener != null && PopupDrawerLayout.this.status != LayoutStatus.Close) {
              PopupDrawerLayout.this.status = LayoutStatus.Close;
              PopupDrawerLayout.this.listener.onClose();
            } 
          } else if (PopupDrawerLayout.this.position == PopupPosition.Right) {
            PopupDrawerLayout popupDrawerLayout = PopupDrawerLayout.this;
            popupDrawerLayout.fraction = (popupDrawerLayout.getMeasuredWidth() - param1Int1) * 1.0F / PopupDrawerLayout.this.mChild.getMeasuredWidth();
            if (param1Int1 == PopupDrawerLayout.this.getMeasuredWidth() && PopupDrawerLayout.this.listener != null && PopupDrawerLayout.this.status != LayoutStatus.Close) {
              PopupDrawerLayout.this.status = LayoutStatus.Close;
              PopupDrawerLayout.this.listener.onClose();
            } 
          } 
          if (PopupDrawerLayout.this.listener != null) {
            boolean bool;
            PopupDrawerLayout.OnCloseListener onCloseListener = PopupDrawerLayout.this.listener;
            float f = PopupDrawerLayout.this.fraction;
            if (param1Int2 < 0) {
              bool = true;
            } else {
              bool = false;
            } 
            onCloseListener.onDrag(param1Int1, f, bool);
            if (PopupDrawerLayout.this.fraction == 1.0F && PopupDrawerLayout.this.status != LayoutStatus.Open) {
              PopupDrawerLayout.this.status = LayoutStatus.Open;
              PopupDrawerLayout.this.listener.onOpen();
            } 
          } 
        }
        
        public int clampViewPositionHorizontal(View param1View, int param1Int1, int param1Int2) {
          return (param1View == PopupDrawerLayout.this.placeHolder) ? param1Int1 : PopupDrawerLayout.this.fixLeft(param1Int1);
        }
        
        public int getViewHorizontalDragRange(View param1View) {
          return 1;
        }
        
        public void onViewPositionChanged(View param1View, int param1Int1, int param1Int2, int param1Int3, int param1Int4) {
          super.onViewPositionChanged(param1View, param1Int1, param1Int2, param1Int3, param1Int4);
          if (param1View == PopupDrawerLayout.this.placeHolder) {
            PopupDrawerLayout.this.placeHolder.layout(0, 0, PopupDrawerLayout.this.placeHolder.getMeasuredWidth(), PopupDrawerLayout.this.placeHolder.getMeasuredHeight());
            PopupDrawerLayout popupDrawerLayout = PopupDrawerLayout.this;
            param1Int1 = popupDrawerLayout.fixLeft(popupDrawerLayout.mChild.getLeft() + param1Int3);
            PopupDrawerLayout.this.mChild.layout(param1Int1, PopupDrawerLayout.this.mChild.getTop(), PopupDrawerLayout.this.mChild.getMeasuredWidth() + param1Int1, PopupDrawerLayout.this.mChild.getBottom());
            calcFraction(param1Int1, param1Int3);
          } else {
            calcFraction(param1Int1, param1Int3);
          } 
        }
        
        public void onViewReleased(View param1View, float param1Float1, float param1Float2) {
          int i;
          super.onViewReleased(param1View, param1Float1, param1Float2);
          if (param1View == PopupDrawerLayout.this.placeHolder && param1Float1 == 0.0F) {
            if (PopupDrawerLayout.this.isDismissOnTouchOutside)
              PopupDrawerLayout.this.close(); 
            return;
          } 
          if (param1View == PopupDrawerLayout.this.mChild && PopupDrawerLayout.this.isToLeft && !PopupDrawerLayout.this.canChildScrollLeft && param1Float1 < -500.0F) {
            PopupDrawerLayout.this.close();
            return;
          } 
          if (PopupDrawerLayout.this.position == PopupPosition.Left) {
            if (param1Float1 < -1000.0F) {
              i = PopupDrawerLayout.this.mChild.getMeasuredWidth();
            } else {
              i = -PopupDrawerLayout.this.mChild.getMeasuredWidth() / 2;
              if (PopupDrawerLayout.this.mChild.getLeft() < i) {
                i = PopupDrawerLayout.this.mChild.getMeasuredWidth();
              } else {
                i = 0;
                PopupDrawerLayout.this.dragHelper.smoothSlideViewTo(PopupDrawerLayout.this.mChild, i, param1View.getTop());
                ViewCompat.postInvalidateOnAnimation((View)PopupDrawerLayout.this);
              } 
            } 
            i = -i;
          } else if (param1Float1 > 1000.0F) {
            i = PopupDrawerLayout.this.getMeasuredWidth();
          } else {
            i = PopupDrawerLayout.this.getMeasuredWidth();
            int j = PopupDrawerLayout.this.mChild.getMeasuredWidth() / 2;
            if (param1View.getLeft() < i - j) {
              i = PopupDrawerLayout.this.getMeasuredWidth() - PopupDrawerLayout.this.mChild.getMeasuredWidth();
            } else {
              i = PopupDrawerLayout.this.getMeasuredWidth();
            } 
          } 
          PopupDrawerLayout.this.dragHelper.smoothSlideViewTo(PopupDrawerLayout.this.mChild, i, param1View.getTop());
          ViewCompat.postInvalidateOnAnimation((View)PopupDrawerLayout.this);
        }
        
        public boolean tryCaptureView(View param1View, int param1Int) {
          if (PopupDrawerLayout.this.enableDrag) {
            ViewDragHelper viewDragHelper = PopupDrawerLayout.this.dragHelper;
            boolean bool = true;
            if (!viewDragHelper.continueSettling(true) && PopupDrawerLayout.this.status != LayoutStatus.Close)
              return bool; 
          } 
          return false;
        }
      };
    this.callback = callback;
    this.isDismissOnTouchOutside = true;
    this.dragHelper = ViewDragHelper.create((ViewGroup)this, callback);
  }
  
  private boolean canScroll(ViewGroup paramViewGroup, float paramFloat1, float paramFloat2) {
    return canScroll(paramViewGroup, paramFloat1, paramFloat2, 0);
  }
  
  private boolean canScroll(ViewGroup paramViewGroup, float paramFloat1, float paramFloat2, int paramInt) {
    // Byte code:
    //   0: iconst_0
    //   1: istore #7
    //   3: iconst_0
    //   4: istore #8
    //   6: iconst_0
    //   7: istore #9
    //   9: iconst_0
    //   10: istore #5
    //   12: iload #5
    //   14: aload_1
    //   15: invokevirtual getChildCount : ()I
    //   18: if_icmpge -> 293
    //   21: aload_1
    //   22: iload #5
    //   24: invokevirtual getChildAt : (I)Landroid/view/View;
    //   27: astore #11
    //   29: iconst_2
    //   30: newarray int
    //   32: astore #10
    //   34: aload #11
    //   36: aload #10
    //   38: invokevirtual getLocationInWindow : ([I)V
    //   41: aload #10
    //   43: iconst_0
    //   44: iaload
    //   45: istore #6
    //   47: fload_2
    //   48: fload_3
    //   49: new android/graphics/Rect
    //   52: dup
    //   53: iload #6
    //   55: aload #10
    //   57: iconst_1
    //   58: iaload
    //   59: aload #11
    //   61: invokevirtual getWidth : ()I
    //   64: iload #6
    //   66: iadd
    //   67: aload #10
    //   69: iconst_1
    //   70: iaload
    //   71: aload #11
    //   73: invokevirtual getHeight : ()I
    //   76: iadd
    //   77: invokespecial <init> : (IIII)V
    //   80: invokestatic isInRect : (FFLandroid/graphics/Rect;)Z
    //   83: ifeq -> 287
    //   86: aload #11
    //   88: instanceof android/view/ViewGroup
    //   91: ifeq -> 269
    //   94: aload #11
    //   96: instanceof androidx/viewpager/widget/ViewPager
    //   99: ifeq -> 160
    //   102: aload #11
    //   104: checkcast androidx/viewpager/widget/ViewPager
    //   107: astore_1
    //   108: iload #4
    //   110: ifne -> 153
    //   113: aload_1
    //   114: iconst_m1
    //   115: invokevirtual canScrollHorizontally : (I)Z
    //   118: ifne -> 127
    //   121: aload_1
    //   122: iconst_1
    //   123: invokevirtual canScrollHorizontally : (I)Z
    //   126: pop
    //   127: aload_1
    //   128: iconst_m1
    //   129: invokevirtual canScrollHorizontally : (I)Z
    //   132: ifne -> 147
    //   135: iload #9
    //   137: istore #7
    //   139: aload_1
    //   140: iconst_1
    //   141: invokevirtual canScrollHorizontally : (I)Z
    //   144: ifeq -> 150
    //   147: iconst_1
    //   148: istore #7
    //   150: iload #7
    //   152: ireturn
    //   153: aload_1
    //   154: iload #4
    //   156: invokevirtual canScrollHorizontally : (I)Z
    //   159: ireturn
    //   160: aload #11
    //   162: instanceof android/widget/HorizontalScrollView
    //   165: ifeq -> 208
    //   168: aload #11
    //   170: checkcast android/widget/HorizontalScrollView
    //   173: astore_1
    //   174: iload #4
    //   176: ifne -> 201
    //   179: aload_1
    //   180: iconst_m1
    //   181: invokevirtual canScrollHorizontally : (I)Z
    //   184: ifne -> 195
    //   187: aload_1
    //   188: iconst_1
    //   189: invokevirtual canScrollHorizontally : (I)Z
    //   192: ifeq -> 198
    //   195: iconst_1
    //   196: istore #7
    //   198: iload #7
    //   200: ireturn
    //   201: aload_1
    //   202: iload #4
    //   204: invokevirtual canScrollHorizontally : (I)Z
    //   207: ireturn
    //   208: aload #11
    //   210: instanceof androidx/viewpager2/widget/ViewPager2
    //   213: ifeq -> 255
    //   216: aload #11
    //   218: checkcast androidx/viewpager2/widget/ViewPager2
    //   221: iconst_0
    //   222: invokevirtual getChildAt : (I)Landroid/view/View;
    //   225: checkcast androidx/recyclerview/widget/RecyclerView
    //   228: astore_1
    //   229: aload_1
    //   230: iconst_m1
    //   231: invokevirtual canScrollHorizontally : (I)Z
    //   234: ifne -> 249
    //   237: iload #8
    //   239: istore #7
    //   241: aload_1
    //   242: iconst_1
    //   243: invokevirtual canScrollHorizontally : (I)Z
    //   246: ifeq -> 252
    //   249: iconst_1
    //   250: istore #7
    //   252: iload #7
    //   254: ireturn
    //   255: aload_0
    //   256: aload #11
    //   258: checkcast android/view/ViewGroup
    //   261: fload_2
    //   262: fload_3
    //   263: iload #4
    //   265: invokespecial canScroll : (Landroid/view/ViewGroup;FFI)Z
    //   268: ireturn
    //   269: aload #11
    //   271: instanceof android/widget/AbsSeekBar
    //   274: ifeq -> 287
    //   277: aload #11
    //   279: invokevirtual isEnabled : ()Z
    //   282: ifeq -> 287
    //   285: iconst_1
    //   286: ireturn
    //   287: iinc #5, 1
    //   290: goto -> 12
    //   293: iconst_0
    //   294: ireturn
  }
  
  private int fixLeft(int paramInt) {
    int i;
    if (this.position == PopupPosition.Left) {
      int j = paramInt;
      if (paramInt < -this.mChild.getMeasuredWidth())
        j = -this.mChild.getMeasuredWidth(); 
      i = j;
      if (j > 0)
        i = 0; 
    } else {
      i = paramInt;
      if (this.position == PopupPosition.Right) {
        int j = paramInt;
        if (paramInt < getMeasuredWidth() - this.mChild.getMeasuredWidth())
          j = getMeasuredWidth() - this.mChild.getMeasuredWidth(); 
        i = j;
        if (j > getMeasuredWidth())
          i = getMeasuredWidth(); 
      } 
    } 
    return i;
  }
  
  public void close() {
    post(new Runnable() {
          final PopupDrawerLayout this$0;
          
          public void run() {
            int i;
            PopupDrawerLayout.this.dragHelper.abort();
            ViewDragHelper viewDragHelper = PopupDrawerLayout.this.dragHelper;
            View view = PopupDrawerLayout.this.mChild;
            if (PopupDrawerLayout.this.position == PopupPosition.Left) {
              i = -PopupDrawerLayout.this.mChild.getMeasuredWidth();
            } else {
              i = PopupDrawerLayout.this.getMeasuredWidth();
            } 
            viewDragHelper.smoothSlideViewTo(view, i, 0);
            ViewCompat.postInvalidateOnAnimation((View)PopupDrawerLayout.this);
          }
        });
  }
  
  public void computeScroll() {
    super.computeScroll();
    if (this.dragHelper.continueSettling(true))
      ViewCompat.postInvalidateOnAnimation((View)this); 
  }
  
  protected void onAttachedToWindow() {
    super.onAttachedToWindow();
    this.ty = getTranslationY();
  }
  
  protected void onDetachedFromWindow() {
    super.onDetachedFromWindow();
  }
  
  protected void onFinishInflate() {
    super.onFinishInflate();
    this.placeHolder = getChildAt(0);
    this.mChild = getChildAt(1);
  }
  
  public boolean onInterceptTouchEvent(MotionEvent paramMotionEvent) {
    if (!this.enableDrag)
      return super.onInterceptTouchEvent(paramMotionEvent); 
    if (this.dragHelper.continueSettling(true) || this.status == LayoutStatus.Close)
      return true; 
    if (paramMotionEvent.getX() < this.x) {
      bool = true;
    } else {
      bool = false;
    } 
    this.isToLeft = bool;
    this.x = paramMotionEvent.getX();
    this.y = paramMotionEvent.getY();
    int i = paramMotionEvent.getAction();
    if (i != 0) {
      if (i != 1)
        if (i != 2) {
          if (i != 3) {
            this.canChildScrollLeft = canScroll((ViewGroup)this, paramMotionEvent.getX(), paramMotionEvent.getY(), 1);
            bool = this.dragHelper.shouldInterceptTouchEvent(paramMotionEvent);
            this.isIntercept = bool;
          } 
        } else {
          float f = Math.abs(this.x - this.downX);
          if (Math.abs(this.y - this.downY) > f)
            return false; 
          this.canChildScrollLeft = canScroll((ViewGroup)this, paramMotionEvent.getX(), paramMotionEvent.getY(), 1);
          bool = this.dragHelper.shouldInterceptTouchEvent(paramMotionEvent);
          this.isIntercept = bool;
        }  
      this.x = 0.0F;
      this.y = 0.0F;
    } else {
      this.downX = paramMotionEvent.getX();
      this.downY = paramMotionEvent.getY();
    } 
    this.canChildScrollLeft = canScroll((ViewGroup)this, paramMotionEvent.getX(), paramMotionEvent.getY(), 1);
    boolean bool = this.dragHelper.shouldInterceptTouchEvent(paramMotionEvent);
    this.isIntercept = bool;
  }
  
  protected void onLayout(boolean paramBoolean, int paramInt1, int paramInt2, int paramInt3, int paramInt4) {
    this.placeHolder.layout(0, 0, getMeasuredWidth(), getMeasuredHeight());
    if (!this.hasLayout) {
      if (this.position == PopupPosition.Left) {
        View view = this.mChild;
        view.layout(-view.getMeasuredWidth(), 0, 0, getMeasuredHeight());
      } else {
        this.mChild.layout(getMeasuredWidth(), 0, getMeasuredWidth() + this.mChild.getMeasuredWidth(), getMeasuredHeight());
      } 
      this.hasLayout = true;
    } else {
      View view = this.mChild;
      view.layout(view.getLeft(), this.mChild.getTop(), this.mChild.getRight(), this.mChild.getMeasuredHeight());
    } 
  }
  
  public boolean onTouchEvent(MotionEvent paramMotionEvent) {
    if (!this.enableDrag)
      return super.onTouchEvent(paramMotionEvent); 
    if (this.dragHelper.continueSettling(true))
      return true; 
    this.dragHelper.processTouchEvent(paramMotionEvent);
    return true;
  }
  
  public void open() {
    post(new Runnable() {
          final PopupDrawerLayout this$0;
          
          public void run() {
            int i;
            ViewDragHelper viewDragHelper = PopupDrawerLayout.this.dragHelper;
            View view = PopupDrawerLayout.this.mChild;
            if (PopupDrawerLayout.this.position == PopupPosition.Left) {
              i = 0;
            } else {
              i = PopupDrawerLayout.this.mChild.getLeft() - PopupDrawerLayout.this.mChild.getMeasuredWidth();
            } 
            viewDragHelper.smoothSlideViewTo(view, i, 0);
            ViewCompat.postInvalidateOnAnimation((View)PopupDrawerLayout.this);
          }
        });
  }
  
  public void setDrawerPosition(PopupPosition paramPopupPosition) {
    this.position = paramPopupPosition;
  }
  
  public void setOnCloseListener(OnCloseListener paramOnCloseListener) {
    this.listener = paramOnCloseListener;
  }
  
  public static interface OnCloseListener {
    void onClose();
    
    void onDrag(int param1Int, float param1Float, boolean param1Boolean);
    
    void onOpen();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\lxj\xpopup\widget\PopupDrawerLayout.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */