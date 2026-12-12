package com.chad.library.adapter4;

import androidx.recyclerview.widget.RecyclerView;
import java.util.Collection;
import java.util.List;
import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.ranges.IntRange;

@Metadata(d1 = {"\000@\n\002\030\002\n\000\n\002\020\000\n\000\n\002\030\002\n\002\030\002\n\002\b\t\n\002\020\002\n\002\b\002\n\002\020\b\n\002\b\002\n\002\020\036\n\002\b\002\n\002\020 \n\002\b\013\n\002\030\002\n\002\b\007\b&\030\000*\b\b\000\020\001*\0020\002*\b\b\001\020\003*\0020\0042\016\022\004\022\0020\002\022\004\022\002H\0030\005B\021\022\n\b\002\020\006\032\004\030\0018\000¢\006\002\020\007J\020\020\016\032\0020\0172\006\020\020\032\0020\002H\026J\030\020\016\032\0020\0172\006\020\021\032\0020\0222\006\020\020\032\0020\002H\026J\036\020\023\032\0020\0172\006\020\021\032\0020\0222\f\020\024\032\b\022\004\022\0020\0020\025H\026J\026\020\023\032\0020\0172\f\020\024\032\b\022\004\022\0020\0020\025H\026J\026\020\026\032\0020\0222\f\020\027\032\b\022\004\022\0020\0020\030H\004J\037\020\031\032\0020\0172\006\020\032\032\0028\0012\b\020\t\032\004\030\0018\000H$¢\006\002\020\033J-\020\031\032\0020\0172\006\020\032\032\0028\0012\b\020\t\032\004\030\0018\0002\f\020\034\032\b\022\004\022\0020\0020\030H\026¢\006\002\020\035J'\020\031\032\0020\0172\006\020\032\032\0028\0012\006\020\021\032\0020\0222\b\020\t\032\004\030\0010\002H\004¢\006\002\020\036J5\020\031\032\0020\0172\006\020\032\032\0028\0012\006\020\021\032\0020\0222\b\020\t\032\004\030\0010\0022\f\020\034\032\b\022\004\022\0020\0020\030H\004¢\006\002\020\037J\020\020 \032\0020\0172\006\020\020\032\0020\002H\026J\020\020!\032\0020\0172\006\020\021\032\0020\022H\026J\020\020\"\032\0020\0172\006\020#\032\0020$H\026J\031\020%\032\0020\0172\006\020\021\032\0020\0222\006\020\020\032\0020\002H\002J\037\020\f\032\0020\0172\b\020&\032\004\030\0018\0002\b\020'\032\004\030\0010\002¢\006\002\020(J\030\020)\032\0020\0172\016\020*\032\n\022\004\022\0020\002\030\0010\030H\026R(\020\t\032\004\030\0018\0002\b\020\b\032\004\030\0018\0008F@FX\016¢\006\f\032\004\b\n\020\013\"\004\b\f\020\007R\022\020\006\032\004\030\0018\000X\016¢\006\004\n\002\020\r¨\006+"}, d2 = {"Lcom/chad/library/adapter4/BaseSingleItemAdapter;", "T", "", "VH", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "Lcom/chad/library/adapter4/BaseQuickAdapter;", "mItem", "(Ljava/lang/Object;)V", "value", "item", "getItem", "()Ljava/lang/Object;", "setItem", "Ljava/lang/Object;", "add", "", "data", "position", "", "addAll", "collection", "", "getItemCount", "items", "", "onBindViewHolder", "holder", "(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Ljava/lang/Object;)V", "payloads", "(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Ljava/lang/Object;Ljava/util/List;)V", "(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;ILjava/lang/Object;)V", "(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;ILjava/lang/Object;Ljava/util/List;)V", "remove", "removeAt", "removeAtRange", "range", "Lkotlin/ranges/IntRange;", "set", "t", "payload", "(Ljava/lang/Object;Ljava/lang/Object;)V", "submitList", "list", "com.github.CymChad.brvah"}, k = 1, mv = {1, 9, 0}, xi = 48)
public abstract class BaseSingleItemAdapter<T, VH extends RecyclerView.ViewHolder> extends BaseQuickAdapter<Object, VH> {
  private T mItem;
  
  public BaseSingleItemAdapter() {
    this((Object)null, 1, (DefaultConstructorMarker)null);
  }
  
  public BaseSingleItemAdapter(T paramT) {
    super((List)null, 1, (DefaultConstructorMarker)null);
    this.mItem = paramT;
  }
  
  public void add(int paramInt, Object paramObject) {
    Intrinsics.checkNotNullParameter(paramObject, "data");
    throw new RuntimeException("Please use setItem()");
  }
  
  public void add(Object paramObject) {
    Intrinsics.checkNotNullParameter(paramObject, "data");
    throw new RuntimeException("Please use setItem()");
  }
  
  public void addAll(int paramInt, Collection<? extends Object> paramCollection) {
    Intrinsics.checkNotNullParameter(paramCollection, "collection");
    throw new RuntimeException("Please use setItem()");
  }
  
  public void addAll(Collection<? extends Object> paramCollection) {
    Intrinsics.checkNotNullParameter(paramCollection, "collection");
    throw new RuntimeException("Please use setItem()");
  }
  
  public final T getItem() {
    return this.mItem;
  }
  
  protected final int getItemCount(List<? extends Object> paramList) {
    Intrinsics.checkNotNullParameter(paramList, "items");
    return 1;
  }
  
  protected final void onBindViewHolder(VH paramVH, int paramInt, Object paramObject) {
    Intrinsics.checkNotNullParameter(paramVH, "holder");
    onBindViewHolder(paramVH, this.mItem);
  }
  
  protected final void onBindViewHolder(VH paramVH, int paramInt, Object paramObject, List<? extends Object> paramList) {
    Intrinsics.checkNotNullParameter(paramVH, "holder");
    Intrinsics.checkNotNullParameter(paramList, "payloads");
    onBindViewHolder(paramVH, this.mItem, paramList);
  }
  
  protected abstract void onBindViewHolder(VH paramVH, T paramT);
  
  public void onBindViewHolder(VH paramVH, T paramT, List<? extends Object> paramList) {
    Intrinsics.checkNotNullParameter(paramVH, "holder");
    Intrinsics.checkNotNullParameter(paramList, "payloads");
    onBindViewHolder(paramVH, paramT);
  }
  
  public void remove(Object paramObject) {
    Intrinsics.checkNotNullParameter(paramObject, "data");
    throw new RuntimeException("Please use setItem()");
  }
  
  public void removeAt(int paramInt) {
    throw new RuntimeException("Please use setItem()");
  }
  
  public void removeAtRange(IntRange paramIntRange) {
    Intrinsics.checkNotNullParameter(paramIntRange, "range");
    throw new RuntimeException("Please use setItem()");
  }
  
  public void set(int paramInt, Object paramObject) {
    Intrinsics.checkNotNullParameter(paramObject, "data");
    throw new RuntimeException("Please use setItem()");
  }
  
  public final void setItem(T paramT) {
    this.mItem = paramT;
    notifyItemChanged(0);
  }
  
  public final void setItem(T paramT, Object paramObject) {
    this.mItem = paramT;
    notifyItemChanged(0, paramObject);
  }
  
  public void submitList(List<? extends Object> paramList) {
    throw new RuntimeException("Please use setItem()");
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\chad\library\adapter4\BaseSingleItemAdapter.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */