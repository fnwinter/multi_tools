package com.scwang.smart.refresh.layout.api;

import android.view.View;
import android.view.ViewGroup;
import android.view.animation.Interpolator;
import com.scwang.smart.refresh.layout.constant.RefreshState;
import com.scwang.smart.refresh.layout.listener.OnLoadMoreListener;
import com.scwang.smart.refresh.layout.listener.OnMultiListener;
import com.scwang.smart.refresh.layout.listener.OnRefreshListener;
import com.scwang.smart.refresh.layout.listener.OnRefreshLoadMoreListener;
import com.scwang.smart.refresh.layout.listener.ScrollBoundaryDecider;

public interface RefreshLayout {
  boolean autoLoadMore();
  
  boolean autoLoadMore(int paramInt);
  
  boolean autoLoadMore(int paramInt1, int paramInt2, float paramFloat, boolean paramBoolean);
  
  boolean autoLoadMoreAnimationOnly();
  
  boolean autoRefresh();
  
  boolean autoRefresh(int paramInt);
  
  boolean autoRefresh(int paramInt1, int paramInt2, float paramFloat, boolean paramBoolean);
  
  boolean autoRefreshAnimationOnly();
  
  RefreshLayout closeHeaderOrFooter();
  
  RefreshLayout finishLoadMore();
  
  RefreshLayout finishLoadMore(int paramInt);
  
  RefreshLayout finishLoadMore(int paramInt, boolean paramBoolean1, boolean paramBoolean2);
  
  RefreshLayout finishLoadMore(boolean paramBoolean);
  
  RefreshLayout finishLoadMoreWithNoMoreData();
  
  RefreshLayout finishRefresh();
  
  RefreshLayout finishRefresh(int paramInt);
  
  RefreshLayout finishRefresh(int paramInt, boolean paramBoolean, Boolean paramBoolean1);
  
  RefreshLayout finishRefresh(boolean paramBoolean);
  
  RefreshLayout finishRefreshWithNoMoreData();
  
  ViewGroup getLayout();
  
  RefreshFooter getRefreshFooter();
  
  RefreshHeader getRefreshHeader();
  
  RefreshState getState();
  
  boolean isLoading();
  
  boolean isRefreshing();
  
  RefreshLayout resetNoMoreData();
  
  RefreshLayout setDisableContentWhenLoading(boolean paramBoolean);
  
  RefreshLayout setDisableContentWhenRefresh(boolean paramBoolean);
  
  RefreshLayout setDragRate(float paramFloat);
  
  RefreshLayout setEnableAutoLoadMore(boolean paramBoolean);
  
  RefreshLayout setEnableClipFooterWhenFixedBehind(boolean paramBoolean);
  
  RefreshLayout setEnableClipHeaderWhenFixedBehind(boolean paramBoolean);
  
  RefreshLayout setEnableFooterFollowWhenNoMoreData(boolean paramBoolean);
  
  RefreshLayout setEnableFooterTranslationContent(boolean paramBoolean);
  
  RefreshLayout setEnableHeaderTranslationContent(boolean paramBoolean);
  
  RefreshLayout setEnableLoadMore(boolean paramBoolean);
  
  RefreshLayout setEnableLoadMoreWhenContentNotFull(boolean paramBoolean);
  
  RefreshLayout setEnableNestedScroll(boolean paramBoolean);
  
  RefreshLayout setEnableOverScrollBounce(boolean paramBoolean);
  
  RefreshLayout setEnableOverScrollDrag(boolean paramBoolean);
  
  RefreshLayout setEnablePureScrollMode(boolean paramBoolean);
  
  RefreshLayout setEnableRefresh(boolean paramBoolean);
  
  RefreshLayout setEnableScrollContentWhenLoaded(boolean paramBoolean);
  
  RefreshLayout setEnableScrollContentWhenRefreshed(boolean paramBoolean);
  
  RefreshLayout setFixedFooterViewId(int paramInt);
  
  RefreshLayout setFixedHeaderViewId(int paramInt);
  
  RefreshLayout setFooterHeight(float paramFloat);
  
  RefreshLayout setFooterHeightPx(int paramInt);
  
  RefreshLayout setFooterInsetStart(float paramFloat);
  
  RefreshLayout setFooterInsetStartPx(int paramInt);
  
  RefreshLayout setFooterMaxDragRate(float paramFloat);
  
  RefreshLayout setFooterTranslationViewId(int paramInt);
  
  RefreshLayout setFooterTriggerRate(float paramFloat);
  
  RefreshLayout setHeaderHeight(float paramFloat);
  
  RefreshLayout setHeaderHeightPx(int paramInt);
  
  RefreshLayout setHeaderInsetStart(float paramFloat);
  
  RefreshLayout setHeaderInsetStartPx(int paramInt);
  
  RefreshLayout setHeaderMaxDragRate(float paramFloat);
  
  RefreshLayout setHeaderTranslationViewId(int paramInt);
  
  RefreshLayout setHeaderTriggerRate(float paramFloat);
  
  RefreshLayout setNoMoreData(boolean paramBoolean);
  
  RefreshLayout setOnLoadMoreListener(OnLoadMoreListener paramOnLoadMoreListener);
  
  RefreshLayout setOnMultiListener(OnMultiListener paramOnMultiListener);
  
  RefreshLayout setOnRefreshListener(OnRefreshListener paramOnRefreshListener);
  
  RefreshLayout setOnRefreshLoadMoreListener(OnRefreshLoadMoreListener paramOnRefreshLoadMoreListener);
  
  RefreshLayout setPrimaryColors(int... paramVarArgs);
  
  RefreshLayout setPrimaryColorsId(int... paramVarArgs);
  
  RefreshLayout setReboundDuration(int paramInt);
  
  RefreshLayout setReboundInterpolator(Interpolator paramInterpolator);
  
  RefreshLayout setRefreshContent(View paramView);
  
  RefreshLayout setRefreshContent(View paramView, int paramInt1, int paramInt2);
  
  RefreshLayout setRefreshFooter(RefreshFooter paramRefreshFooter);
  
  RefreshLayout setRefreshFooter(RefreshFooter paramRefreshFooter, int paramInt1, int paramInt2);
  
  RefreshLayout setRefreshHeader(RefreshHeader paramRefreshHeader);
  
  RefreshLayout setRefreshHeader(RefreshHeader paramRefreshHeader, int paramInt1, int paramInt2);
  
  RefreshLayout setScrollBoundaryDecider(ScrollBoundaryDecider paramScrollBoundaryDecider);
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\scwang\smart\refresh\layout\api\RefreshLayout.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */