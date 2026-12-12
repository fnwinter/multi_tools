package com.chad.library.adapter4;

import androidx.recyclerview.widget.AdapterListUpdateCallback;
import androidx.recyclerview.widget.AsyncDifferConfig;
import androidx.recyclerview.widget.AsyncListDiffer;
import androidx.recyclerview.widget.DiffUtil;
import androidx.recyclerview.widget.ListUpdateCallback;
import androidx.recyclerview.widget.RecyclerView;
import java.util.Collection;
import java.util.Collections;
import java.util.List;
import kotlin.Metadata;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.ranges.IntRange;

@Metadata(d1 = {"\000b\n\002\030\002\n\000\n\002\020\000\n\000\n\002\030\002\n\002\030\002\n\000\n\002\030\002\n\002\b\002\n\002\020 \n\002\b\002\n\002\030\002\n\002\b\b\n\002\030\002\n\000\n\002\030\002\n\000\n\002\020\002\n\002\b\003\n\002\030\002\n\002\b\002\n\002\020\b\n\002\b\004\n\002\020\036\n\002\b\n\n\002\030\002\n\002\b\005\b&\030\000*\b\b\000\020\001*\0020\002*\b\b\001\020\003*\0020\0042\016\022\004\022\002H\001\022\004\022\002H\0030\005B\025\b\026\022\f\020\006\032\b\022\004\022\0028\0000\007¢\006\002\020\bB#\b\026\022\f\020\006\032\b\022\004\022\0028\0000\007\022\f\020\t\032\b\022\004\022\0028\0000\n¢\006\002\020\013B\025\b\026\022\f\020\f\032\b\022\004\022\0028\0000\r¢\006\002\020\016B!\022\f\020\f\032\b\022\004\022\0028\0000\r\022\f\020\t\032\b\022\004\022\0028\0000\n¢\006\002\020\017J\025\020\031\032\0020\0322\006\020\033\032\0028\000H\026¢\006\002\020\034J\037\020\031\032\0020\0322\006\020\033\032\0028\0002\b\020\035\032\004\030\0010\036H\026¢\006\002\020\037J\035\020\031\032\0020\0322\006\020 \032\0020!2\006\020\033\032\0028\000H\026¢\006\002\020\"J'\020\031\032\0020\0322\006\020 \032\0020!2\006\020\033\032\0028\0002\b\020\035\032\004\030\0010\036H\026¢\006\002\020#J\036\020$\032\0020\0322\006\020 \032\0020!2\f\020%\032\b\022\004\022\0028\0000&H\026J(\020$\032\0020\0322\006\020 \032\0020!2\f\020%\032\b\022\004\022\0028\0000&2\b\020\035\032\004\030\0010\036H\026J\026\020$\032\0020\0322\f\020%\032\b\022\004\022\0028\0000&H\026J \020$\032\0020\0322\f\020%\032\b\022\004\022\0028\0000&2\b\020\035\032\004\030\0010\036H\026J\030\020'\032\0020\0322\006\020(\032\0020!2\006\020)\032\0020!H\026J\"\020'\032\0020\0322\006\020(\032\0020!2\006\020)\032\0020!2\b\020\035\032\004\030\0010\036H\026J$\020*\032\0020\0322\f\020+\032\b\022\004\022\0028\0000\n2\f\020,\032\b\022\004\022\0028\0000\nH\026J\025\020-\032\0020\0322\006\020\033\032\0028\000H\026¢\006\002\020\034J\037\020-\032\0020\0322\006\020\033\032\0028\0002\b\020\035\032\004\030\0010\036H\026¢\006\002\020\037J\020\020.\032\0020\0322\006\020 \032\0020!H\026J\032\020.\032\0020\0322\006\020 \032\0020!2\b\020\035\032\004\030\0010\036H\026J\020\020/\032\0020\0322\006\0200\032\00201H\026J\032\020/\032\0020\0322\006\0200\032\002012\b\020\035\032\004\030\0010\036H\026J\036\0202\032\0020\0322\006\020 \032\0020!2\006\020\033\032\0028\000H\002¢\006\002\020\"J'\0202\032\0020\0322\006\020 \032\0020!2\006\020\033\032\0028\0002\b\020\035\032\004\030\0010\036H\026¢\006\002\020#J\030\0203\032\0020\0322\016\0204\032\n\022\004\022\0028\000\030\0010\nH\026J \0203\032\0020\0322\016\0204\032\n\022\004\022\0028\000\030\0010\n2\b\020\035\032\004\030\0010\036J\030\0205\032\0020\0322\006\020(\032\0020!2\006\020)\032\0020!H\026J\"\0205\032\0020\0322\006\020(\032\0020!2\006\020)\032\0020!2\b\020\035\032\004\030\0010\036H\026R0\020\t\032\b\022\004\022\0028\0000\n2\f\020\020\032\b\022\004\022\0028\0000\n8F@FX\016¢\006\f\032\004\b\021\020\022\"\004\b\023\020\024R\024\020\025\032\b\022\004\022\0028\0000\026X\004¢\006\002\n\000R\024\020\027\032\b\022\004\022\0028\0000\030X\004¢\006\002\n\000¨\0066"}, d2 = {"Lcom/chad/library/adapter4/BaseDifferAdapter;", "T", "", "VH", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "Lcom/chad/library/adapter4/BaseQuickAdapter;", "diffCallback", "Landroidx/recyclerview/widget/DiffUtil$ItemCallback;", "(Landroidx/recyclerview/widget/DiffUtil$ItemCallback;)V", "items", "", "(Landroidx/recyclerview/widget/DiffUtil$ItemCallback;Ljava/util/List;)V", "config", "Landroidx/recyclerview/widget/AsyncDifferConfig;", "(Landroidx/recyclerview/widget/AsyncDifferConfig;)V", "(Landroidx/recyclerview/widget/AsyncDifferConfig;Ljava/util/List;)V", "value", "getItems", "()Ljava/util/List;", "setItems", "(Ljava/util/List;)V", "mDiffer", "Landroidx/recyclerview/widget/AsyncListDiffer;", "mListener", "Landroidx/recyclerview/widget/AsyncListDiffer$ListListener;", "add", "", "data", "(Ljava/lang/Object;)V", "commitCallback", "Ljava/lang/Runnable;", "(Ljava/lang/Object;Ljava/lang/Runnable;)V", "position", "", "(ILjava/lang/Object;)V", "(ILjava/lang/Object;Ljava/lang/Runnable;)V", "addAll", "collection", "", "move", "fromPosition", "toPosition", "onCurrentListChanged", "previousList", "currentList", "remove", "removeAt", "removeAtRange", "range", "Lkotlin/ranges/IntRange;", "set", "submitList", "list", "swap", "com.github.CymChad.brvah"}, k = 1, mv = {1, 9, 0}, xi = 48)
public abstract class BaseDifferAdapter<T, VH extends RecyclerView.ViewHolder> extends BaseQuickAdapter<T, VH> {
  private final AsyncListDiffer<T> mDiffer;
  
  private final AsyncListDiffer.ListListener<T> mListener;
  
  public BaseDifferAdapter(AsyncDifferConfig<T> paramAsyncDifferConfig) {
    this(paramAsyncDifferConfig, CollectionsKt.emptyList());
  }
  
  public BaseDifferAdapter(AsyncDifferConfig<T> paramAsyncDifferConfig, List<? extends T> paramList) {
    super((List)null, 1, (DefaultConstructorMarker)null);
    AsyncListDiffer<T> asyncListDiffer = new AsyncListDiffer((ListUpdateCallback)new AdapterListUpdateCallback(this), paramAsyncDifferConfig);
    this.mDiffer = asyncListDiffer;
    BaseDifferAdapter$$ExternalSyntheticLambda0 baseDifferAdapter$$ExternalSyntheticLambda0 = new BaseDifferAdapter$$ExternalSyntheticLambda0(this);
    this.mListener = baseDifferAdapter$$ExternalSyntheticLambda0;
    asyncListDiffer.addListListener(baseDifferAdapter$$ExternalSyntheticLambda0);
    asyncListDiffer.submitList(paramList);
  }
  
  public BaseDifferAdapter(DiffUtil.ItemCallback<T> paramItemCallback) {
    this(paramItemCallback, CollectionsKt.emptyList());
  }
  
  public BaseDifferAdapter(DiffUtil.ItemCallback<T> paramItemCallback, List<? extends T> paramList) {
    this(asyncDifferConfig, paramList);
  }
  
  private static final void mListener$lambda$0(BaseDifferAdapter paramBaseDifferAdapter, List paramList1, List paramList2) {
    Intrinsics.checkNotNullParameter(paramBaseDifferAdapter, "this$0");
    Intrinsics.checkNotNullParameter(paramList1, "previousList");
    Intrinsics.checkNotNullParameter(paramList2, "currentList");
    boolean bool1 = paramBaseDifferAdapter.displayEmptyView(paramList1);
    boolean bool2 = paramBaseDifferAdapter.displayEmptyView(paramList2);
    if (bool1 && !bool2) {
      paramBaseDifferAdapter.notifyItemRemoved(0);
      paramBaseDifferAdapter.getRecyclerView().scrollToPosition(0);
    } else if (bool2 && !bool1) {
      paramBaseDifferAdapter.notifyItemInserted(0);
    } else if (bool1 && bool2) {
      paramBaseDifferAdapter.notifyItemChanged(0, Integer.valueOf(0));
    } 
    paramBaseDifferAdapter.onCurrentListChanged(paramList1, paramList2);
  }
  
  public void add(int paramInt, T paramT) {
    Intrinsics.checkNotNullParameter(paramT, "data");
    add(paramInt, paramT, (Runnable)null);
  }
  
  public void add(int paramInt, T paramT, Runnable paramRunnable) {
    Intrinsics.checkNotNullParameter(paramT, "data");
    if (paramInt <= getItems().size() && paramInt >= 0) {
      List<T> list = CollectionsKt.toMutableList(getItems());
      list.add(paramInt, paramT);
      submitList(list, paramRunnable);
      return;
    } 
    throw new IndexOutOfBoundsException("position: " + paramInt + ". size:" + getItems().size());
  }
  
  public void add(T paramT) {
    Intrinsics.checkNotNullParameter(paramT, "data");
    add(paramT, (Runnable)null);
  }
  
  public void add(T paramT, Runnable paramRunnable) {
    Intrinsics.checkNotNullParameter(paramT, "data");
    List<T> list = CollectionsKt.toMutableList(getItems());
    list.add(paramT);
    submitList(list, paramRunnable);
  }
  
  public void addAll(int paramInt, Collection<? extends T> paramCollection) {
    Intrinsics.checkNotNullParameter(paramCollection, "collection");
    addAll(paramInt, paramCollection, (Runnable)null);
  }
  
  public void addAll(int paramInt, Collection<? extends T> paramCollection, Runnable paramRunnable) {
    Intrinsics.checkNotNullParameter(paramCollection, "collection");
    if (paramInt <= getItems().size() && paramInt >= 0) {
      List<T> list = CollectionsKt.toMutableList(getItems());
      list.addAll(paramInt, paramCollection);
      submitList(list, paramRunnable);
      return;
    } 
    throw new IndexOutOfBoundsException("position: " + paramInt + ". size:" + getItems().size());
  }
  
  public void addAll(Collection<? extends T> paramCollection) {
    Intrinsics.checkNotNullParameter(paramCollection, "collection");
    addAll(paramCollection, (Runnable)null);
  }
  
  public void addAll(Collection<? extends T> paramCollection, Runnable paramRunnable) {
    Intrinsics.checkNotNullParameter(paramCollection, "collection");
    List<T> list = CollectionsKt.toMutableList(getItems());
    list.addAll(paramCollection);
    submitList(list, paramRunnable);
  }
  
  public final List<T> getItems() {
    List<T> list = this.mDiffer.getCurrentList();
    Intrinsics.checkNotNullExpressionValue(list, "getCurrentList(...)");
    return list;
  }
  
  public void move(int paramInt1, int paramInt2) {
    move(paramInt1, paramInt2, (Runnable)null);
  }
  
  public void move(int paramInt1, int paramInt2, Runnable paramRunnable) {
    if ((paramInt1 >= 0 && paramInt1 < getItems().size()) || (paramInt2 >= 0 && paramInt2 < getItems().size())) {
      List<? extends T> list = CollectionsKt.toMutableList(getItems());
      list.add(paramInt2, list.remove(paramInt1));
      submitList(list, paramRunnable);
    } 
  }
  
  public void onCurrentListChanged(List<? extends T> paramList1, List<? extends T> paramList2) {
    Intrinsics.checkNotNullParameter(paramList1, "previousList");
    Intrinsics.checkNotNullParameter(paramList2, "currentList");
  }
  
  public void remove(T paramT) {
    Intrinsics.checkNotNullParameter(paramT, "data");
    remove(paramT, (Runnable)null);
  }
  
  public void remove(T paramT, Runnable paramRunnable) {
    Intrinsics.checkNotNullParameter(paramT, "data");
    List<? extends T> list = CollectionsKt.toMutableList(getItems());
    list.remove(paramT);
    submitList(list, paramRunnable);
  }
  
  public void removeAt(int paramInt) {
    removeAt(paramInt, (Runnable)null);
  }
  
  public void removeAt(int paramInt, Runnable paramRunnable) {
    if (paramInt < getItems().size()) {
      List<? extends T> list = CollectionsKt.toMutableList(getItems());
      list.remove(paramInt);
      submitList(list, paramRunnable);
      return;
    } 
    throw new IndexOutOfBoundsException("position: " + paramInt + ". size:" + getItems().size());
  }
  
  public void removeAtRange(IntRange paramIntRange) {
    Intrinsics.checkNotNullParameter(paramIntRange, "range");
    removeAtRange(paramIntRange, (Runnable)null);
  }
  
  public void removeAtRange(IntRange paramIntRange, Runnable paramRunnable) {
    Intrinsics.checkNotNullParameter(paramIntRange, "range");
    if (paramIntRange.isEmpty())
      return; 
    if (paramIntRange.getFirst() < getItems().size()) {
      int i;
      if (paramIntRange.getLast() >= getItems().size()) {
        i = getItems().size() - 1;
      } else {
        i = paramIntRange.getLast();
      } 
      List<? extends T> list = CollectionsKt.toMutableList(getItems());
      int j = paramIntRange.getFirst();
      if (j <= i)
        while (true) {
          list.remove(i);
          if (i != j) {
            i--;
            continue;
          } 
          break;
        }  
      submitList(list, paramRunnable);
      return;
    } 
    throw new IndexOutOfBoundsException("Range first position: " + paramIntRange.getFirst() + " - last position: " + paramIntRange.getLast() + ". size:" + getItems().size());
  }
  
  public void set(int paramInt, T paramT) {
    Intrinsics.checkNotNullParameter(paramT, "data");
    set(paramInt, paramT, (Runnable)null);
  }
  
  public void set(int paramInt, T paramT, Runnable paramRunnable) {
    Intrinsics.checkNotNullParameter(paramT, "data");
    List<T> list = CollectionsKt.toMutableList(getItems());
    list.set(paramInt, paramT);
    submitList(list, paramRunnable);
  }
  
  public final void setItems(List<? extends T> paramList) {
    Intrinsics.checkNotNullParameter(paramList, "value");
    this.mDiffer.submitList(paramList, null);
  }
  
  public void submitList(List<? extends T> paramList) {
    this.mDiffer.submitList(paramList, null);
  }
  
  public final void submitList(List<? extends T> paramList, Runnable paramRunnable) {
    this.mDiffer.submitList(paramList, paramRunnable);
  }
  
  public void swap(int paramInt1, int paramInt2) {
    swap(paramInt1, paramInt2, (Runnable)null);
  }
  
  public void swap(int paramInt1, int paramInt2, Runnable paramRunnable) {
    if ((paramInt1 >= 0 && paramInt1 < getItems().size()) || (paramInt2 >= 0 && paramInt2 < getItems().size())) {
      List<?> list = CollectionsKt.toMutableList(getItems());
      Collections.swap(list, paramInt1, paramInt2);
      submitList((List)list, paramRunnable);
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\chad\library\adapter4\BaseDifferAdapter.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */