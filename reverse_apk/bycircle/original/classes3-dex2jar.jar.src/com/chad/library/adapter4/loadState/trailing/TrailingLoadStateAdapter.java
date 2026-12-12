package com.chad.library.adapter4.loadState.trailing;

import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import androidx.recyclerview.widget.StaggeredGridLayoutManager;
import com.chad.library.adapter4.loadState.LoadState;
import com.chad.library.adapter4.loadState.LoadStateAdapter;
import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;

@Metadata(d1 = {"\000H\n\002\030\002\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\013\n\002\b\007\n\002\030\002\n\002\b\004\n\002\020\b\n\002\b\005\n\002\020\002\n\002\b\006\n\002\030\002\n\002\b\002\n\002\020\025\n\002\b\n\n\002\020\016\n\002\b\002\b&\030\000*\b\b\000\020\001*\0020\0022\b\022\004\022\002H\0010\003:\001.B\017\022\b\b\002\020\004\032\0020\005¢\006\002\020\006J\006\020\027\032\0020\030J\035\020\031\032\0020\0302\006\020\032\032\0020\0222\006\020\033\032\0020\022H\000¢\006\002\b\034J\020\020\035\032\0020\0052\006\020\036\032\0020\037H\026J\022\020 \032\0020\0222\b\020!\032\004\030\0010\"H\002J\006\020#\032\0020\030J\006\020$\032\0020\030J\b\020%\032\0020\005H\002J\b\020&\032\0020\030H\002J\025\020'\032\0020\0302\006\020(\032\0028\000H\027¢\006\002\020)J\026\020*\032\b\022\004\022\0028\0000\0002\b\020+\032\004\030\0010\rJ\b\020,\032\0020-H\026R\032\020\007\032\0020\005X\016¢\006\016\n\000\032\004\b\007\020\b\"\004\b\t\020\006R\021\020\004\032\0020\005¢\006\b\n\000\032\004\b\004\020\bR\016\020\n\032\0020\005X\016¢\006\002\n\000R\016\020\013\032\0020\005X\016¢\006\002\n\000R\"\020\016\032\004\030\0010\r2\b\020\f\032\004\030\0010\r@BX\016¢\006\b\n\000\032\004\b\017\020\020R\032\020\021\032\0020\022X\016¢\006\016\n\000\032\004\b\023\020\024\"\004\b\025\020\026¨\006/"}, d2 = {"Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter;", "VH", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "Lcom/chad/library/adapter4/loadState/LoadStateAdapter;", "isLoadEndDisplay", "", "(Z)V", "isAutoLoadMore", "()Z", "setAutoLoadMore", "mDelayNextLoadFlag", "mNotFullPageNextLoadFlag", "<set-?>", "Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter$OnTrailingListener;", "onTrailingListener", "getOnTrailingListener", "()Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter$OnTrailingListener;", "preloadSize", "", "getPreloadSize", "()I", "setPreloadSize", "(I)V", "checkDisableLoadMoreIfNotFullPage", "", "checkPreload", "itemCount", "currentPosition", "checkPreload$com_github_CymChad_brvah", "displayLoadStateAsItem", "loadState", "Lcom/chad/library/adapter4/loadState/LoadState;", "getTheBiggestNumber", "numbers", "", "invokeFailRetry", "invokeLoadMore", "isFullScreen", "loadAction", "onViewAttachedToWindow", "holder", "(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V", "setOnLoadMoreListener", "listener", "toString", "", "OnTrailingListener", "com.github.CymChad.brvah"}, k = 1, mv = {1, 9, 0}, xi = 48)
public abstract class TrailingLoadStateAdapter<VH extends RecyclerView.ViewHolder> extends LoadStateAdapter<VH> {
  private boolean isAutoLoadMore;
  
  private final boolean isLoadEndDisplay;
  
  private boolean mDelayNextLoadFlag;
  
  private boolean mNotFullPageNextLoadFlag;
  
  private OnTrailingListener onTrailingListener;
  
  private int preloadSize;
  
  public TrailingLoadStateAdapter() {
    this(false, 1, (DefaultConstructorMarker)null);
  }
  
  public TrailingLoadStateAdapter(boolean paramBoolean) {
    this.isLoadEndDisplay = paramBoolean;
    this.isAutoLoadMore = true;
  }
  
  private static final void checkDisableLoadMoreIfNotFullPage$lambda$1(TrailingLoadStateAdapter paramTrailingLoadStateAdapter) {
    Intrinsics.checkNotNullParameter(paramTrailingLoadStateAdapter, "this$0");
    if (paramTrailingLoadStateAdapter.isFullScreen())
      paramTrailingLoadStateAdapter.mNotFullPageNextLoadFlag = false; 
  }
  
  private static final void checkDisableLoadMoreIfNotFullPage$lambda$2(RecyclerView.LayoutManager paramLayoutManager, TrailingLoadStateAdapter paramTrailingLoadStateAdapter, RecyclerView paramRecyclerView) {
    Intrinsics.checkNotNullParameter(paramLayoutManager, "$manager");
    Intrinsics.checkNotNullParameter(paramTrailingLoadStateAdapter, "this$0");
    Intrinsics.checkNotNullParameter(paramRecyclerView, "$recyclerView");
    StaggeredGridLayoutManager staggeredGridLayoutManager = (StaggeredGridLayoutManager)paramLayoutManager;
    int[] arrayOfInt = new int[staggeredGridLayoutManager.getSpanCount()];
    staggeredGridLayoutManager.findLastCompletelyVisibleItemPositions(arrayOfInt);
    int i = paramTrailingLoadStateAdapter.getTheBiggestNumber(arrayOfInt);
    RecyclerView.Adapter adapter = paramRecyclerView.getAdapter();
    if (adapter == null || i + 1 != adapter.getItemCount())
      paramTrailingLoadStateAdapter.mNotFullPageNextLoadFlag = false; 
  }
  
  private final int getTheBiggestNumber(int[] paramArrayOfint) {
    int i = -1;
    int j = i;
    if (paramArrayOfint != null)
      if (paramArrayOfint.length == 0) {
        j = i;
      } else {
        int k = paramArrayOfint.length;
        byte b = 0;
        while (true) {
          j = i;
          if (b < k) {
            int m = paramArrayOfint[b];
            j = i;
            if (m > i)
              j = m; 
            b++;
            i = j;
            continue;
          } 
          break;
        } 
      }  
    return j;
  }
  
  private final boolean isFullScreen() {
    RecyclerView recyclerView = getRecyclerView();
    boolean bool2 = true;
    boolean bool1 = bool2;
    if (recyclerView != null) {
      RecyclerView.Adapter adapter = recyclerView.getAdapter();
      if (adapter == null) {
        bool1 = bool2;
      } else {
        recyclerView = getRecyclerView();
        LinearLayoutManager linearLayoutManager = null;
        if (recyclerView != null) {
          RecyclerView.LayoutManager layoutManager = recyclerView.getLayoutManager();
        } else {
          recyclerView = null;
        } 
        if (recyclerView instanceof LinearLayoutManager)
          linearLayoutManager = (LinearLayoutManager)recyclerView; 
        if (linearLayoutManager == null)
          return true; 
        bool1 = bool2;
        if (linearLayoutManager.findLastCompletelyVisibleItemPosition() + 1 == adapter.getItemCount())
          if (linearLayoutManager.findFirstCompletelyVisibleItemPosition() != 0) {
            bool1 = bool2;
          } else {
            bool1 = false;
          }  
      } 
    } 
    return bool1;
  }
  
  private final void loadAction() {
    if (this.isAutoLoadMore) {
      OnTrailingListener onTrailingListener = this.onTrailingListener;
      if ((onTrailingListener == null || onTrailingListener.isAllowLoading()) && !this.mNotFullPageNextLoadFlag && !this.mDelayNextLoadFlag && getLoadState() instanceof LoadState.NotLoading && !getLoadState().getEndOfPaginationReached()) {
        RecyclerView recyclerView = getRecyclerView();
        if (recyclerView == null)
          return; 
        if (recyclerView.isComputingLayout()) {
          this.mDelayNextLoadFlag = true;
          recyclerView.post(new TrailingLoadStateAdapter$$ExternalSyntheticLambda0(this));
          return;
        } 
        invokeLoadMore();
      } 
    } 
  }
  
  private static final void loadAction$lambda$0(TrailingLoadStateAdapter paramTrailingLoadStateAdapter) {
    Intrinsics.checkNotNullParameter(paramTrailingLoadStateAdapter, "this$0");
    paramTrailingLoadStateAdapter.mDelayNextLoadFlag = false;
    paramTrailingLoadStateAdapter.invokeLoadMore();
  }
  
  public final void checkDisableLoadMoreIfNotFullPage() {
    this.mNotFullPageNextLoadFlag = true;
    RecyclerView recyclerView = getRecyclerView();
    if (recyclerView == null)
      return; 
    RecyclerView.LayoutManager layoutManager = recyclerView.getLayoutManager();
    if (layoutManager == null)
      return; 
    if (layoutManager instanceof LinearLayoutManager) {
      recyclerView.post(new TrailingLoadStateAdapter$$ExternalSyntheticLambda1(this));
    } else if (layoutManager instanceof StaggeredGridLayoutManager) {
      recyclerView.post(new TrailingLoadStateAdapter$$ExternalSyntheticLambda2(layoutManager, this, recyclerView));
    } 
  }
  
  public final void checkPreload$com_github_CymChad_brvah(int paramInt1, int paramInt2) {
    if (paramInt2 > paramInt1 - 1)
      return; 
    if (paramInt1 - paramInt2 - 1 <= this.preloadSize)
      loadAction(); 
  }
  
  public boolean displayLoadStateAsItem(LoadState paramLoadState) {
    Intrinsics.checkNotNullParameter(paramLoadState, "loadState");
    if (!super.displayLoadStateAsItem(paramLoadState)) {
      null = paramLoadState instanceof LoadState.NotLoading;
      return ((null && !paramLoadState.getEndOfPaginationReached()) || (this.isLoadEndDisplay && null && paramLoadState.getEndOfPaginationReached()));
    } 
    return true;
  }
  
  public final OnTrailingListener getOnTrailingListener() {
    return this.onTrailingListener;
  }
  
  public final int getPreloadSize() {
    return this.preloadSize;
  }
  
  public final void invokeFailRetry() {
    setLoadState((LoadState)LoadState.Loading.INSTANCE);
    OnTrailingListener onTrailingListener = this.onTrailingListener;
    if (onTrailingListener != null)
      onTrailingListener.onFailRetry(); 
  }
  
  public final void invokeLoadMore() {
    setLoadState((LoadState)LoadState.Loading.INSTANCE);
    OnTrailingListener onTrailingListener = this.onTrailingListener;
    if (onTrailingListener != null)
      onTrailingListener.onLoad(); 
  }
  
  public final boolean isAutoLoadMore() {
    return this.isAutoLoadMore;
  }
  
  public final boolean isLoadEndDisplay() {
    return this.isLoadEndDisplay;
  }
  
  public void onViewAttachedToWindow(VH paramVH) {
    Intrinsics.checkNotNullParameter(paramVH, "holder");
    loadAction();
  }
  
  public final void setAutoLoadMore(boolean paramBoolean) {
    this.isAutoLoadMore = paramBoolean;
  }
  
  public final TrailingLoadStateAdapter<VH> setOnLoadMoreListener(OnTrailingListener paramOnTrailingListener) {
    TrailingLoadStateAdapter trailingLoadStateAdapter = this;
    this.onTrailingListener = paramOnTrailingListener;
    return this;
  }
  
  public final void setPreloadSize(int paramInt) {
    this.preloadSize = paramInt;
  }
  
  public String toString() {
    return StringsKt.trimIndent("\n            TrailingLoadStateAdapter ->\n            [isLoadEndDisplay: " + this.isLoadEndDisplay + "],\n            [isAutoLoadMore: " + this.isAutoLoadMore + "],\n            [preloadSize: " + this.preloadSize + "],\n            [loadState: " + getLoadState() + "]\n        ");
  }
  
  @Metadata(d1 = {"\000\030\n\002\030\002\n\002\020\000\n\000\n\002\020\013\n\000\n\002\020\002\n\002\b\002\bf\030\0002\0020\001J\b\020\002\032\0020\003H\026J\b\020\004\032\0020\005H&J\b\020\006\032\0020\005H&ø\001\000\002\006\n\004\b!0\001¨\006\007À\006\001"}, d2 = {"Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter$OnTrailingListener;", "", "isAllowLoading", "", "onFailRetry", "", "onLoad", "com.github.CymChad.brvah"}, k = 1, mv = {1, 9, 0}, xi = 48)
  public static interface OnTrailingListener {
    default boolean isAllowLoading() {
      return true;
    }
    
    void onFailRetry();
    
    void onLoad();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\chad\library\adapter4\loadState\trailing\TrailingLoadStateAdapter.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */