package com.chad.library.adapter4.loadState;

import android.view.ViewGroup;
import androidx.recyclerview.widget.RecyclerView;
import com.chad.library.adapter4.fullspan.FullSpanAdapterType;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

@Metadata(d1 = {"\000`\n\002\030\002\n\000\n\002\030\002\n\002\030\002\n\002\030\002\n\002\b\002\n\002\020\013\n\002\b\002\n\002\030\002\n\002\b\005\n\002\030\002\n\002\030\002\n\002\030\002\n\000\n\002\030\002\n\002\b\004\n\002\020\002\n\002\b\003\n\002\020\b\n\002\b\t\n\002\020!\n\002\020\000\n\002\b\003\n\002\030\002\n\002\b\007\b&\030\000*\b\b\000\020\001*\0020\0022\b\022\004\022\002H\0010\0032\0020\004:\0012B\005¢\006\002\020\005J\016\020\030\032\0020\0312\006\020\032\032\0020\021J\020\020\033\032\0020\0072\006\020\t\032\0020\nH\026J\006\020\034\032\0020\035J\016\020\036\032\0020\0352\006\020\037\032\0020\035J\020\020 \032\0020\0352\006\020\t\032\0020\nH\026J\020\020!\032\0020\0312\006\020\025\032\0020\024H\027J\035\020\"\032\0020\0312\006\020#\032\0028\0002\006\020\t\032\0020\nH&¢\006\002\020$J\033\020\"\032\0020\0312\006\020#\032\0028\0002\006\020\037\032\0020\035¢\006\002\020%J)\020\"\032\0020\0312\006\020#\032\0028\0002\006\020\037\032\0020\0352\f\020&\032\b\022\004\022\0020(0'¢\006\002\020)J\035\020*\032\0028\0002\006\020+\032\0020,2\006\020\t\032\0020\nH&¢\006\002\020-J\033\020*\032\0028\0002\006\020+\032\0020,2\006\020.\032\0020\035¢\006\002\020/J\020\0200\032\0020\0312\006\020\025\032\0020\024H\027J\016\0201\032\0020\0312\006\020\032\032\0020\021R\021\020\006\032\0020\0078F¢\006\006\032\004\b\006\020\bR$\020\t\032\0020\n2\006\020\t\032\0020\n@FX\016¢\006\016\n\000\032\004\b\013\020\f\"\004\b\r\020\016R\036\020\017\032\022\022\004\022\0020\0210\020j\b\022\004\022\0020\021`\022X\004¢\006\002\n\000R\"\020\025\032\004\030\0010\0242\b\020\023\032\004\030\0010\024@BX\016¢\006\b\n\000\032\004\b\026\020\027¨\0063"}, d2 = {"Lcom/chad/library/adapter4/loadState/LoadStateAdapter;", "VH", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "Landroidx/recyclerview/widget/RecyclerView$Adapter;", "Lcom/chad/library/adapter4/fullspan/FullSpanAdapterType;", "()V", "isLoading", "", "()Z", "loadState", "Lcom/chad/library/adapter4/loadState/LoadState;", "getLoadState", "()Lcom/chad/library/adapter4/loadState/LoadState;", "setLoadState", "(Lcom/chad/library/adapter4/loadState/LoadState;)V", "loadStateListeners", "Ljava/util/ArrayList;", "Lcom/chad/library/adapter4/loadState/LoadStateAdapter$LoadStateListener;", "Lkotlin/collections/ArrayList;", "<set-?>", "Landroidx/recyclerview/widget/RecyclerView;", "recyclerView", "getRecyclerView", "()Landroidx/recyclerview/widget/RecyclerView;", "addLoadStateListener", "", "listener", "displayLoadStateAsItem", "getItemCount", "", "getItemViewType", "position", "getStateViewType", "onAttachedToRecyclerView", "onBindViewHolder", "holder", "(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Lcom/chad/library/adapter4/loadState/LoadState;)V", "(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V", "payloads", "", "", "(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;ILjava/util/List;)V", "onCreateViewHolder", "parent", "Landroid/view/ViewGroup;", "(Landroid/view/ViewGroup;Lcom/chad/library/adapter4/loadState/LoadState;)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "viewType", "(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "onDetachedFromRecyclerView", "removeLoadStateListener", "LoadStateListener", "com.github.CymChad.brvah"}, k = 1, mv = {1, 9, 0}, xi = 48)
public abstract class LoadStateAdapter<VH extends RecyclerView.ViewHolder> extends RecyclerView.Adapter<VH> implements FullSpanAdapterType {
  private LoadState loadState = LoadState.None.INSTANCE;
  
  private final ArrayList<LoadStateListener> loadStateListeners = new ArrayList<>(0);
  
  private RecyclerView recyclerView;
  
  public final void addLoadStateListener(LoadStateListener paramLoadStateListener) {
    Intrinsics.checkNotNullParameter(paramLoadStateListener, "listener");
    this.loadStateListeners.add(paramLoadStateListener);
  }
  
  public boolean displayLoadStateAsItem(LoadState paramLoadState) {
    Intrinsics.checkNotNullParameter(paramLoadState, "loadState");
    return (paramLoadState instanceof LoadState.Loading || paramLoadState instanceof LoadState.Error);
  }
  
  public final int getItemCount() {
    return displayLoadStateAsItem(this.loadState);
  }
  
  public final int getItemViewType(int paramInt) {
    return getStateViewType(this.loadState);
  }
  
  public final LoadState getLoadState() {
    return this.loadState;
  }
  
  public final RecyclerView getRecyclerView() {
    return this.recyclerView;
  }
  
  public int getStateViewType(LoadState paramLoadState) {
    Intrinsics.checkNotNullParameter(paramLoadState, "loadState");
    return 0;
  }
  
  public final boolean isLoading() {
    return Intrinsics.areEqual(this.loadState, LoadState.Loading.INSTANCE);
  }
  
  public void onAttachedToRecyclerView(RecyclerView paramRecyclerView) {
    Intrinsics.checkNotNullParameter(paramRecyclerView, "recyclerView");
    this.recyclerView = paramRecyclerView;
  }
  
  public final void onBindViewHolder(VH paramVH, int paramInt) {
    Intrinsics.checkNotNullParameter(paramVH, "holder");
    onBindViewHolder(paramVH, this.loadState);
  }
  
  public final void onBindViewHolder(VH paramVH, int paramInt, List<Object> paramList) {
    Intrinsics.checkNotNullParameter(paramVH, "holder");
    Intrinsics.checkNotNullParameter(paramList, "payloads");
    super.onBindViewHolder((RecyclerView.ViewHolder)paramVH, paramInt, paramList);
  }
  
  public abstract void onBindViewHolder(VH paramVH, LoadState paramLoadState);
  
  public final VH onCreateViewHolder(ViewGroup paramViewGroup, int paramInt) {
    Intrinsics.checkNotNullParameter(paramViewGroup, "parent");
    return onCreateViewHolder(paramViewGroup, this.loadState);
  }
  
  public abstract VH onCreateViewHolder(ViewGroup paramViewGroup, LoadState paramLoadState);
  
  public void onDetachedFromRecyclerView(RecyclerView paramRecyclerView) {
    Intrinsics.checkNotNullParameter(paramRecyclerView, "recyclerView");
    this.recyclerView = null;
  }
  
  public final void removeLoadStateListener(LoadStateListener paramLoadStateListener) {
    Intrinsics.checkNotNullParameter(paramLoadStateListener, "listener");
    this.loadStateListeners.remove(paramLoadStateListener);
  }
  
  public final void setLoadState(LoadState paramLoadState) {
    Intrinsics.checkNotNullParameter(paramLoadState, "loadState");
    if (!Intrinsics.areEqual(this.loadState, paramLoadState)) {
      LoadState loadState = this.loadState;
      boolean bool1 = displayLoadStateAsItem(loadState);
      boolean bool2 = displayLoadStateAsItem(paramLoadState);
      if (bool1 && !bool2) {
        notifyItemRemoved(0);
      } else if (bool2 && !bool1) {
        notifyItemInserted(0);
      } else if (bool1 && bool2) {
        notifyItemChanged(0);
      } 
      this.loadState = paramLoadState;
      Iterator<LoadStateListener> iterator = this.loadStateListeners.iterator();
      while (iterator.hasNext())
        ((LoadStateListener)iterator.next()).loadState(loadState, paramLoadState); 
    } 
  }
  
  @Metadata(d1 = {"\000\030\n\002\030\002\n\002\020\000\n\000\n\002\020\002\n\000\n\002\030\002\n\002\b\002\bæ\001\030\0002\0020\001J\030\020\002\032\0020\0032\006\020\004\032\0020\0052\006\020\006\032\0020\005H&ø\001\000\002\006\n\004\b!0\001¨\006\007À\006\001"}, d2 = {"Lcom/chad/library/adapter4/loadState/LoadStateAdapter$LoadStateListener;", "", "loadState", "", "previousState", "Lcom/chad/library/adapter4/loadState/LoadState;", "currentState", "com.github.CymChad.brvah"}, k = 1, mv = {1, 9, 0}, xi = 48)
  public static interface LoadStateListener {
    void loadState(LoadState param1LoadState1, LoadState param1LoadState2);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\chad\library\adapter4\loadState\LoadStateAdapter.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */