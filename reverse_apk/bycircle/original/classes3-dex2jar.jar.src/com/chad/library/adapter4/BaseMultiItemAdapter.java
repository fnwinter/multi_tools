package com.chad.library.adapter4;

import android.content.Context;
import android.util.SparseArray;
import android.view.ViewGroup;
import androidx.recyclerview.widget.RecyclerView;
import java.lang.ref.WeakReference;
import java.util.List;
import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

@Metadata(d1 = {"\000T\n\002\030\002\n\000\n\002\020\000\n\002\030\002\n\002\030\002\n\000\n\002\020 \n\002\b\002\n\002\030\002\n\000\n\002\030\002\n\002\030\002\n\002\b\003\n\002\020\b\n\002\b\007\n\002\020\013\n\002\b\002\n\002\020\002\n\002\b\006\n\002\030\002\n\000\n\002\030\002\n\002\b\n\b&\030\000*\b\b\000\020\001*\0020\0022\016\022\004\022\002H\001\022\004\022\0020\0040\003:\003+,-B\025\022\016\b\002\020\005\032\b\022\004\022\0028\0000\006¢\006\002\020\007J2\020\r\032\b\022\004\022\0028\0000\000\"\b\b\001\020\016*\0020\0042\006\020\017\032\0020\0202\022\020\021\032\016\022\004\022\0028\000\022\004\022\002H\0160\fJ\036\020\022\032\020\022\004\022\0028\000\022\004\022\0020\004\030\0010\f2\006\020\023\032\0020\004H\002J\036\020\024\032\0020\0202\006\020\025\032\0020\0202\f\020\026\032\b\022\004\022\0028\0000\006H\024J\020\020\027\032\0020\0302\006\020\031\032\0020\020H\026J'\020\032\032\0020\0332\006\020\023\032\0020\0042\006\020\025\032\0020\0202\b\020\034\032\004\030\0018\000H\024¢\006\002\020\035J5\020\032\032\0020\0332\006\020\023\032\0020\0042\006\020\025\032\0020\0202\b\020\034\032\004\030\0018\0002\f\020\036\032\b\022\004\022\0020\0020\006H\024¢\006\002\020\037J \020 \032\0020\0042\006\020!\032\0020\"2\006\020#\032\0020$2\006\020%\032\0020\020H\024J\020\020&\032\0020\0302\006\020\023\032\0020\004H\026J\034\020'\032\b\022\004\022\0028\0000\0002\016\020\021\032\n\022\004\022\0028\000\030\0010\tJ\020\020(\032\0020\0332\006\020\023\032\0020\004H\026J\020\020)\032\0020\0332\006\020\023\032\0020\004H\026J\020\020*\032\0020\0332\006\020\023\032\0020\004H\026R\026\020\b\032\n\022\004\022\0028\000\030\0010\tX\016¢\006\002\n\000R \020\n\032\024\022\020\022\016\022\004\022\0028\000\022\004\022\0020\0040\f0\013X\004¢\006\002\n\000¨\006."}, d2 = {"Lcom/chad/library/adapter4/BaseMultiItemAdapter;", "T", "", "Lcom/chad/library/adapter4/BaseQuickAdapter;", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "items", "", "(Ljava/util/List;)V", "onItemViewTypeListener", "Lcom/chad/library/adapter4/BaseMultiItemAdapter$OnItemViewTypeListener;", "typeViewHolders", "Landroid/util/SparseArray;", "Lcom/chad/library/adapter4/BaseMultiItemAdapter$OnMultiItemAdapterListener;", "addItemType", "V", "itemViewType", "", "listener", "findListener", "holder", "getItemViewType", "position", "list", "isFullSpanItem", "", "itemType", "onBindViewHolder", "", "item", "(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;ILjava/lang/Object;)V", "payloads", "(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;ILjava/lang/Object;Ljava/util/List;)V", "onCreateViewHolder", "context", "Landroid/content/Context;", "parent", "Landroid/view/ViewGroup;", "viewType", "onFailedToRecycleView", "onItemViewType", "onViewAttachedToWindow", "onViewDetachedFromWindow", "onViewRecycled", "OnItemViewTypeListener", "OnMultiItem", "OnMultiItemAdapterListener", "com.github.CymChad.brvah"}, k = 1, mv = {1, 9, 0}, xi = 48)
public abstract class BaseMultiItemAdapter<T> extends BaseQuickAdapter<T, RecyclerView.ViewHolder> {
  private OnItemViewTypeListener<T> onItemViewTypeListener;
  
  private final SparseArray<OnMultiItemAdapterListener<T, RecyclerView.ViewHolder>> typeViewHolders = new SparseArray(1);
  
  public BaseMultiItemAdapter() {
    this(null, 1, null);
  }
  
  public BaseMultiItemAdapter(List<? extends T> paramList) {
    super(paramList);
  }
  
  private final OnMultiItemAdapterListener<T, RecyclerView.ViewHolder> findListener(RecyclerView.ViewHolder paramViewHolder) {
    Object object = paramViewHolder.itemView.getTag(R.id.BaseQuickAdapter_key_multi);
    if (object instanceof OnMultiItemAdapterListener) {
      object = object;
    } else {
      object = null;
    } 
    return (OnMultiItemAdapterListener<T, RecyclerView.ViewHolder>)object;
  }
  
  public final <V extends RecyclerView.ViewHolder> BaseMultiItemAdapter<T> addItemType(int paramInt, OnMultiItemAdapterListener<T, V> paramOnMultiItemAdapterListener) {
    Intrinsics.checkNotNullParameter(paramOnMultiItemAdapterListener, "listener");
    BaseMultiItemAdapter baseMultiItemAdapter = this;
    if (paramOnMultiItemAdapterListener instanceof OnMultiItem)
      ((OnMultiItem)paramOnMultiItemAdapterListener).setWeakA$com_github_CymChad_brvah(new WeakReference<>(this)); 
    this.typeViewHolders.put(paramInt, paramOnMultiItemAdapterListener);
    return this;
  }
  
  protected int getItemViewType(int paramInt, List<? extends T> paramList) {
    Intrinsics.checkNotNullParameter(paramList, "list");
    OnItemViewTypeListener<T> onItemViewTypeListener = this.onItemViewTypeListener;
    if (onItemViewTypeListener != null) {
      paramInt = onItemViewTypeListener.onItemViewType(paramInt, paramList);
    } else {
      paramInt = super.getItemViewType(paramInt, paramList);
    } 
    return paramInt;
  }
  
  public boolean isFullSpanItem(int paramInt) {
    boolean bool = super.isFullSpanItem(paramInt);
    boolean bool2 = true;
    boolean bool1 = bool2;
    if (!bool) {
      OnMultiItemAdapterListener onMultiItemAdapterListener = (OnMultiItemAdapterListener)this.typeViewHolders.get(paramInt);
      if (onMultiItemAdapterListener != null && onMultiItemAdapterListener.isFullSpanItem(paramInt) == true) {
        bool1 = bool2;
      } else {
        bool1 = false;
      } 
    } 
    return bool1;
  }
  
  protected void onBindViewHolder(RecyclerView.ViewHolder paramViewHolder, int paramInt, T paramT) {
    Intrinsics.checkNotNullParameter(paramViewHolder, "holder");
    OnMultiItemAdapterListener<T, RecyclerView.ViewHolder> onMultiItemAdapterListener = findListener(paramViewHolder);
    if (onMultiItemAdapterListener != null)
      onMultiItemAdapterListener.onBind(paramViewHolder, paramInt, paramT); 
  }
  
  protected void onBindViewHolder(RecyclerView.ViewHolder paramViewHolder, int paramInt, T paramT, List<? extends Object> paramList) {
    Intrinsics.checkNotNullParameter(paramViewHolder, "holder");
    Intrinsics.checkNotNullParameter(paramList, "payloads");
    if (paramList.isEmpty()) {
      onBindViewHolder(paramViewHolder, paramInt, paramT);
      return;
    } 
    OnMultiItemAdapterListener<T, RecyclerView.ViewHolder> onMultiItemAdapterListener = findListener(paramViewHolder);
    if (onMultiItemAdapterListener != null)
      onMultiItemAdapterListener.onBind(paramViewHolder, paramInt, paramT, paramList); 
  }
  
  protected RecyclerView.ViewHolder onCreateViewHolder(Context paramContext, ViewGroup paramViewGroup, int paramInt) {
    Intrinsics.checkNotNullParameter(paramContext, "context");
    Intrinsics.checkNotNullParameter(paramViewGroup, "parent");
    OnMultiItemAdapterListener onMultiItemAdapterListener = (OnMultiItemAdapterListener)this.typeViewHolders.get(paramInt);
    if (onMultiItemAdapterListener != null) {
      Context context = paramViewGroup.getContext();
      Intrinsics.checkNotNullExpressionValue(context, "getContext(...)");
      paramViewGroup = (ViewGroup)onMultiItemAdapterListener.onCreate(context, paramViewGroup, paramInt);
      ((RecyclerView.ViewHolder)paramViewGroup).itemView.setTag(R.id.BaseQuickAdapter_key_multi, onMultiItemAdapterListener);
      return (RecyclerView.ViewHolder)paramViewGroup;
    } 
    throw new IllegalArgumentException("ViewType: " + paramInt + " not found onViewHolderListener，please use addItemType() first!");
  }
  
  public boolean onFailedToRecycleView(RecyclerView.ViewHolder paramViewHolder) {
    boolean bool;
    Intrinsics.checkNotNullParameter(paramViewHolder, "holder");
    OnMultiItemAdapterListener<T, RecyclerView.ViewHolder> onMultiItemAdapterListener = findListener(paramViewHolder);
    if (onMultiItemAdapterListener != null) {
      bool = onMultiItemAdapterListener.onFailedToRecycleView(paramViewHolder);
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public final BaseMultiItemAdapter<T> onItemViewType(OnItemViewTypeListener<T> paramOnItemViewTypeListener) {
    BaseMultiItemAdapter baseMultiItemAdapter = this;
    this.onItemViewTypeListener = paramOnItemViewTypeListener;
    return this;
  }
  
  public void onViewAttachedToWindow(RecyclerView.ViewHolder paramViewHolder) {
    Intrinsics.checkNotNullParameter(paramViewHolder, "holder");
    super.onViewAttachedToWindow(paramViewHolder);
    OnMultiItemAdapterListener<T, RecyclerView.ViewHolder> onMultiItemAdapterListener = findListener(paramViewHolder);
    if (onMultiItemAdapterListener != null)
      onMultiItemAdapterListener.onViewAttachedToWindow(paramViewHolder); 
  }
  
  public void onViewDetachedFromWindow(RecyclerView.ViewHolder paramViewHolder) {
    Intrinsics.checkNotNullParameter(paramViewHolder, "holder");
    super.onViewDetachedFromWindow(paramViewHolder);
    OnMultiItemAdapterListener<T, RecyclerView.ViewHolder> onMultiItemAdapterListener = findListener(paramViewHolder);
    if (onMultiItemAdapterListener != null)
      onMultiItemAdapterListener.onViewDetachedFromWindow(paramViewHolder); 
  }
  
  public void onViewRecycled(RecyclerView.ViewHolder paramViewHolder) {
    Intrinsics.checkNotNullParameter(paramViewHolder, "holder");
    super.onViewRecycled(paramViewHolder);
    OnMultiItemAdapterListener<T, RecyclerView.ViewHolder> onMultiItemAdapterListener = findListener(paramViewHolder);
    if (onMultiItemAdapterListener != null)
      onMultiItemAdapterListener.onViewRecycled(paramViewHolder); 
  }
  
  @Metadata(d1 = {"\000\032\n\002\030\002\n\000\n\002\020\000\n\000\n\002\020\b\n\002\b\002\n\002\020 \n\000\bæ\001\030\000*\004\b\001\020\0012\0020\002J\036\020\003\032\0020\0042\006\020\005\032\0020\0042\f\020\006\032\b\022\004\022\0028\0010\007H&ø\001\000\002\006\n\004\b!0\001¨\006\bÀ\006\001"}, d2 = {"Lcom/chad/library/adapter4/BaseMultiItemAdapter$OnItemViewTypeListener;", "T", "", "onItemViewType", "", "position", "list", "", "com.github.CymChad.brvah"}, k = 1, mv = {1, 9, 0}, xi = 48)
  public static interface OnItemViewTypeListener<T> {
    int onItemViewType(int param1Int, List<? extends T> param1List);
  }
  
  @Metadata(d1 = {"\0000\n\002\030\002\n\000\n\002\020\000\n\000\n\002\030\002\n\002\030\002\n\002\b\002\n\002\030\002\n\002\b\003\n\002\030\002\n\002\b\003\n\002\030\002\n\002\b\005\b&\030\000*\b\b\001\020\001*\0020\002*\b\b\002\020\003*\0020\0042\016\022\004\022\002H\001\022\004\022\002H\0030\005B\005¢\006\002\020\006R\031\020\007\032\n\022\004\022\0028\001\030\0010\b8F¢\006\006\032\004\b\t\020\nR\023\020\013\032\004\030\0010\f8F¢\006\006\032\004\b\r\020\016R(\020\017\032\020\022\n\022\b\022\004\022\0028\0010\b\030\0010\020X\016¢\006\016\n\000\032\004\b\021\020\022\"\004\b\023\020\024¨\006\025"}, d2 = {"Lcom/chad/library/adapter4/BaseMultiItemAdapter$OnMultiItem;", "T", "", "V", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "Lcom/chad/library/adapter4/BaseMultiItemAdapter$OnMultiItemAdapterListener;", "()V", "adapter", "Lcom/chad/library/adapter4/BaseMultiItemAdapter;", "getAdapter", "()Lcom/chad/library/adapter4/BaseMultiItemAdapter;", "context", "Landroid/content/Context;", "getContext", "()Landroid/content/Context;", "weakA", "Ljava/lang/ref/WeakReference;", "getWeakA$com_github_CymChad_brvah", "()Ljava/lang/ref/WeakReference;", "setWeakA$com_github_CymChad_brvah", "(Ljava/lang/ref/WeakReference;)V", "com.github.CymChad.brvah"}, k = 1, mv = {1, 9, 0}, xi = 48)
  public static abstract class OnMultiItem<T, V extends RecyclerView.ViewHolder> implements OnMultiItemAdapterListener<T, V> {
    private WeakReference<BaseMultiItemAdapter<T>> weakA;
    
    public final BaseMultiItemAdapter<T> getAdapter() {
      WeakReference<BaseMultiItemAdapter<T>> weakReference = this.weakA;
      if (weakReference != null) {
        BaseMultiItemAdapter baseMultiItemAdapter = weakReference.get();
      } else {
        weakReference = null;
      } 
      return (BaseMultiItemAdapter)weakReference;
    }
    
    public final Context getContext() {
      null = this.weakA;
      if (null != null) {
        BaseMultiItemAdapter baseMultiItemAdapter = null.get();
        if (baseMultiItemAdapter != null)
          return baseMultiItemAdapter.getContext(); 
      } 
      return null;
    }
    
    public final WeakReference<BaseMultiItemAdapter<T>> getWeakA$com_github_CymChad_brvah() {
      return this.weakA;
    }
    
    public final void setWeakA$com_github_CymChad_brvah(WeakReference<BaseMultiItemAdapter<T>> param1WeakReference) {
      this.weakA = param1WeakReference;
    }
  }
  
  @Metadata(d1 = {"\000<\n\002\030\002\n\002\b\002\n\002\030\002\n\002\020\000\n\000\n\002\020\013\n\000\n\002\020\b\n\000\n\002\020\002\n\002\b\005\n\002\020 \n\002\b\003\n\002\030\002\n\000\n\002\030\002\n\002\b\007\bf\030\000*\004\b\001\020\001*\b\b\002\020\002*\0020\0032\0020\004J\020\020\005\032\0020\0062\006\020\007\032\0020\bH\026J'\020\t\032\0020\n2\006\020\013\032\0028\0022\006\020\f\032\0020\b2\b\020\r\032\004\030\0018\001H&¢\006\002\020\016J5\020\t\032\0020\n2\006\020\013\032\0028\0022\006\020\f\032\0020\b2\b\020\r\032\004\030\0018\0012\f\020\017\032\b\022\004\022\0020\0040\020H\026¢\006\002\020\021J%\020\022\032\0028\0022\006\020\023\032\0020\0242\006\020\025\032\0020\0262\006\020\027\032\0020\bH&¢\006\002\020\030J\020\020\031\032\0020\0062\006\020\013\032\0020\003H\026J\020\020\032\032\0020\n2\006\020\013\032\0020\003H\026J\020\020\033\032\0020\n2\006\020\013\032\0020\003H\026J\020\020\034\032\0020\n2\006\020\013\032\0020\003H\026ø\001\000\002\006\n\004\b!0\001¨\006\035À\006\001"}, d2 = {"Lcom/chad/library/adapter4/BaseMultiItemAdapter$OnMultiItemAdapterListener;", "T", "V", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "", "isFullSpanItem", "", "itemType", "", "onBind", "", "holder", "position", "item", "(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;ILjava/lang/Object;)V", "payloads", "", "(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;ILjava/lang/Object;Ljava/util/List;)V", "onCreate", "context", "Landroid/content/Context;", "parent", "Landroid/view/ViewGroup;", "viewType", "(Landroid/content/Context;Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "onFailedToRecycleView", "onViewAttachedToWindow", "onViewDetachedFromWindow", "onViewRecycled", "com.github.CymChad.brvah"}, k = 1, mv = {1, 9, 0}, xi = 48)
  public static interface OnMultiItemAdapterListener<T, V extends RecyclerView.ViewHolder> {
    default boolean isFullSpanItem(int param1Int) {
      return false;
    }
    
    void onBind(V param1V, int param1Int, T param1T);
    
    default void onBind(V param1V, int param1Int, T param1T, List<? extends Object> param1List) {
      Intrinsics.checkNotNullParameter(param1V, "holder");
      Intrinsics.checkNotNullParameter(param1List, "payloads");
      onBind(param1V, param1Int, param1T);
    }
    
    V onCreate(Context param1Context, ViewGroup param1ViewGroup, int param1Int);
    
    default boolean onFailedToRecycleView(RecyclerView.ViewHolder param1ViewHolder) {
      Intrinsics.checkNotNullParameter(param1ViewHolder, "holder");
      return false;
    }
    
    default void onViewAttachedToWindow(RecyclerView.ViewHolder param1ViewHolder) {
      Intrinsics.checkNotNullParameter(param1ViewHolder, "holder");
    }
    
    default void onViewDetachedFromWindow(RecyclerView.ViewHolder param1ViewHolder) {
      Intrinsics.checkNotNullParameter(param1ViewHolder, "holder");
    }
    
    default void onViewRecycled(RecyclerView.ViewHolder param1ViewHolder) {
      Intrinsics.checkNotNullParameter(param1ViewHolder, "holder");
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\chad\library\adapter4\BaseMultiItemAdapter.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */