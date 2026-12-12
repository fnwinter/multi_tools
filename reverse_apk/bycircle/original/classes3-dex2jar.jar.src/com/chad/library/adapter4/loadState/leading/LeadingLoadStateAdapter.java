package com.chad.library.adapter4.loadState.leading;

import androidx.recyclerview.widget.RecyclerView;
import com.chad.library.adapter4.loadState.LoadState;
import com.chad.library.adapter4.loadState.LoadStateAdapter;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;

@Metadata(d1 = {"\000B\n\002\030\002\n\000\n\002\030\002\n\002\030\002\n\002\b\002\n\002\020\013\n\002\b\005\n\002\030\002\n\002\b\004\n\002\020\b\n\002\b\005\n\002\020\002\n\002\b\004\n\002\030\002\n\002\b\b\n\002\020\016\n\002\b\002\b&\030\000*\b\b\000\020\001*\0020\0022\b\022\004\022\002H\0010\003:\001&B\005¢\006\002\020\004J\025\020\026\032\0020\0272\006\020\030\032\0020\021H\000¢\006\002\b\031J\020\020\032\032\0020\0062\006\020\033\032\0020\034H\026J\006\020\035\032\0020\027J\b\020\036\032\0020\027H\002J\025\020\037\032\0020\0272\006\020 \032\0028\000H\027¢\006\002\020!J\026\020\"\032\b\022\004\022\0028\0000\0002\b\020#\032\004\030\0010\fJ\b\020$\032\0020%H\026R\032\020\005\032\0020\006X\016¢\006\016\n\000\032\004\b\005\020\007\"\004\b\b\020\tR\016\020\n\032\0020\006X\016¢\006\002\n\000R\"\020\r\032\004\030\0010\f2\b\020\013\032\004\030\0010\f@BX\016¢\006\b\n\000\032\004\b\016\020\017R\032\020\020\032\0020\021X\016¢\006\016\n\000\032\004\b\022\020\023\"\004\b\024\020\025¨\006'"}, d2 = {"Lcom/chad/library/adapter4/loadState/leading/LeadingLoadStateAdapter;", "VH", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "Lcom/chad/library/adapter4/loadState/LoadStateAdapter;", "()V", "isLoadEnable", "", "()Z", "setLoadEnable", "(Z)V", "mDelayNextLoadFlag", "<set-?>", "Lcom/chad/library/adapter4/loadState/leading/LeadingLoadStateAdapter$OnLeadingListener;", "onLeadingListener", "getOnLeadingListener", "()Lcom/chad/library/adapter4/loadState/leading/LeadingLoadStateAdapter$OnLeadingListener;", "preloadSize", "", "getPreloadSize", "()I", "setPreloadSize", "(I)V", "checkPreload", "", "currentPosition", "checkPreload$com_github_CymChad_brvah", "displayLoadStateAsItem", "loadState", "Lcom/chad/library/adapter4/loadState/LoadState;", "invokeLoad", "loadAction", "onViewAttachedToWindow", "holder", "(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V", "setOnLeadingListener", "listener", "toString", "", "OnLeadingListener", "com.github.CymChad.brvah"}, k = 1, mv = {1, 9, 0}, xi = 48)
public abstract class LeadingLoadStateAdapter<VH extends RecyclerView.ViewHolder> extends LoadStateAdapter<VH> {
  private boolean isLoadEnable = true;
  
  private boolean mDelayNextLoadFlag;
  
  private OnLeadingListener onLeadingListener;
  
  private int preloadSize;
  
  private final void loadAction() {
    if (this.isLoadEnable) {
      OnLeadingListener onLeadingListener = this.onLeadingListener;
      if (onLeadingListener == null || onLeadingListener.isAllowLoading()) {
        if (this.mDelayNextLoadFlag)
          return; 
        if (getLoadState() instanceof LoadState.NotLoading && !getLoadState().getEndOfPaginationReached()) {
          RecyclerView recyclerView = getRecyclerView();
          if (recyclerView == null)
            return; 
          if (recyclerView.isComputingLayout()) {
            this.mDelayNextLoadFlag = true;
            recyclerView.post(new LeadingLoadStateAdapter$$ExternalSyntheticLambda0(this));
            return;
          } 
          invokeLoad();
        } 
      } 
    } 
  }
  
  private static final void loadAction$lambda$0(LeadingLoadStateAdapter paramLeadingLoadStateAdapter) {
    Intrinsics.checkNotNullParameter(paramLeadingLoadStateAdapter, "this$0");
    paramLeadingLoadStateAdapter.mDelayNextLoadFlag = false;
    paramLeadingLoadStateAdapter.invokeLoad();
  }
  
  public final void checkPreload$com_github_CymChad_brvah(int paramInt) {
    if (paramInt < 0)
      return; 
    if (paramInt <= this.preloadSize)
      loadAction(); 
  }
  
  public boolean displayLoadStateAsItem(LoadState paramLoadState) {
    Intrinsics.checkNotNullParameter(paramLoadState, "loadState");
    return paramLoadState instanceof LoadState.Loading;
  }
  
  public final OnLeadingListener getOnLeadingListener() {
    return this.onLeadingListener;
  }
  
  public final int getPreloadSize() {
    return this.preloadSize;
  }
  
  public final void invokeLoad() {
    setLoadState((LoadState)LoadState.Loading.INSTANCE);
    OnLeadingListener onLeadingListener = this.onLeadingListener;
    if (onLeadingListener != null)
      onLeadingListener.onLoad(); 
  }
  
  public final boolean isLoadEnable() {
    return this.isLoadEnable;
  }
  
  public void onViewAttachedToWindow(VH paramVH) {
    Intrinsics.checkNotNullParameter(paramVH, "holder");
    loadAction();
  }
  
  public final void setLoadEnable(boolean paramBoolean) {
    this.isLoadEnable = paramBoolean;
  }
  
  public final LeadingLoadStateAdapter<VH> setOnLeadingListener(OnLeadingListener paramOnLeadingListener) {
    LeadingLoadStateAdapter leadingLoadStateAdapter = this;
    this.onLeadingListener = paramOnLeadingListener;
    return this;
  }
  
  public final void setPreloadSize(int paramInt) {
    this.preloadSize = paramInt;
  }
  
  public String toString() {
    return StringsKt.trimIndent("\n            LeadingLoadStateAdapter ->\n            [isLoadEnable: " + this.isLoadEnable + "],\n            [preloadSize: " + this.preloadSize + "],\n            [loadState: " + getLoadState() + "]\n        ");
  }
  
  @Metadata(d1 = {"\000\026\n\002\030\002\n\002\020\000\n\000\n\002\020\013\n\000\n\002\020\002\n\000\bf\030\0002\0020\001J\b\020\002\032\0020\003H\026J\b\020\004\032\0020\005H&ø\001\000\002\006\n\004\b!0\001¨\006\006À\006\001"}, d2 = {"Lcom/chad/library/adapter4/loadState/leading/LeadingLoadStateAdapter$OnLeadingListener;", "", "isAllowLoading", "", "onLoad", "", "com.github.CymChad.brvah"}, k = 1, mv = {1, 9, 0}, xi = 48)
  public static interface OnLeadingListener {
    default boolean isAllowLoading() {
      return true;
    }
    
    void onLoad();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\chad\library\adapter4\loadState\leading\LeadingLoadStateAdapter.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */