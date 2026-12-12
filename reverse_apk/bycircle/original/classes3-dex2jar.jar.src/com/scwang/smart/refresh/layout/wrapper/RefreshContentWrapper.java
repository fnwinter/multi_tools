package com.scwang.smart.refresh.layout.wrapper;

import android.animation.ValueAnimator;
import android.graphics.PointF;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.Space;
import com.scwang.smart.refresh.layout.api.RefreshContent;
import com.scwang.smart.refresh.layout.api.RefreshKernel;
import com.scwang.smart.refresh.layout.kernel.R;
import com.scwang.smart.refresh.layout.listener.CoordinatorLayoutListener;
import com.scwang.smart.refresh.layout.listener.ScrollBoundaryDecider;
import com.scwang.smart.refresh.layout.simple.SimpleBoundaryDecider;
import com.scwang.smart.refresh.layout.util.DesignUtil;
import com.scwang.smart.refresh.layout.util.SmartUtil;
import java.util.LinkedList;

public class RefreshContentWrapper implements RefreshContent, CoordinatorLayoutListener, ValueAnimator.AnimatorUpdateListener {
  protected SimpleBoundaryDecider mBoundaryAdapter = new SimpleBoundaryDecider();
  
  protected View mContentView;
  
  protected boolean mEnableLoadMore = true;
  
  protected boolean mEnableRefresh = true;
  
  protected View mFixedFooter;
  
  protected View mFixedHeader;
  
  protected int mLastSpinner = 0;
  
  protected View mOriginalContentView;
  
  protected View mScrollableView;
  
  public RefreshContentWrapper(View paramView) {
    this.mScrollableView = paramView;
    this.mOriginalContentView = paramView;
    this.mContentView = paramView;
  }
  
  public boolean canLoadMore() {
    boolean bool;
    if (this.mEnableLoadMore && this.mBoundaryAdapter.canLoadMore(this.mContentView)) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public boolean canRefresh() {
    boolean bool;
    if (this.mEnableRefresh && this.mBoundaryAdapter.canRefresh(this.mContentView)) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  protected void findScrollableView(View paramView, RefreshKernel paramRefreshKernel) {
    boolean bool = this.mContentView.isInEditMode();
    View view2 = null;
    View view1 = paramView;
    paramView = view2;
    while (true) {
      if (paramView == null || (paramView instanceof androidx.core.view.NestedScrollingParent && !(paramView instanceof androidx.core.view.NestedScrollingChild))) {
        boolean bool1;
        if (paramView == null) {
          bool1 = true;
        } else {
          bool1 = false;
        } 
        view1 = findScrollableViewInternal(view1, bool1);
        if (view1 != paramView) {
          if (!bool)
            DesignUtil.checkCoordinatorLayout(view1, paramRefreshKernel, this); 
          paramView = view1;
          continue;
        } 
      } 
      if (paramView != null)
        this.mScrollableView = paramView; 
      return;
    } 
  }
  
  protected View findScrollableViewByPoint(View paramView1, PointF paramPointF, View paramView2) {
    if (paramView1 instanceof ViewGroup && paramPointF != null) {
      ViewGroup viewGroup = (ViewGroup)paramView1;
      int i = viewGroup.getChildCount();
      PointF pointF = new PointF();
      while (true) {
        View view2;
        if (i > 0) {
          view2 = viewGroup.getChildAt(i - 1);
          if (SmartUtil.isTransformedTouchPointInView((View)viewGroup, view2, paramPointF.x, paramPointF.y, pointF)) {
            if (!(view2 instanceof androidx.viewpager.widget.ViewPager)) {
              View view = view2;
              if (!SmartUtil.isContentView(view2)) {
                paramPointF.offset(pointF.x, pointF.y);
                view = findScrollableViewByPoint(view2, paramPointF, paramView2);
                paramPointF.offset(-pointF.x, -pointF.y);
                return view;
              } 
              return view;
            } 
          } else {
            i--;
            continue;
          } 
        } else {
          break;
        } 
        paramPointF.offset(pointF.x, pointF.y);
        View view1 = findScrollableViewByPoint(view2, paramPointF, paramView2);
        paramPointF.offset(-pointF.x, -pointF.y);
        return view1;
      } 
    } 
    return paramView2;
  }
  
  protected View findScrollableViewInternal(View paramView, boolean paramBoolean) {
    LinkedList<View> linkedList2 = new LinkedList();
    LinkedList<View> linkedList1 = linkedList2;
    linkedList1.add(paramView);
    View view = null;
    while (linkedList1.size() > 0 && view == null) {
      View view1 = linkedList2.poll();
      if (view1 != null) {
        if ((paramBoolean || view1 != paramView) && SmartUtil.isContentView(view1)) {
          view = view1;
          continue;
        } 
        if (view1 instanceof ViewGroup) {
          ViewGroup viewGroup = (ViewGroup)view1;
          for (byte b = 0; b < viewGroup.getChildCount(); b++)
            linkedList1.add(viewGroup.getChildAt(b)); 
        } 
      } 
    } 
    if (view != null)
      paramView = view; 
    return paramView;
  }
  
  public View getScrollableView() {
    return this.mScrollableView;
  }
  
  public View getView() {
    return this.mContentView;
  }
  
  public void moveSpinner(int paramInt1, int paramInt2, int paramInt3) {
    boolean bool = true;
    if (paramInt2 != -1) {
      View view = this.mOriginalContentView.findViewById(paramInt2);
      if (view != null) {
        if (paramInt1 > 0) {
          view.setTranslationY(paramInt1);
          paramInt2 = 1;
        } else {
          if (view.getTranslationY() > 0.0F)
            view.setTranslationY(0.0F); 
          paramInt2 = 0;
        } 
        if (paramInt3 != -1) {
          view = this.mOriginalContentView.findViewById(paramInt3);
          if (view != null)
            if (paramInt1 < 0) {
              view.setTranslationY(paramInt1);
              paramInt2 = bool;
            } else if (view.getTranslationY() < 0.0F) {
              view.setTranslationY(0.0F);
            }  
        } 
        if (paramInt2 == 0) {
          this.mOriginalContentView.setTranslationY(paramInt1);
        } else {
          this.mOriginalContentView.setTranslationY(0.0F);
        } 
        view = this.mFixedHeader;
        if (view != null)
          view.setTranslationY(Math.max(0, paramInt1)); 
        view = this.mFixedFooter;
        if (view != null)
          view.setTranslationY(Math.min(0, paramInt1)); 
        return;
      } 
    } 
    paramInt2 = 0;
  }
  
  public void onActionDown(MotionEvent paramMotionEvent) {
    PointF pointF = new PointF(paramMotionEvent.getX(), paramMotionEvent.getY());
    pointF.offset(-this.mContentView.getLeft(), -this.mContentView.getTop());
    View view1 = this.mScrollableView;
    View view2 = this.mContentView;
    if (view1 != view2)
      this.mScrollableView = findScrollableViewByPoint(view2, pointF, view1); 
    if (this.mScrollableView == this.mContentView) {
      this.mBoundaryAdapter.mActionEvent = null;
    } else {
      this.mBoundaryAdapter.mActionEvent = pointF;
    } 
  }
  
  public void onAnimationUpdate(ValueAnimator paramValueAnimator) {
    int i = ((Integer)paramValueAnimator.getAnimatedValue()).intValue();
    try {
      float f = (i - this.mLastSpinner) * this.mScrollableView.getScaleY();
      View view = this.mScrollableView;
    } finally {
      paramValueAnimator = null;
    } 
    this.mLastSpinner = i;
  }
  
  public void onCoordinatorUpdate(boolean paramBoolean1, boolean paramBoolean2) {
    this.mEnableRefresh = paramBoolean1;
    this.mEnableLoadMore = paramBoolean2;
  }
  
  public ValueAnimator.AnimatorUpdateListener scrollContentWhenFinished(int paramInt) {
    View view = this.mScrollableView;
    if (view != null && paramInt != 0 && ((paramInt < 0 && view.canScrollVertically(1)) || (paramInt > 0 && this.mScrollableView.canScrollVertically(-1)))) {
      this.mLastSpinner = paramInt;
      return this;
    } 
    return null;
  }
  
  public void setEnableLoadMoreWhenContentNotFull(boolean paramBoolean) {
    this.mBoundaryAdapter.mEnableLoadMoreWhenContentNotFull = paramBoolean;
  }
  
  public void setScrollBoundaryDecider(ScrollBoundaryDecider paramScrollBoundaryDecider) {
    if (paramScrollBoundaryDecider instanceof SimpleBoundaryDecider) {
      this.mBoundaryAdapter = (SimpleBoundaryDecider)paramScrollBoundaryDecider;
    } else {
      this.mBoundaryAdapter.boundary = paramScrollBoundaryDecider;
    } 
  }
  
  public void setUpComponent(RefreshKernel paramRefreshKernel, View paramView1, View paramView2) {
    findScrollableView(this.mContentView, paramRefreshKernel);
    if (paramView1 != null || paramView2 != null) {
      this.mFixedHeader = paramView1;
      this.mFixedFooter = paramView2;
      FrameLayout frameLayout = new FrameLayout(this.mContentView.getContext());
      int i = paramRefreshKernel.getRefreshLayout().getLayout().indexOfChild(this.mContentView);
      paramRefreshKernel.getRefreshLayout().getLayout().removeView(this.mContentView);
      frameLayout.addView(this.mContentView, 0, new ViewGroup.LayoutParams(-1, -1));
      ViewGroup.LayoutParams layoutParams = this.mContentView.getLayoutParams();
      paramRefreshKernel.getRefreshLayout().getLayout().addView((View)frameLayout, i, layoutParams);
      this.mContentView = (View)frameLayout;
      if (paramView1 != null) {
        paramView1.setTag(R.id.srl_tag, "fixed-top");
        ViewGroup.LayoutParams layoutParams1 = paramView1.getLayoutParams();
        ViewGroup viewGroup = (ViewGroup)paramView1.getParent();
        i = viewGroup.indexOfChild(paramView1);
        viewGroup.removeView(paramView1);
        layoutParams1.height = SmartUtil.measureViewHeight(paramView1);
        viewGroup.addView((View)new Space(this.mContentView.getContext()), i, layoutParams1);
        frameLayout.addView(paramView1, 1, layoutParams1);
      } 
      if (paramView2 != null) {
        paramView2.setTag(R.id.srl_tag, "fixed-bottom");
        ViewGroup.LayoutParams layoutParams2 = paramView2.getLayoutParams();
        ViewGroup viewGroup = (ViewGroup)paramView2.getParent();
        i = viewGroup.indexOfChild(paramView2);
        viewGroup.removeView(paramView2);
        FrameLayout.LayoutParams layoutParams1 = new FrameLayout.LayoutParams(layoutParams2);
        layoutParams2.height = SmartUtil.measureViewHeight(paramView2);
        viewGroup.addView((View)new Space(this.mContentView.getContext()), i, layoutParams2);
        layoutParams1.gravity = 80;
        frameLayout.addView(paramView2, 1, (ViewGroup.LayoutParams)layoutParams1);
      } 
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\scwang\smart\refresh\layout\wrapper\RefreshContentWrapper.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */