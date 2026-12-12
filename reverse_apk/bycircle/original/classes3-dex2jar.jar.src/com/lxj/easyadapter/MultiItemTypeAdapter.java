package com.lxj.easyadapter;

import android.content.Context;
import android.util.SparseArray;
import android.view.View;
import android.view.ViewGroup;
import androidx.recyclerview.widget.GridLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import java.util.List;
import kotlin.Metadata;
import kotlin.jvm.functions.Function3;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.Lambda;

@Metadata(d1 = {"\000l\n\002\030\002\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020 \n\002\b\005\n\002\020\b\n\002\b\005\n\002\030\002\n\002\030\002\n\002\b\002\n\002\030\002\n\002\b\005\n\002\030\002\n\002\b\007\n\002\020\002\n\002\b\004\n\002\030\002\n\002\b\005\n\002\020\000\n\002\b\005\n\002\020\013\n\002\b\004\n\002\030\002\n\002\b\003\n\002\030\002\n\002\b\f\b\026\030\000 F*\004\b\000\020\0012\b\022\004\022\0020\0030\002:\003FGHB\023\022\f\020\004\032\b\022\004\022\0028\0000\005¢\006\002\020\006J\016\020\"\032\0020#2\006\020$\032\0020\022J\016\020%\032\0020#2\006\020$\032\0020\022J\032\020&\032\b\022\004\022\0028\0000\0002\f\020'\032\b\022\004\022\0028\0000(J\"\020&\032\b\022\004\022\0028\0000\0002\006\020)\032\0020\0132\f\020'\032\b\022\004\022\0028\0000(J-\020*\032\0020#2\006\020+\032\0020\0032\006\020,\032\0028\0002\020\b\002\020-\032\n\022\004\022\0020.\030\0010\005¢\006\002\020/J\b\0200\032\0020\013H\026J\020\0201\032\0020\0132\006\0202\032\0020\013H\026J\020\0203\032\002042\006\020)\032\0020\013H\004J\020\0205\032\002042\006\0202\032\0020\013H\002J\020\0206\032\002042\006\0202\032\0020\013H\002J\020\0207\032\0020#2\006\0208\032\00209H\026J\030\020:\032\0020#2\006\020+\032\0020\0032\006\0202\032\0020\013H\026J&\020:\032\0020#2\006\020+\032\0020\0032\006\0202\032\0020\0132\f\020-\032\b\022\004\022\0020.0\005H\026J\030\020;\032\0020\0032\006\020<\032\0020=2\006\020)\032\0020\013H\026J\020\020>\032\0020#2\006\020+\032\0020\003H\026J\026\020?\032\0020#2\006\020+\032\0020\0032\006\020@\032\0020\022J \020A\032\0020#2\006\020<\032\0020=2\006\020B\032\0020\0032\006\020)\032\0020\013H\004J\016\020C\032\0020#2\006\020D\032\0020\033J\b\020E\032\00204H\004R \020\004\032\b\022\004\022\0028\0000\005X\016¢\006\016\n\000\032\004\b\007\020\b\"\004\b\t\020\006R\021\020\n\032\0020\0138F¢\006\006\032\004\b\f\020\rR\021\020\016\032\0020\0138F¢\006\006\032\004\b\017\020\rR\024\020\020\032\b\022\004\022\0020\0220\021X\004¢\006\002\n\000R\024\020\023\032\b\022\004\022\0020\0220\021X\004¢\006\002\n\000R \020\024\032\b\022\004\022\0028\0000\025X\016¢\006\016\n\000\032\004\b\026\020\027\"\004\b\030\020\031R\034\020\032\032\004\030\0010\033X\016¢\006\016\n\000\032\004\b\034\020\035\"\004\b\036\020\037R\024\020 \032\0020\0138BX\004¢\006\006\032\004\b!\020\r¨\006I"}, d2 = {"Lcom/lxj/easyadapter/MultiItemTypeAdapter;", "T", "Landroidx/recyclerview/widget/RecyclerView$Adapter;", "Lcom/lxj/easyadapter/ViewHolder;", "data", "", "(Ljava/util/List;)V", "getData", "()Ljava/util/List;", "setData", "footersCount", "", "getFootersCount", "()I", "headersCount", "getHeadersCount", "mFootViews", "Landroid/util/SparseArray;", "Landroid/view/View;", "mHeaderViews", "mItemDelegateManager", "Lcom/lxj/easyadapter/ItemDelegateManager;", "getMItemDelegateManager", "()Lcom/lxj/easyadapter/ItemDelegateManager;", "setMItemDelegateManager", "(Lcom/lxj/easyadapter/ItemDelegateManager;)V", "mOnItemClickListener", "Lcom/lxj/easyadapter/MultiItemTypeAdapter$OnItemClickListener;", "getMOnItemClickListener", "()Lcom/lxj/easyadapter/MultiItemTypeAdapter$OnItemClickListener;", "setMOnItemClickListener", "(Lcom/lxj/easyadapter/MultiItemTypeAdapter$OnItemClickListener;)V", "realItemCount", "getRealItemCount", "addFootView", "", "view", "addHeaderView", "addItemDelegate", "itemViewDelegate", "Lcom/lxj/easyadapter/ItemDelegate;", "viewType", "convert", "holder", "t", "payloads", "", "(Lcom/lxj/easyadapter/ViewHolder;Ljava/lang/Object;Ljava/util/List;)V", "getItemCount", "getItemViewType", "position", "isEnabled", "", "isFooterViewPos", "isHeaderViewPos", "onAttachedToRecyclerView", "recyclerView", "Landroidx/recyclerview/widget/RecyclerView;", "onBindViewHolder", "onCreateViewHolder", "parent", "Landroid/view/ViewGroup;", "onViewAttachedToWindow", "onViewHolderCreated", "itemView", "setListener", "viewHolder", "setOnItemClickListener", "onItemClickListener", "useItemDelegateManager", "Companion", "OnItemClickListener", "SimpleOnItemClickListener", "easy-adapter_release"}, k = 1, mv = {1, 6, 0}, xi = 48)
public class MultiItemTypeAdapter<T> extends RecyclerView.Adapter<ViewHolder> {
  private static final int BASE_ITEM_TYPE_FOOTER = 200000;
  
  private static final int BASE_ITEM_TYPE_HEADER = 100000;
  
  public static final Companion Companion = new Companion(null);
  
  private List<? extends T> data;
  
  private final SparseArray<View> mFootViews;
  
  private final SparseArray<View> mHeaderViews;
  
  private ItemDelegateManager<T> mItemDelegateManager;
  
  private OnItemClickListener mOnItemClickListener;
  
  public MultiItemTypeAdapter(List<? extends T> paramList) {
    this.data = paramList;
    this.mHeaderViews = new SparseArray();
    this.mFootViews = new SparseArray();
    this.mItemDelegateManager = new ItemDelegateManager<>();
  }
  
  private final int getRealItemCount() {
    return getItemCount() - getHeadersCount() - getFootersCount();
  }
  
  private final boolean isFooterViewPos(int paramInt) {
    boolean bool;
    if (paramInt >= getHeadersCount() + getRealItemCount()) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  private final boolean isHeaderViewPos(int paramInt) {
    boolean bool;
    if (paramInt < getHeadersCount()) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  private static final void setListener$lambda-0(MultiItemTypeAdapter paramMultiItemTypeAdapter, ViewHolder paramViewHolder, View paramView) {
    Intrinsics.checkNotNullParameter(paramMultiItemTypeAdapter, "this$0");
    Intrinsics.checkNotNullParameter(paramViewHolder, "$viewHolder");
    if (paramMultiItemTypeAdapter.mOnItemClickListener != null) {
      int i = paramViewHolder.getAdapterPosition();
      int j = paramMultiItemTypeAdapter.getHeadersCount();
      OnItemClickListener onItemClickListener = paramMultiItemTypeAdapter.mOnItemClickListener;
      Intrinsics.checkNotNull(onItemClickListener);
      Intrinsics.checkNotNullExpressionValue(paramView, "v");
      onItemClickListener.onItemClick(paramView, paramViewHolder, i - j);
    } 
  }
  
  private static final boolean setListener$lambda-1(MultiItemTypeAdapter paramMultiItemTypeAdapter, ViewHolder paramViewHolder, View paramView) {
    Intrinsics.checkNotNullParameter(paramMultiItemTypeAdapter, "this$0");
    Intrinsics.checkNotNullParameter(paramViewHolder, "$viewHolder");
    if (paramMultiItemTypeAdapter.mOnItemClickListener != null) {
      int j = paramViewHolder.getAdapterPosition();
      int i = paramMultiItemTypeAdapter.getHeadersCount();
      OnItemClickListener onItemClickListener = paramMultiItemTypeAdapter.mOnItemClickListener;
      Intrinsics.checkNotNull(onItemClickListener);
      Intrinsics.checkNotNullExpressionValue(paramView, "v");
      return onItemClickListener.onItemLongClick(paramView, paramViewHolder, j - i);
    } 
    return false;
  }
  
  public final void addFootView(View paramView) {
    Intrinsics.checkNotNullParameter(paramView, "view");
    SparseArray<View> sparseArray = this.mFootViews;
    sparseArray.put(sparseArray.size() + 200000, paramView);
  }
  
  public final void addHeaderView(View paramView) {
    Intrinsics.checkNotNullParameter(paramView, "view");
    SparseArray<View> sparseArray = this.mHeaderViews;
    sparseArray.put(sparseArray.size() + 100000, paramView);
  }
  
  public final MultiItemTypeAdapter<T> addItemDelegate(int paramInt, ItemDelegate<T> paramItemDelegate) {
    Intrinsics.checkNotNullParameter(paramItemDelegate, "itemViewDelegate");
    this.mItemDelegateManager.addDelegate(paramInt, paramItemDelegate);
    return this;
  }
  
  public final MultiItemTypeAdapter<T> addItemDelegate(ItemDelegate<T> paramItemDelegate) {
    Intrinsics.checkNotNullParameter(paramItemDelegate, "itemViewDelegate");
    this.mItemDelegateManager.addDelegate(paramItemDelegate);
    return this;
  }
  
  public final void convert(ViewHolder paramViewHolder, T paramT, List<? extends Object> paramList) {
    Intrinsics.checkNotNullParameter(paramViewHolder, "holder");
    this.mItemDelegateManager.convert(paramViewHolder, paramT, paramViewHolder.getAdapterPosition() - getHeadersCount(), paramList);
  }
  
  public final List<T> getData() {
    return (List)this.data;
  }
  
  public final int getFootersCount() {
    return this.mFootViews.size();
  }
  
  public final int getHeadersCount() {
    return this.mHeaderViews.size();
  }
  
  public int getItemCount() {
    int i = this.data.size();
    return getHeadersCount() + getFootersCount() + i;
  }
  
  public int getItemViewType(int paramInt) {
    if (isHeaderViewPos(paramInt))
      return this.mHeaderViews.keyAt(paramInt); 
    if (isFooterViewPos(paramInt))
      return this.mFootViews.keyAt(paramInt - getHeadersCount() - getRealItemCount()); 
    if (!useItemDelegateManager()) {
      paramInt = super.getItemViewType(paramInt);
    } else {
      paramInt = this.mItemDelegateManager.getItemViewType(this.data.get(paramInt - getHeadersCount()), paramInt - getHeadersCount());
    } 
    return paramInt;
  }
  
  protected final ItemDelegateManager<T> getMItemDelegateManager() {
    return this.mItemDelegateManager;
  }
  
  protected final OnItemClickListener getMOnItemClickListener() {
    return this.mOnItemClickListener;
  }
  
  protected final boolean isEnabled(int paramInt) {
    return true;
  }
  
  public void onAttachedToRecyclerView(RecyclerView paramRecyclerView) {
    Intrinsics.checkNotNullParameter(paramRecyclerView, "recyclerView");
    super.onAttachedToRecyclerView(paramRecyclerView);
    WrapperUtils.INSTANCE.onAttachedToRecyclerView(paramRecyclerView, new MultiItemTypeAdapter$onAttachedToRecyclerView$1());
  }
  
  public void onBindViewHolder(ViewHolder paramViewHolder, int paramInt) {
    Intrinsics.checkNotNullParameter(paramViewHolder, "holder");
    if (isHeaderViewPos(paramInt))
      return; 
    if (isFooterViewPos(paramInt))
      return; 
    convert$default(this, paramViewHolder, this.data.get(paramInt - getHeadersCount()), null, 4, null);
  }
  
  public void onBindViewHolder(ViewHolder paramViewHolder, int paramInt, List<? extends Object> paramList) {
    Intrinsics.checkNotNullParameter(paramViewHolder, "holder");
    Intrinsics.checkNotNullParameter(paramList, "payloads");
    if (isHeaderViewPos(paramInt))
      return; 
    if (isFooterViewPos(paramInt))
      return; 
    convert(paramViewHolder, this.data.get(paramInt - getHeadersCount()), paramList);
  }
  
  public ViewHolder onCreateViewHolder(ViewGroup paramViewGroup, int paramInt) {
    Object object;
    Intrinsics.checkNotNullParameter(paramViewGroup, "parent");
    if (this.mHeaderViews.get(paramInt) != null) {
      ViewHolder.Companion companion1 = ViewHolder.Companion;
      object = this.mHeaderViews.get(paramInt);
      Intrinsics.checkNotNull(object);
      return companion1.createViewHolder((View)object);
    } 
    if (this.mFootViews.get(paramInt) != null) {
      ViewHolder.Companion companion1 = ViewHolder.Companion;
      object = this.mFootViews.get(paramInt);
      Intrinsics.checkNotNull(object);
      return companion1.createViewHolder((View)object);
    } 
    int i = this.mItemDelegateManager.getItemViewDelegate(paramInt).getLayoutId();
    ViewHolder.Companion companion = ViewHolder.Companion;
    Context context = object.getContext();
    Intrinsics.checkNotNullExpressionValue(context, "parent.context");
    ViewHolder viewHolder = companion.createViewHolder(context, (ViewGroup)object, i);
    onViewHolderCreated(viewHolder, viewHolder.getConvertView());
    setListener((ViewGroup)object, viewHolder, paramInt);
    return viewHolder;
  }
  
  public void onViewAttachedToWindow(ViewHolder paramViewHolder) {
    Intrinsics.checkNotNullParameter(paramViewHolder, "holder");
    ViewHolder viewHolder = paramViewHolder;
    super.onViewAttachedToWindow(viewHolder);
    int i = paramViewHolder.getLayoutPosition();
    if (isHeaderViewPos(i) || isFooterViewPos(i))
      WrapperUtils.INSTANCE.setFullSpan(viewHolder); 
  }
  
  public final void onViewHolderCreated(ViewHolder paramViewHolder, View paramView) {
    Intrinsics.checkNotNullParameter(paramViewHolder, "holder");
    Intrinsics.checkNotNullParameter(paramView, "itemView");
  }
  
  public final void setData(List<? extends T> paramList) {
    Intrinsics.checkNotNullParameter(paramList, "<set-?>");
    this.data = paramList;
  }
  
  protected final void setListener(ViewGroup paramViewGroup, ViewHolder paramViewHolder, int paramInt) {
    Intrinsics.checkNotNullParameter(paramViewGroup, "parent");
    Intrinsics.checkNotNullParameter(paramViewHolder, "viewHolder");
    if (!isEnabled(paramInt))
      return; 
    paramViewHolder.getConvertView().setOnClickListener(new MultiItemTypeAdapter$$ExternalSyntheticLambda0(this, paramViewHolder));
    paramViewHolder.getConvertView().setOnLongClickListener(new MultiItemTypeAdapter$$ExternalSyntheticLambda1(this, paramViewHolder));
  }
  
  protected final void setMItemDelegateManager(ItemDelegateManager<T> paramItemDelegateManager) {
    Intrinsics.checkNotNullParameter(paramItemDelegateManager, "<set-?>");
    this.mItemDelegateManager = paramItemDelegateManager;
  }
  
  protected final void setMOnItemClickListener(OnItemClickListener paramOnItemClickListener) {
    this.mOnItemClickListener = paramOnItemClickListener;
  }
  
  public final void setOnItemClickListener(OnItemClickListener paramOnItemClickListener) {
    Intrinsics.checkNotNullParameter(paramOnItemClickListener, "onItemClickListener");
    this.mOnItemClickListener = paramOnItemClickListener;
  }
  
  protected final boolean useItemDelegateManager() {
    boolean bool;
    if (this.mItemDelegateManager.getItemViewDelegateCount() > 0) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  @Metadata(d1 = {"\000\024\n\002\030\002\n\002\020\000\n\002\b\002\n\002\020\b\n\002\b\002\b\003\030\0002\0020\001B\007\b\002¢\006\002\020\002R\016\020\003\032\0020\004XT¢\006\002\n\000R\016\020\005\032\0020\004XT¢\006\002\n\000¨\006\006"}, d2 = {"Lcom/lxj/easyadapter/MultiItemTypeAdapter$Companion;", "", "()V", "BASE_ITEM_TYPE_FOOTER", "", "BASE_ITEM_TYPE_HEADER", "easy-adapter_release"}, k = 1, mv = {1, 6, 0}, xi = 48)
  public static final class Companion {
    private Companion() {}
  }
  
  @Metadata(d1 = {"\000(\n\002\030\002\n\002\020\000\n\000\n\002\020\002\n\000\n\002\030\002\n\000\n\002\030\002\n\000\n\002\020\b\n\000\n\002\020\013\n\000\bf\030\0002\0020\001J \020\002\032\0020\0032\006\020\004\032\0020\0052\006\020\006\032\0020\0072\006\020\b\032\0020\tH&J \020\n\032\0020\0132\006\020\004\032\0020\0052\006\020\006\032\0020\0072\006\020\b\032\0020\tH&¨\006\f"}, d2 = {"Lcom/lxj/easyadapter/MultiItemTypeAdapter$OnItemClickListener;", "", "onItemClick", "", "view", "Landroid/view/View;", "holder", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "position", "", "onItemLongClick", "", "easy-adapter_release"}, k = 1, mv = {1, 6, 0}, xi = 48)
  public static interface OnItemClickListener {
    void onItemClick(View param1View, RecyclerView.ViewHolder param1ViewHolder, int param1Int);
    
    boolean onItemLongClick(View param1View, RecyclerView.ViewHolder param1ViewHolder, int param1Int);
  }
  
  @Metadata(d1 = {"\000*\n\002\030\002\n\002\030\002\n\002\b\002\n\002\020\002\n\000\n\002\030\002\n\000\n\002\030\002\n\000\n\002\020\b\n\000\n\002\020\013\n\000\b\026\030\0002\0020\001B\005¢\006\002\020\002J \020\003\032\0020\0042\006\020\005\032\0020\0062\006\020\007\032\0020\b2\006\020\t\032\0020\nH\026J \020\013\032\0020\f2\006\020\005\032\0020\0062\006\020\007\032\0020\b2\006\020\t\032\0020\nH\026¨\006\r"}, d2 = {"Lcom/lxj/easyadapter/MultiItemTypeAdapter$SimpleOnItemClickListener;", "Lcom/lxj/easyadapter/MultiItemTypeAdapter$OnItemClickListener;", "()V", "onItemClick", "", "view", "Landroid/view/View;", "holder", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "position", "", "onItemLongClick", "", "easy-adapter_release"}, k = 1, mv = {1, 6, 0}, xi = 48)
  public static class SimpleOnItemClickListener implements OnItemClickListener {
    public void onItemClick(View param1View, RecyclerView.ViewHolder param1ViewHolder, int param1Int) {
      Intrinsics.checkNotNullParameter(param1View, "view");
      Intrinsics.checkNotNullParameter(param1ViewHolder, "holder");
    }
    
    public boolean onItemLongClick(View param1View, RecyclerView.ViewHolder param1ViewHolder, int param1Int) {
      Intrinsics.checkNotNullParameter(param1View, "view");
      Intrinsics.checkNotNullParameter(param1ViewHolder, "holder");
      return false;
    }
  }
  
  @Metadata(d1 = {"\000\030\n\000\n\002\020\b\n\002\b\002\n\002\030\002\n\000\n\002\030\002\n\002\b\003\020\000\032\0020\001\"\004\b\000\020\0022\006\020\003\032\0020\0042\006\020\005\032\0020\0062\006\020\007\032\0020\001H\n¢\006\004\b\b\020\t"}, d2 = {"<anonymous>", "", "T", "layoutManager", "Landroidx/recyclerview/widget/GridLayoutManager;", "oldLookup", "Landroidx/recyclerview/widget/GridLayoutManager$SpanSizeLookup;", "position", "invoke", "(Landroidx/recyclerview/widget/GridLayoutManager;Landroidx/recyclerview/widget/GridLayoutManager$SpanSizeLookup;I)Ljava/lang/Integer;"}, k = 3, mv = {1, 6, 0}, xi = 48)
  static final class MultiItemTypeAdapter$onAttachedToRecyclerView$1 extends Lambda implements Function3<GridLayoutManager, GridLayoutManager.SpanSizeLookup, Integer, Integer> {
    final MultiItemTypeAdapter<T> this$0;
    
    MultiItemTypeAdapter$onAttachedToRecyclerView$1() {
      super(3);
    }
    
    public final Integer invoke(GridLayoutManager param1GridLayoutManager, GridLayoutManager.SpanSizeLookup param1SpanSizeLookup, int param1Int) {
      Intrinsics.checkNotNullParameter(param1GridLayoutManager, "layoutManager");
      Intrinsics.checkNotNullParameter(param1SpanSizeLookup, "oldLookup");
      int i = MultiItemTypeAdapter.this.getItemViewType(param1Int);
      if (MultiItemTypeAdapter.this.mHeaderViews.get(i) != null) {
        param1Int = param1GridLayoutManager.getSpanCount();
      } else if (MultiItemTypeAdapter.this.mFootViews.get(i) != null) {
        param1Int = param1GridLayoutManager.getSpanCount();
      } else {
        param1Int = param1SpanSizeLookup.getSpanSize(param1Int);
      } 
      return Integer.valueOf(param1Int);
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\lxj\easyadapter\MultiItemTypeAdapter.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */