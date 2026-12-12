package com.chad.library.adapter4.loadState.leading;

import android.view.View;
import android.view.ViewGroup;
import androidx.recyclerview.widget.RecyclerView;
import com.chad.library.adapter4.R;
import com.chad.library.adapter4.loadState.LoadState;
import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

@Metadata(d1 = {"\000,\n\002\030\002\n\002\030\002\n\002\030\002\n\002\b\002\n\002\020\b\n\000\n\002\030\002\n\000\n\002\020\002\n\002\b\003\n\002\030\002\n\002\b\002\b\000\030\0002\b\022\004\022\0020\0020\001:\001\016B\005¢\006\002\020\003J\020\020\004\032\0020\0052\006\020\006\032\0020\007H\026J\030\020\b\032\0020\t2\006\020\n\032\0020\0022\006\020\006\032\0020\007H\026J\030\020\013\032\0020\0022\006\020\f\032\0020\r2\006\020\006\032\0020\007H\026¨\006\017"}, d2 = {"Lcom/chad/library/adapter4/loadState/leading/DefaultLeadingLoadStateAdapter;", "Lcom/chad/library/adapter4/loadState/leading/LeadingLoadStateAdapter;", "Lcom/chad/library/adapter4/loadState/leading/DefaultLeadingLoadStateAdapter$LeadingLoadStateVH;", "()V", "getStateViewType", "", "loadState", "Lcom/chad/library/adapter4/loadState/LoadState;", "onBindViewHolder", "", "holder", "onCreateViewHolder", "parent", "Landroid/view/ViewGroup;", "LeadingLoadStateVH", "com.github.CymChad.brvah"}, k = 1, mv = {1, 9, 0}, xi = 48)
public final class DefaultLeadingLoadStateAdapter extends LeadingLoadStateAdapter<DefaultLeadingLoadStateAdapter.LeadingLoadStateVH> {
  public int getStateViewType(LoadState paramLoadState) {
    Intrinsics.checkNotNullParameter(paramLoadState, "loadState");
    return R.layout.brvah_leading_load_more;
  }
  
  public void onBindViewHolder(LeadingLoadStateVH paramLeadingLoadStateVH, LoadState paramLoadState) {
    Intrinsics.checkNotNullParameter(paramLeadingLoadStateVH, "holder");
    Intrinsics.checkNotNullParameter(paramLoadState, "loadState");
    if (paramLoadState instanceof LoadState.Loading) {
      paramLeadingLoadStateVH.getLoadingProgress().setVisibility(0);
    } else {
      paramLeadingLoadStateVH.getLoadingProgress().setVisibility(8);
    } 
  }
  
  public LeadingLoadStateVH onCreateViewHolder(ViewGroup paramViewGroup, LoadState paramLoadState) {
    Intrinsics.checkNotNullParameter(paramViewGroup, "parent");
    Intrinsics.checkNotNullParameter(paramLoadState, "loadState");
    return new LeadingLoadStateVH(paramViewGroup, null, 2, null);
  }
  
  @Metadata(d1 = {"\000\030\n\002\030\002\n\002\030\002\n\000\n\002\030\002\n\000\n\002\030\002\n\002\b\005\b\000\030\0002\0020\001B\027\022\006\020\002\032\0020\003\022\b\b\002\020\004\032\0020\005¢\006\002\020\006R\021\020\007\032\0020\005¢\006\b\n\000\032\004\b\b\020\t¨\006\n"}, d2 = {"Lcom/chad/library/adapter4/loadState/leading/DefaultLeadingLoadStateAdapter$LeadingLoadStateVH;", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "parent", "Landroid/view/ViewGroup;", "view", "Landroid/view/View;", "(Landroid/view/ViewGroup;Landroid/view/View;)V", "loadingProgress", "getLoadingProgress", "()Landroid/view/View;", "com.github.CymChad.brvah"}, k = 1, mv = {1, 9, 0}, xi = 48)
  public static final class LeadingLoadStateVH extends RecyclerView.ViewHolder {
    private final View loadingProgress;
    
    public LeadingLoadStateVH(ViewGroup param1ViewGroup, View param1View) {
      super(param1View);
      View view = this.itemView.findViewById(R.id.loading_progress);
      Intrinsics.checkNotNullExpressionValue(view, "findViewById(...)");
      this.loadingProgress = view;
    }
    
    public final View getLoadingProgress() {
      return this.loadingProgress;
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\chad\library\adapter4\loadState\leading\DefaultLeadingLoadStateAdapter.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */