package com.chad.library.adapter4.loadState.trailing;

import android.view.View;
import android.view.ViewGroup;
import androidx.recyclerview.widget.RecyclerView;
import com.chad.library.adapter4.R;
import com.chad.library.adapter4.loadState.LoadState;
import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

@Metadata(d1 = {"\0002\n\002\030\002\n\002\030\002\n\002\030\002\n\000\n\002\020\013\n\002\b\002\n\002\020\b\n\000\n\002\030\002\n\000\n\002\020\002\n\002\b\003\n\002\030\002\n\002\b\002\b\000\030\0002\b\022\004\022\0020\0020\001:\001\020B\017\022\b\b\002\020\003\032\0020\004¢\006\002\020\005J\020\020\006\032\0020\0072\006\020\b\032\0020\tH\026J\030\020\n\032\0020\0132\006\020\f\032\0020\0022\006\020\b\032\0020\tH\026J\030\020\r\032\0020\0022\006\020\016\032\0020\0172\006\020\b\032\0020\tH\026¨\006\021"}, d2 = {"Lcom/chad/library/adapter4/loadState/trailing/DefaultTrailingLoadStateAdapter;", "Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter;", "Lcom/chad/library/adapter4/loadState/trailing/DefaultTrailingLoadStateAdapter$TrailingLoadStateVH;", "isLoadEndDisplay", "", "(Z)V", "getStateViewType", "", "loadState", "Lcom/chad/library/adapter4/loadState/LoadState;", "onBindViewHolder", "", "holder", "onCreateViewHolder", "parent", "Landroid/view/ViewGroup;", "TrailingLoadStateVH", "com.github.CymChad.brvah"}, k = 1, mv = {1, 9, 0}, xi = 48)
public final class DefaultTrailingLoadStateAdapter extends TrailingLoadStateAdapter<DefaultTrailingLoadStateAdapter.TrailingLoadStateVH> {
  public DefaultTrailingLoadStateAdapter() {
    this(false, 1, (DefaultConstructorMarker)null);
  }
  
  public DefaultTrailingLoadStateAdapter(boolean paramBoolean) {
    super(paramBoolean);
  }
  
  private static final void onCreateViewHolder$lambda$2$lambda$0(DefaultTrailingLoadStateAdapter paramDefaultTrailingLoadStateAdapter, View paramView) {
    Intrinsics.checkNotNullParameter(paramDefaultTrailingLoadStateAdapter, "this$0");
    paramDefaultTrailingLoadStateAdapter.invokeFailRetry();
  }
  
  private static final void onCreateViewHolder$lambda$2$lambda$1(DefaultTrailingLoadStateAdapter paramDefaultTrailingLoadStateAdapter, View paramView) {
    Intrinsics.checkNotNullParameter(paramDefaultTrailingLoadStateAdapter, "this$0");
    paramDefaultTrailingLoadStateAdapter.invokeLoadMore();
  }
  
  public int getStateViewType(LoadState paramLoadState) {
    Intrinsics.checkNotNullParameter(paramLoadState, "loadState");
    return R.layout.brvah_trailing_load_more;
  }
  
  public void onBindViewHolder(TrailingLoadStateVH paramTrailingLoadStateVH, LoadState paramLoadState) {
    Intrinsics.checkNotNullParameter(paramTrailingLoadStateVH, "holder");
    Intrinsics.checkNotNullParameter(paramLoadState, "loadState");
    if (paramLoadState instanceof LoadState.NotLoading) {
      if (paramLoadState.getEndOfPaginationReached()) {
        paramTrailingLoadStateVH.getLoadCompleteView().setVisibility(8);
        paramTrailingLoadStateVH.getLoadingView().setVisibility(8);
        paramTrailingLoadStateVH.getLoadFailView().setVisibility(8);
        paramTrailingLoadStateVH.getLoadEndView().setVisibility(0);
      } else {
        paramTrailingLoadStateVH.getLoadCompleteView().setVisibility(0);
        paramTrailingLoadStateVH.getLoadingView().setVisibility(8);
        paramTrailingLoadStateVH.getLoadFailView().setVisibility(8);
        paramTrailingLoadStateVH.getLoadEndView().setVisibility(8);
      } 
    } else if (paramLoadState instanceof LoadState.Loading) {
      paramTrailingLoadStateVH.getLoadCompleteView().setVisibility(8);
      paramTrailingLoadStateVH.getLoadingView().setVisibility(0);
      paramTrailingLoadStateVH.getLoadFailView().setVisibility(8);
      paramTrailingLoadStateVH.getLoadEndView().setVisibility(8);
    } else if (paramLoadState instanceof LoadState.Error) {
      paramTrailingLoadStateVH.getLoadCompleteView().setVisibility(8);
      paramTrailingLoadStateVH.getLoadingView().setVisibility(8);
      paramTrailingLoadStateVH.getLoadFailView().setVisibility(0);
      paramTrailingLoadStateVH.getLoadEndView().setVisibility(8);
    } else if (paramLoadState instanceof LoadState.None) {
      paramTrailingLoadStateVH.getLoadCompleteView().setVisibility(8);
      paramTrailingLoadStateVH.getLoadingView().setVisibility(8);
      paramTrailingLoadStateVH.getLoadFailView().setVisibility(8);
      paramTrailingLoadStateVH.getLoadEndView().setVisibility(8);
    } 
  }
  
  public TrailingLoadStateVH onCreateViewHolder(ViewGroup paramViewGroup, LoadState paramLoadState) {
    Intrinsics.checkNotNullParameter(paramViewGroup, "parent");
    Intrinsics.checkNotNullParameter(paramLoadState, "loadState");
    TrailingLoadStateVH trailingLoadStateVH = new TrailingLoadStateVH(paramViewGroup, null, 2, null);
    trailingLoadStateVH.getLoadFailView().setOnClickListener(new DefaultTrailingLoadStateAdapter$$ExternalSyntheticLambda0(this));
    trailingLoadStateVH.getLoadCompleteView().setOnClickListener(new DefaultTrailingLoadStateAdapter$$ExternalSyntheticLambda1(this));
    return trailingLoadStateVH;
  }
  
  @Metadata(d1 = {"\000\030\n\002\030\002\n\002\030\002\n\000\n\002\030\002\n\000\n\002\030\002\n\002\b\013\b\000\030\0002\0020\001B\027\022\006\020\002\032\0020\003\022\b\b\002\020\004\032\0020\005¢\006\002\020\006R\021\020\007\032\0020\005¢\006\b\n\000\032\004\b\b\020\tR\021\020\n\032\0020\005¢\006\b\n\000\032\004\b\013\020\tR\021\020\f\032\0020\005¢\006\b\n\000\032\004\b\r\020\tR\021\020\016\032\0020\005¢\006\b\n\000\032\004\b\017\020\t¨\006\020"}, d2 = {"Lcom/chad/library/adapter4/loadState/trailing/DefaultTrailingLoadStateAdapter$TrailingLoadStateVH;", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "parent", "Landroid/view/ViewGroup;", "view", "Landroid/view/View;", "(Landroid/view/ViewGroup;Landroid/view/View;)V", "loadCompleteView", "getLoadCompleteView", "()Landroid/view/View;", "loadEndView", "getLoadEndView", "loadFailView", "getLoadFailView", "loadingView", "getLoadingView", "com.github.CymChad.brvah"}, k = 1, mv = {1, 9, 0}, xi = 48)
  public static final class TrailingLoadStateVH extends RecyclerView.ViewHolder {
    private final View loadCompleteView;
    
    private final View loadEndView;
    
    private final View loadFailView;
    
    private final View loadingView;
    
    public TrailingLoadStateVH(ViewGroup param1ViewGroup, View param1View) {
      super(param1View);
      View view = this.itemView.findViewById(R.id.load_more_load_complete_view);
      Intrinsics.checkNotNullExpressionValue(view, "findViewById(...)");
      this.loadCompleteView = view;
      view = this.itemView.findViewById(R.id.load_more_loading_view);
      Intrinsics.checkNotNullExpressionValue(view, "findViewById(...)");
      this.loadingView = view;
      view = this.itemView.findViewById(R.id.load_more_load_fail_view);
      Intrinsics.checkNotNullExpressionValue(view, "findViewById(...)");
      this.loadFailView = view;
      view = this.itemView.findViewById(R.id.load_more_load_end_view);
      Intrinsics.checkNotNullExpressionValue(view, "findViewById(...)");
      this.loadEndView = view;
    }
    
    public final View getLoadCompleteView() {
      return this.loadCompleteView;
    }
    
    public final View getLoadEndView() {
      return this.loadEndView;
    }
    
    public final View getLoadFailView() {
      return this.loadFailView;
    }
    
    public final View getLoadingView() {
      return this.loadingView;
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\chad\library\adapter4\loadState\trailing\DefaultTrailingLoadStateAdapter.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */