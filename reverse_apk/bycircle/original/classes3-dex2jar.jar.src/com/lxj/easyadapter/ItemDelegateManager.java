package com.lxj.easyadapter;

import android.util.SparseArray;
import java.util.List;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

@Metadata(d1 = {"\0006\n\002\030\002\n\000\n\002\020\000\n\002\b\002\n\002\030\002\n\002\030\002\n\000\n\002\020\b\n\002\b\006\n\002\020\002\n\000\n\002\030\002\n\002\b\003\n\002\020 \n\002\b\t\030\000*\004\b\000\020\0012\0020\002B\005¢\006\002\020\003J\032\020\013\032\b\022\004\022\0028\0000\0002\f\020\f\032\b\022\004\022\0028\0000\006J\"\020\013\032\b\022\004\022\0028\0000\0002\006\020\r\032\0020\b2\f\020\f\032\b\022\004\022\0028\0000\006J5\020\016\032\0020\0172\006\020\020\032\0020\0212\006\020\022\032\0028\0002\006\020\023\032\0020\b2\020\b\002\020\024\032\n\022\004\022\0020\002\030\0010\025¢\006\002\020\026J\016\020\027\032\0020\b2\006\020\r\032\0020\bJ\024\020\030\032\b\022\004\022\0028\0000\0062\006\020\r\032\0020\bJ\033\020\031\032\0020\b2\006\020\022\032\0028\0002\006\020\023\032\0020\b¢\006\002\020\032J\024\020\031\032\0020\b2\f\020\033\032\b\022\004\022\0028\0000\006J\032\020\034\032\b\022\004\022\0028\0000\0002\f\020\f\032\b\022\004\022\0028\0000\006J\024\020\034\032\b\022\004\022\0028\0000\0002\006\020\035\032\0020\bR\032\020\004\032\016\022\n\022\b\022\004\022\0028\0000\0060\005X\016¢\006\002\n\000R\021\020\007\032\0020\b8F¢\006\006\032\004\b\t\020\n¨\006\036"}, d2 = {"Lcom/lxj/easyadapter/ItemDelegateManager;", "T", "", "()V", "delegates", "Landroid/util/SparseArray;", "Lcom/lxj/easyadapter/ItemDelegate;", "itemViewDelegateCount", "", "getItemViewDelegateCount", "()I", "addDelegate", "delegate", "viewType", "convert", "", "holder", "Lcom/lxj/easyadapter/ViewHolder;", "item", "position", "payloads", "", "(Lcom/lxj/easyadapter/ViewHolder;Ljava/lang/Object;ILjava/util/List;)V", "getItemLayoutId", "getItemViewDelegate", "getItemViewType", "(Ljava/lang/Object;I)I", "itemViewDelegate", "removeDelegate", "itemType", "easy-adapter_release"}, k = 1, mv = {1, 6, 0}, xi = 48)
public final class ItemDelegateManager<T> {
  private SparseArray<ItemDelegate<T>> delegates = new SparseArray();
  
  public final ItemDelegateManager<T> addDelegate(int paramInt, ItemDelegate<T> paramItemDelegate) {
    Intrinsics.checkNotNullParameter(paramItemDelegate, "delegate");
    if (this.delegates.get(paramInt) == null) {
      this.delegates.put(paramInt, paramItemDelegate);
      return this;
    } 
    throw new IllegalArgumentException("An ItemDelegate is already registered for the viewType = " + paramInt + ". Already registered ItemDelegate is " + this.delegates.get(paramInt));
  }
  
  public final ItemDelegateManager<T> addDelegate(ItemDelegate<T> paramItemDelegate) {
    Intrinsics.checkNotNullParameter(paramItemDelegate, "delegate");
    int i = this.delegates.size();
    this.delegates.put(i, paramItemDelegate);
    return this;
  }
  
  public final void convert(ViewHolder paramViewHolder, T paramT, int paramInt, List<? extends Object> paramList) {
    Intrinsics.checkNotNullParameter(paramViewHolder, "holder");
    int i = this.delegates.size();
    for (byte b = 0; b < i; b++) {
      ItemDelegate<T> itemDelegate = (ItemDelegate)this.delegates.valueAt(b);
      if (itemDelegate.isThisType(paramT, paramInt)) {
        List<? extends Object> list = paramList;
        if (list == null || list.isEmpty()) {
          itemDelegate.bind(paramViewHolder, paramT, paramInt);
          return;
        } 
        itemDelegate.bindWithPayloads(paramViewHolder, paramT, paramInt, paramList);
        return;
      } 
    } 
  }
  
  public final int getItemLayoutId(int paramInt) {
    return getItemViewDelegate(paramInt).getLayoutId();
  }
  
  public final ItemDelegate<T> getItemViewDelegate(int paramInt) {
    Object object = this.delegates.get(paramInt);
    Intrinsics.checkNotNull(object);
    return (ItemDelegate<T>)object;
  }
  
  public final int getItemViewDelegateCount() {
    return this.delegates.size();
  }
  
  public final int getItemViewType(ItemDelegate<T> paramItemDelegate) {
    Intrinsics.checkNotNullParameter(paramItemDelegate, "itemViewDelegate");
    return this.delegates.indexOfValue(paramItemDelegate);
  }
  
  public final int getItemViewType(T paramT, int paramInt) {
    int i = this.delegates.size() - 1;
    if (i >= 0)
      while (true) {
        int j = i - 1;
        if (((ItemDelegate<T>)this.delegates.valueAt(i)).isThisType(paramT, paramInt))
          return this.delegates.keyAt(i); 
        if (j < 0)
          break; 
        i = j;
      }  
    return 0;
  }
  
  public final ItemDelegateManager<T> removeDelegate(int paramInt) {
    paramInt = this.delegates.indexOfKey(paramInt);
    if (paramInt >= 0)
      this.delegates.removeAt(paramInt); 
    return this;
  }
  
  public final ItemDelegateManager<T> removeDelegate(ItemDelegate<T> paramItemDelegate) {
    Intrinsics.checkNotNullParameter(paramItemDelegate, "delegate");
    int i = this.delegates.indexOfValue(paramItemDelegate);
    if (i >= 0)
      this.delegates.removeAt(i); 
    return this;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\lxj\easyadapter\ItemDelegateManager.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */