package com.chad.library.adapter4;

import android.animation.Animator;
import android.content.Context;
import android.util.SparseArray;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import androidx.recyclerview.widget.RecyclerView;
import com.chad.library.adapter4.animation.AlphaInAnimation;
import com.chad.library.adapter4.animation.ItemAnimator;
import com.chad.library.adapter4.animation.ScaleInAnimation;
import com.chad.library.adapter4.animation.SlideInBottomAnimation;
import com.chad.library.adapter4.animation.SlideInLeftAnimation;
import com.chad.library.adapter4.animation.SlideInRightAnimation;
import com.chad.library.adapter4.util.AdapterUtilsKt;
import com.chad.library.adapter4.viewholder.StateLayoutVH;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;
import kotlin.Deprecated;
import kotlin.Metadata;
import kotlin.NoWhenBranchMatchedException;
import kotlin.ReplaceWith;
import kotlin.collections.CollectionsKt;
import kotlin.enums.EnumEntries;
import kotlin.enums.EnumEntriesKt;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.TypeIntrinsics;
import kotlin.ranges.IntRange;

@Metadata(d1 = {"\000ª\001\n\002\030\002\n\000\n\002\020\000\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020 \n\002\b\002\n\002\030\002\n\000\n\002\020\013\n\002\b\005\n\002\030\002\n\002\b\003\n\002\030\002\n\002\b\016\n\002\030\002\n\002\b\t\n\002\020\b\n\000\n\002\030\002\n\002\030\002\n\000\n\002\030\002\n\000\n\002\030\002\n\000\n\002\030\002\n\000\n\002\020!\n\002\030\002\n\002\b\013\n\002\020\002\n\002\b\006\n\002\020\036\n\002\b\020\n\002\020\t\n\002\b\023\n\002\030\002\n\002\b\r\n\002\030\002\n\002\b\b\n\002\030\002\n\002\b\005\n\002\030\002\n\002\b\n\b&\030\000 \001*\b\b\000\020\001*\0020\002*\b\b\001\020\003*\0020\0042\b\022\004\022\0020\0040\005:\016\001\001\001\001\001\001\001B\025\022\016\b\002\020\006\032\b\022\004\022\0028\0000\007¢\006\002\020\bJ\025\020F\032\0020G2\006\020H\032\0028\000H\026¢\006\002\020IJ\037\020F\032\0020G2\b\b\001\020J\032\0020/2\006\020H\032\0028\000H\026¢\006\002\020KJ \020L\032\0020G2\b\b\001\020J\032\0020/2\f\020M\032\b\022\004\022\0028\0000NH\026J\026\020L\032\0020G2\f\020M\032\b\022\004\022\0028\0000NH\026J*\020O\032\016\022\004\022\0028\000\022\004\022\0028\0010\0002\b\b\001\020P\032\0020/2\f\020Q\032\b\022\004\022\0028\00002J*\020R\032\016\022\004\022\0028\000\022\004\022\0028\0010\0002\b\b\001\020P\032\0020/2\f\020Q\032\b\022\004\022\0028\00004J\032\020S\032\016\022\004\022\0028\000\022\004\022\0028\0010\0002\006\020Q\032\0020;J\035\020T\032\0020G2\006\020U\032\0028\0012\006\020V\032\0020/H\024¢\006\002\020WJ\006\020X\032\0020GJ\026\020Y\032\0020\f2\016\b\002\020Z\032\b\022\004\022\0028\0000\007J\027\020[\032\004\030\0018\0002\b\b\001\020J\032\0020/¢\006\002\020\\J\006\020]\032\0020/J\026\020]\032\0020/2\f\020\006\032\b\022\004\022\0028\0000\007H\024J\020\020^\032\0020_2\006\020J\032\0020/H\026J\016\020`\032\0020/2\006\020J\032\0020/J\036\020`\032\0020/2\006\020J\032\0020/2\f\020Z\032\b\022\004\022\0028\0000\007H\024J\016\020a\032\n\022\004\022\0028\000\030\00106J\016\020b\032\n\022\004\022\0028\000\030\00108J\020\020c\032\0020\f2\006\020d\032\0020/H\026J\023\020e\032\0020/2\006\020f\032\0028\000¢\006\002\020gJ\030\020h\032\0020G2\006\020i\032\0020/2\006\020j\032\0020/H\026J\020\020k\032\0020G2\006\020>\032\0020\nH\027J'\020l\032\0020G2\006\020m\032\0028\0012\006\020J\032\0020/2\b\020f\032\004\030\0018\000H$¢\006\002\020nJ5\020l\032\0020G2\006\020m\032\0028\0012\006\020J\032\0020/2\b\020f\032\004\030\0018\0002\f\020o\032\b\022\004\022\0020\0020\007H\024¢\006\002\020pJ\026\020l\032\0020G2\006\020m\032\0020\0042\006\020J\032\0020/J$\020l\032\0020G2\006\020m\032\0020\0042\006\020J\032\0020/2\f\020o\032\b\022\004\022\0020\0020:J%\020q\032\0028\0012\006\020\021\032\0020\0222\006\020r\032\0020s2\006\020V\032\0020/H$¢\006\002\020tJ\026\020q\032\0020\0042\006\020r\032\0020s2\006\020V\032\0020/J\020\020u\032\0020G2\006\020>\032\0020\nH\027J\030\020v\032\0020G2\006\020w\032\0020\0262\006\020J\032\0020/H\024J\030\020x\032\0020\f2\006\020w\032\0020\0262\006\020J\032\0020/H\024J\030\020y\032\0020G2\006\020w\032\0020\0262\006\020J\032\0020/H\024J\030\020z\032\0020\f2\006\020w\032\0020\0262\006\020J\032\0020/H\024J\020\020{\032\0020G2\006\020m\032\0020\004H\027J\020\020|\032\0020G2\006\020m\032\0020\004H\027J\025\020}\032\0020G2\006\020H\032\0028\000H\026¢\006\002\020IJ\022\020~\032\0020G2\b\b\001\020J\032\0020/H\026J\022\020\032\0020G2\b\020\001\032\0030\001H\026J\035\020\001\032\016\022\004\022\0028\000\022\004\022\0028\0010\0002\b\b\001\020P\032\0020/J\035\020\001\032\016\022\004\022\0028\000\022\004\022\0028\0010\0002\b\b\001\020P\032\0020/J\017\020\001\032\0020G2\006\020Q\032\0020;J\021\020\001\032\0020G2\006\020m\032\0020\004H\002J!\020\001\032\0020G2\b\b\001\020J\032\0020/2\006\020H\032\0028\000H\002¢\006\002\020KJ\034\020\001\032\0020G2\006\020\021\032\0020\0222\t\b\001\020\001\032\0020/H\007J\020\020)\032\0020G2\b\020\001\032\0030\001J#\020\001\032\016\022\004\022\0028\000\022\004\022\0028\0010\0002\016\020Q\032\n\022\004\022\0028\000\030\00106J#\020\001\032\016\022\004\022\0028\000\022\004\022\0028\0010\0002\016\020Q\032\n\022\004\022\0028\000\030\00108J\032\020\001\032\0020G2\006\020\021\032\0020\0222\t\b\001\020\001\032\0020/J\033\020\001\032\0020G2\b\020\001\032\0030\0012\006\020m\032\0020\004H\024J\031\020\001\032\0020G2\016\020Z\032\n\022\004\022\0028\000\030\0010\007H\026J\031\020\001\032\0020G2\006\020i\032\0020/2\006\020j\032\0020/H\026R\020\020\t\032\004\030\0010\nX\016¢\006\002\n\000R\032\020\013\032\0020\fX\016¢\006\016\n\000\032\004\b\r\020\016\"\004\b\017\020\020R\021\020\021\032\0020\0228F¢\006\006\032\004\b\023\020\024R.\020\027\032\004\030\0010\0262\b\020\025\032\004\030\0010\0268F@FX\016¢\006\022\022\004\b\030\020\031\032\004\b\032\020\033\"\004\b\034\020\035R\032\020\036\032\0020\fX\016¢\006\016\n\000\032\004\b\036\020\016\"\004\b\037\020\020R*\020 \032\0020\f2\006\020\025\032\0020\f8F@FX\016¢\006\022\022\004\b!\020\031\032\004\b \020\016\"\004\b\"\020\020R$\020#\032\0020\f2\006\020\025\032\0020\f@FX\016¢\006\016\n\000\032\004\b#\020\016\"\004\b$\020\020R(\020&\032\004\030\0010%2\b\020\025\032\004\030\0010%@FX\016¢\006\016\n\000\032\004\b'\020(\"\004\b)\020*R \020\006\032\b\022\004\022\0028\0000\007X\016¢\006\016\n\000\032\004\b+\020,\"\004\b-\020\bR\016\020.\032\0020/X\016¢\006\002\n\000R\034\0200\032\020\022\n\022\b\022\004\022\0028\00002\030\00101X\016¢\006\002\n\000R\034\0203\032\020\022\n\022\b\022\004\022\0028\00004\030\00101X\016¢\006\002\n\000R\026\0205\032\n\022\004\022\0028\000\030\00106X\016¢\006\002\n\000R\026\0207\032\n\022\004\022\0028\000\030\00108X\016¢\006\002\n\000R\026\0209\032\n\022\004\022\0020;\030\0010:X\016¢\006\002\n\000R\032\020<\032\b\022\004\022\0028\0000:8BX\004¢\006\006\032\004\b=\020,R\021\020>\032\0020\n8F¢\006\006\032\004\b?\020@R(\020A\032\004\030\0010\0262\b\020\025\032\004\030\0010\026@FX\016¢\006\016\n\000\032\004\bB\020\033\"\004\bC\020\035R\026\020D\032\0020\f*\0020\0048Æ\002¢\006\006\032\004\bD\020E¨\006\001"}, d2 = {"Lcom/chad/library/adapter4/BaseQuickAdapter;", "T", "", "VH", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "Landroidx/recyclerview/widget/RecyclerView$Adapter;", "items", "", "(Ljava/util/List;)V", "_recyclerView", "Landroidx/recyclerview/widget/RecyclerView;", "animationEnable", "", "getAnimationEnable", "()Z", "setAnimationEnable", "(Z)V", "context", "Landroid/content/Context;", "getContext", "()Landroid/content/Context;", "value", "Landroid/view/View;", "emptyView", "getEmptyView$annotations", "()V", "getEmptyView", "()Landroid/view/View;", "setEmptyView", "(Landroid/view/View;)V", "isAnimationFirstOnly", "setAnimationFirstOnly", "isEmptyViewEnable", "isEmptyViewEnable$annotations", "setEmptyViewEnable", "isStateViewEnable", "setStateViewEnable", "Lcom/chad/library/adapter4/animation/ItemAnimator;", "itemAnimation", "getItemAnimation", "()Lcom/chad/library/adapter4/animation/ItemAnimator;", "setItemAnimation", "(Lcom/chad/library/adapter4/animation/ItemAnimator;)V", "getItems", "()Ljava/util/List;", "setItems", "mLastPosition", "", "mOnItemChildClickArray", "Landroid/util/SparseArray;", "Lcom/chad/library/adapter4/BaseQuickAdapter$OnItemChildClickListener;", "mOnItemChildLongClickArray", "Lcom/chad/library/adapter4/BaseQuickAdapter$OnItemChildLongClickListener;", "mOnItemClickListener", "Lcom/chad/library/adapter4/BaseQuickAdapter$OnItemClickListener;", "mOnItemLongClickListener", "Lcom/chad/library/adapter4/BaseQuickAdapter$OnItemLongClickListener;", "mOnViewAttachStateChangeListeners", "", "Lcom/chad/library/adapter4/BaseQuickAdapter$OnViewAttachStateChangeListener;", "mutableItems", "getMutableItems", "recyclerView", "getRecyclerView", "()Landroidx/recyclerview/widget/RecyclerView;", "stateView", "getStateView", "setStateView", "isEmptyViewHolder", "(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)Z", "add", "", "data", "(Ljava/lang/Object;)V", "position", "(ILjava/lang/Object;)V", "addAll", "collection", "", "addOnItemChildClickListener", "id", "listener", "addOnItemChildLongClickListener", "addOnViewAttachStateChangeListener", "bindViewClickListener", "viewHolder", "viewType", "(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V", "clearOnViewAttachStateChangeListener", "displayEmptyView", "list", "getItem", "(I)Ljava/lang/Object;", "getItemCount", "getItemId", "", "getItemViewType", "getOnItemClickListener", "getOnItemLongClickListener", "isFullSpanItem", "itemType", "itemIndexOfFirst", "item", "(Ljava/lang/Object;)I", "move", "fromPosition", "toPosition", "onAttachedToRecyclerView", "onBindViewHolder", "holder", "(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;ILjava/lang/Object;)V", "payloads", "(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;ILjava/lang/Object;Ljava/util/List;)V", "onCreateViewHolder", "parent", "Landroid/view/ViewGroup;", "(Landroid/content/Context;Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "onDetachedFromRecyclerView", "onItemChildClick", "v", "onItemChildLongClick", "onItemClick", "onItemLongClick", "onViewAttachedToWindow", "onViewDetachedFromWindow", "remove", "removeAt", "removeAtRange", "range", "Lkotlin/ranges/IntRange;", "removeOnItemChildClickListener", "removeOnItemChildLongClickListener", "removeOnViewAttachStateChangeListener", "runAnimator", "set", "setEmptyViewLayout", "layoutResId", "animationType", "Lcom/chad/library/adapter4/BaseQuickAdapter$AnimationType;", "setOnItemClickListener", "setOnItemLongClickListener", "setStateViewLayout", "startItemAnimator", "anim", "Landroid/animation/Animator;", "submitList", "swap", "AnimationType", "Companion", "OnItemChildClickListener", "OnItemChildLongClickListener", "OnItemClickListener", "OnItemLongClickListener", "OnViewAttachStateChangeListener", "com.github.CymChad.brvah"}, k = 1, mv = {1, 9, 0}, xi = 48)
public abstract class BaseQuickAdapter<T, VH extends RecyclerView.ViewHolder> extends RecyclerView.Adapter<RecyclerView.ViewHolder> {
  public static final Companion Companion = new Companion(null);
  
  public static final int EMPTY_PAYLOAD = 0;
  
  private static final int EMPTY_VIEW = R.id.BaseQuickAdapter_empty_view;
  
  private RecyclerView _recyclerView;
  
  private boolean animationEnable;
  
  private boolean isAnimationFirstOnly;
  
  private boolean isStateViewEnable;
  
  private ItemAnimator itemAnimation;
  
  private List<? extends T> items;
  
  private int mLastPosition;
  
  private SparseArray<OnItemChildClickListener<T>> mOnItemChildClickArray;
  
  private SparseArray<OnItemChildLongClickListener<T>> mOnItemChildLongClickArray;
  
  private OnItemClickListener<T> mOnItemClickListener;
  
  private OnItemLongClickListener<T> mOnItemLongClickListener;
  
  private List<OnViewAttachStateChangeListener> mOnViewAttachStateChangeListeners;
  
  private View stateView;
  
  public BaseQuickAdapter() {
    this((List)null, 1, (DefaultConstructorMarker)null);
  }
  
  public BaseQuickAdapter(List<? extends T> paramList) {
    this.items = paramList;
    this.mLastPosition = -1;
    this.isAnimationFirstOnly = true;
  }
  
  private static final void bindViewClickListener$lambda$10$lambda$9$lambda$8(RecyclerView.ViewHolder paramViewHolder, BaseQuickAdapter paramBaseQuickAdapter, View paramView) {
    Intrinsics.checkNotNullParameter(paramViewHolder, "$viewHolder");
    Intrinsics.checkNotNullParameter(paramBaseQuickAdapter, "this$0");
    int i = paramViewHolder.getBindingAdapterPosition();
    if (i == -1)
      return; 
    Intrinsics.checkNotNull(paramView);
    paramBaseQuickAdapter.onItemChildClick(paramView, i);
  }
  
  private static final boolean bindViewClickListener$lambda$13$lambda$12$lambda$11(RecyclerView.ViewHolder paramViewHolder, BaseQuickAdapter paramBaseQuickAdapter, View paramView) {
    Intrinsics.checkNotNullParameter(paramViewHolder, "$viewHolder");
    Intrinsics.checkNotNullParameter(paramBaseQuickAdapter, "this$0");
    int i = paramViewHolder.getBindingAdapterPosition();
    if (i == -1)
      return false; 
    Intrinsics.checkNotNull(paramView);
    return paramBaseQuickAdapter.onItemChildLongClick(paramView, i);
  }
  
  private static final void bindViewClickListener$lambda$5$lambda$4(RecyclerView.ViewHolder paramViewHolder, BaseQuickAdapter paramBaseQuickAdapter, View paramView) {
    Intrinsics.checkNotNullParameter(paramViewHolder, "$viewHolder");
    Intrinsics.checkNotNullParameter(paramBaseQuickAdapter, "this$0");
    int i = paramViewHolder.getBindingAdapterPosition();
    if (i == -1)
      return; 
    Intrinsics.checkNotNull(paramView);
    paramBaseQuickAdapter.onItemClick(paramView, i);
  }
  
  private static final boolean bindViewClickListener$lambda$7$lambda$6(RecyclerView.ViewHolder paramViewHolder, BaseQuickAdapter paramBaseQuickAdapter, View paramView) {
    Intrinsics.checkNotNullParameter(paramViewHolder, "$viewHolder");
    Intrinsics.checkNotNullParameter(paramBaseQuickAdapter, "this$0");
    int i = paramViewHolder.getBindingAdapterPosition();
    if (i == -1)
      return false; 
    Intrinsics.checkNotNull(paramView);
    return paramBaseQuickAdapter.onItemLongClick(paramView, i);
  }
  
  private final List<T> getMutableItems() {
    List<T> list = getItems();
    if (list instanceof ArrayList) {
      list = getItems();
      Intrinsics.checkNotNull(list, "null cannot be cast to non-null type java.util.ArrayList<T of com.chad.library.adapter4.BaseQuickAdapter>");
      list = list;
    } else if (TypeIntrinsics.isMutableList(list)) {
      list = getItems();
      Intrinsics.checkNotNull(list, "null cannot be cast to non-null type kotlin.collections.MutableList<T of com.chad.library.adapter4.BaseQuickAdapter>");
      list = TypeIntrinsics.asMutableList(list);
    } else {
      list = CollectionsKt.toMutableList(getItems());
      setItems(list);
    } 
    return list;
  }
  
  private final void runAnimator(RecyclerView.ViewHolder paramViewHolder) {
    if (this.animationEnable && (!this.isAnimationFirstOnly || paramViewHolder.getLayoutPosition() > this.mLastPosition)) {
      ItemAnimator itemAnimator2 = this.itemAnimation;
      ItemAnimator itemAnimator1 = itemAnimator2;
      if (itemAnimator2 == null)
        itemAnimator1 = (ItemAnimator)new AlphaInAnimation(0L, 0.0F, 3, null); 
      View view = paramViewHolder.itemView;
      Intrinsics.checkNotNullExpressionValue(view, "itemView");
      startItemAnimator(itemAnimator1.animator(view), paramViewHolder);
      this.mLastPosition = paramViewHolder.getLayoutPosition();
    } 
  }
  
  public void add(int paramInt, T paramT) {
    Intrinsics.checkNotNullParameter(paramT, "data");
    if (paramInt <= getItems().size() && paramInt >= 0) {
      if (displayEmptyView$default(this, (List)null, 1, (Object)null))
        notifyItemRemoved(0); 
      getMutableItems().add(paramInt, paramT);
      notifyItemInserted(paramInt);
      return;
    } 
    throw new IndexOutOfBoundsException("position: " + paramInt + ". size:" + getItems().size());
  }
  
  public void add(T paramT) {
    Intrinsics.checkNotNullParameter(paramT, "data");
    if (displayEmptyView$default(this, (List)null, 1, (Object)null))
      notifyItemRemoved(0); 
    if (getMutableItems().add(paramT))
      notifyItemInserted(getItems().size() - 1); 
  }
  
  public void addAll(int paramInt, Collection<? extends T> paramCollection) {
    Intrinsics.checkNotNullParameter(paramCollection, "collection");
    if (paramCollection.isEmpty())
      return; 
    if (paramInt <= getItems().size() && paramInt >= 0) {
      if (displayEmptyView$default(this, (List)null, 1, (Object)null))
        notifyItemRemoved(0); 
      if (getMutableItems().addAll(paramInt, paramCollection))
        notifyItemRangeInserted(paramInt, paramCollection.size()); 
      return;
    } 
    throw new IndexOutOfBoundsException("position: " + paramInt + ". size:" + getItems().size());
  }
  
  public void addAll(Collection<? extends T> paramCollection) {
    Intrinsics.checkNotNullParameter(paramCollection, "collection");
    if (paramCollection.isEmpty())
      return; 
    if (displayEmptyView$default(this, (List)null, 1, (Object)null))
      notifyItemRemoved(0); 
    int i = getItems().size();
    if (getMutableItems().addAll(paramCollection))
      notifyItemRangeInserted(i, paramCollection.size()); 
  }
  
  public final BaseQuickAdapter<T, VH> addOnItemChildClickListener(int paramInt, OnItemChildClickListener<T> paramOnItemChildClickListener) {
    Intrinsics.checkNotNullParameter(paramOnItemChildClickListener, "listener");
    BaseQuickAdapter baseQuickAdapter = this;
    SparseArray<OnItemChildClickListener<T>> sparseArray2 = this.mOnItemChildClickArray;
    SparseArray<OnItemChildClickListener<T>> sparseArray1 = sparseArray2;
    if (sparseArray2 == null)
      sparseArray1 = new SparseArray(2); 
    sparseArray1.put(paramInt, paramOnItemChildClickListener);
    this.mOnItemChildClickArray = sparseArray1;
    return this;
  }
  
  public final BaseQuickAdapter<T, VH> addOnItemChildLongClickListener(int paramInt, OnItemChildLongClickListener<T> paramOnItemChildLongClickListener) {
    Intrinsics.checkNotNullParameter(paramOnItemChildLongClickListener, "listener");
    BaseQuickAdapter baseQuickAdapter = this;
    SparseArray<OnItemChildLongClickListener<T>> sparseArray2 = this.mOnItemChildLongClickArray;
    SparseArray<OnItemChildLongClickListener<T>> sparseArray1 = sparseArray2;
    if (sparseArray2 == null)
      sparseArray1 = new SparseArray(2); 
    sparseArray1.put(paramInt, paramOnItemChildLongClickListener);
    this.mOnItemChildLongClickArray = sparseArray1;
    return this;
  }
  
  public final BaseQuickAdapter<T, VH> addOnViewAttachStateChangeListener(OnViewAttachStateChangeListener paramOnViewAttachStateChangeListener) {
    Intrinsics.checkNotNullParameter(paramOnViewAttachStateChangeListener, "listener");
    BaseQuickAdapter baseQuickAdapter = this;
    List<OnViewAttachStateChangeListener> list2 = this.mOnViewAttachStateChangeListeners;
    List<OnViewAttachStateChangeListener> list1 = list2;
    if (list2 == null)
      list1 = new ArrayList<>(); 
    if (!list1.contains(paramOnViewAttachStateChangeListener))
      list1.add(paramOnViewAttachStateChangeListener); 
    this.mOnViewAttachStateChangeListeners = list1;
    return this;
  }
  
  protected void bindViewClickListener(VH paramVH, int paramInt) {
    Intrinsics.checkNotNullParameter(paramVH, "viewHolder");
    if (this.mOnItemClickListener != null)
      ((RecyclerView.ViewHolder)paramVH).itemView.setOnClickListener(new BaseQuickAdapter$$ExternalSyntheticLambda0((RecyclerView.ViewHolder)paramVH, this)); 
    if (this.mOnItemLongClickListener != null)
      ((RecyclerView.ViewHolder)paramVH).itemView.setOnLongClickListener(new BaseQuickAdapter$$ExternalSyntheticLambda1((RecyclerView.ViewHolder)paramVH, this)); 
    SparseArray<OnItemChildClickListener<T>> sparseArray1 = this.mOnItemChildClickArray;
    int i = 0;
    if (sparseArray1 != null) {
      int j = sparseArray1.size();
      for (paramInt = 0; paramInt < j; paramInt++) {
        int k = sparseArray1.keyAt(paramInt);
        View view = ((RecyclerView.ViewHolder)paramVH).itemView.findViewById(k);
        if (view != null) {
          Intrinsics.checkNotNull(view);
          view.setOnClickListener(new BaseQuickAdapter$$ExternalSyntheticLambda2((RecyclerView.ViewHolder)paramVH, this));
        } 
      } 
    } 
    SparseArray<OnItemChildLongClickListener<T>> sparseArray = this.mOnItemChildLongClickArray;
    if (sparseArray != null) {
      int j = sparseArray.size();
      for (paramInt = i; paramInt < j; paramInt++) {
        i = sparseArray.keyAt(paramInt);
        View view = ((RecyclerView.ViewHolder)paramVH).itemView.findViewById(i);
        if (view != null) {
          Intrinsics.checkNotNull(view);
          view.setOnLongClickListener(new BaseQuickAdapter$$ExternalSyntheticLambda3((RecyclerView.ViewHolder)paramVH, this));
        } 
      } 
    } 
  }
  
  public final void clearOnViewAttachStateChangeListener() {
    List<OnViewAttachStateChangeListener> list = this.mOnViewAttachStateChangeListeners;
    if (list != null)
      list.clear(); 
  }
  
  public final boolean displayEmptyView(List<? extends T> paramList) {
    Intrinsics.checkNotNullParameter(paramList, "list");
    return (this.stateView == null || !this.isStateViewEnable) ? false : paramList.isEmpty();
  }
  
  public final boolean getAnimationEnable() {
    return this.animationEnable;
  }
  
  public final Context getContext() {
    Context context = getRecyclerView().getContext();
    Intrinsics.checkNotNullExpressionValue(context, "getContext(...)");
    return context;
  }
  
  public final View getEmptyView() {
    return this.stateView;
  }
  
  public final T getItem(int paramInt) {
    return (T)CollectionsKt.getOrNull(getItems(), paramInt);
  }
  
  public final ItemAnimator getItemAnimation() {
    return this.itemAnimation;
  }
  
  public final int getItemCount() {
    int i = 1;
    if (!displayEmptyView$default(this, (List)null, 1, (Object)null))
      i = getItemCount(getItems()); 
    return i;
  }
  
  protected int getItemCount(List<? extends T> paramList) {
    Intrinsics.checkNotNullParameter(paramList, "items");
    return paramList.size();
  }
  
  public long getItemId(int paramInt) {
    return paramInt;
  }
  
  public final int getItemViewType(int paramInt) {
    return displayEmptyView$default(this, (List)null, 1, (Object)null) ? EMPTY_VIEW : getItemViewType(paramInt, getItems());
  }
  
  protected int getItemViewType(int paramInt, List<? extends T> paramList) {
    Intrinsics.checkNotNullParameter(paramList, "list");
    return 0;
  }
  
  public List<T> getItems() {
    return (List)this.items;
  }
  
  public final OnItemClickListener<T> getOnItemClickListener() {
    return this.mOnItemClickListener;
  }
  
  public final OnItemLongClickListener<T> getOnItemLongClickListener() {
    return this.mOnItemLongClickListener;
  }
  
  public final RecyclerView getRecyclerView() {
    RecyclerView recyclerView = this._recyclerView;
    if (recyclerView != null) {
      Intrinsics.checkNotNull(recyclerView);
      return recyclerView;
    } 
    throw new IllegalStateException("Please get it after onAttachedToRecyclerView()".toString());
  }
  
  public final View getStateView() {
    return this.stateView;
  }
  
  public final boolean isAnimationFirstOnly() {
    return this.isAnimationFirstOnly;
  }
  
  public final boolean isEmptyViewEnable() {
    return this.isStateViewEnable;
  }
  
  public final boolean isEmptyViewHolder(RecyclerView.ViewHolder paramViewHolder) {
    Intrinsics.checkNotNullParameter(paramViewHolder, "<this>");
    return paramViewHolder instanceof StateLayoutVH;
  }
  
  public boolean isFullSpanItem(int paramInt) {
    boolean bool;
    if (paramInt == EMPTY_VIEW) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public final boolean isStateViewEnable() {
    return this.isStateViewEnable;
  }
  
  public final int itemIndexOfFirst(T paramT) {
    // Byte code:
    //   0: aload_1
    //   1: ldc_w 'item'
    //   4: invokestatic checkNotNullParameter : (Ljava/lang/Object;Ljava/lang/String;)V
    //   7: aload_0
    //   8: invokevirtual getItems : ()Ljava/util/List;
    //   11: invokeinterface iterator : ()Ljava/util/Iterator;
    //   16: astore_3
    //   17: iconst_0
    //   18: istore_2
    //   19: aload_3
    //   20: invokeinterface hasNext : ()Z
    //   25: ifeq -> 50
    //   28: aload_1
    //   29: aload_3
    //   30: invokeinterface next : ()Ljava/lang/Object;
    //   35: invokestatic areEqual : (Ljava/lang/Object;Ljava/lang/Object;)Z
    //   38: ifeq -> 44
    //   41: goto -> 52
    //   44: iinc #2, 1
    //   47: goto -> 19
    //   50: iconst_m1
    //   51: istore_2
    //   52: iload_2
    //   53: ireturn
  }
  
  public void move(int paramInt1, int paramInt2) {
    if (paramInt1 >= 0 && paramInt1 < getItems().size() && paramInt2 >= 0 && paramInt2 < getItems().size()) {
      T t = getMutableItems().remove(paramInt1);
      getMutableItems().add(paramInt2, t);
      notifyItemMoved(paramInt1, paramInt2);
    } 
  }
  
  public void onAttachedToRecyclerView(RecyclerView paramRecyclerView) {
    Intrinsics.checkNotNullParameter(paramRecyclerView, "recyclerView");
    this._recyclerView = paramRecyclerView;
  }
  
  public final void onBindViewHolder(RecyclerView.ViewHolder paramViewHolder, int paramInt) {
    Intrinsics.checkNotNullParameter(paramViewHolder, "holder");
    if (paramViewHolder instanceof StateLayoutVH) {
      ((StateLayoutVH)paramViewHolder).changeStateView(this.stateView);
      return;
    } 
    onBindViewHolder((VH)paramViewHolder, paramInt, getItem(paramInt));
  }
  
  protected abstract void onBindViewHolder(VH paramVH, int paramInt, T paramT);
  
  protected void onBindViewHolder(VH paramVH, int paramInt, T paramT, List<? extends Object> paramList) {
    Intrinsics.checkNotNullParameter(paramVH, "holder");
    Intrinsics.checkNotNullParameter(paramList, "payloads");
    onBindViewHolder(paramVH, paramInt, paramT);
  }
  
  public final void onBindViewHolder(RecyclerView.ViewHolder paramViewHolder, int paramInt, List<Object> paramList) {
    Intrinsics.checkNotNullParameter(paramViewHolder, "holder");
    Intrinsics.checkNotNullParameter(paramList, "payloads");
    if (paramList.isEmpty()) {
      onBindViewHolder(paramViewHolder, paramInt);
      return;
    } 
    if (paramViewHolder instanceof StateLayoutVH) {
      ((StateLayoutVH)paramViewHolder).changeStateView(this.stateView);
      return;
    } 
    onBindViewHolder((VH)paramViewHolder, paramInt, getItem(paramInt), paramList);
  }
  
  protected abstract VH onCreateViewHolder(Context paramContext, ViewGroup paramViewGroup, int paramInt);
  
  public final RecyclerView.ViewHolder onCreateViewHolder(ViewGroup paramViewGroup, int paramInt) {
    Intrinsics.checkNotNullParameter(paramViewGroup, "parent");
    if (paramInt == EMPTY_VIEW)
      return (RecyclerView.ViewHolder)new StateLayoutVH(paramViewGroup, this.stateView, null, 4, null); 
    Context context = paramViewGroup.getContext();
    Intrinsics.checkNotNullExpressionValue(context, "getContext(...)");
    paramViewGroup = (ViewGroup)onCreateViewHolder(context, paramViewGroup, paramInt);
    bindViewClickListener((VH)paramViewGroup, paramInt);
    return (RecyclerView.ViewHolder)paramViewGroup;
  }
  
  public void onDetachedFromRecyclerView(RecyclerView paramRecyclerView) {
    Intrinsics.checkNotNullParameter(paramRecyclerView, "recyclerView");
    this._recyclerView = null;
  }
  
  protected void onItemChildClick(View paramView, int paramInt) {
    Intrinsics.checkNotNullParameter(paramView, "v");
    SparseArray<OnItemChildClickListener<T>> sparseArray = this.mOnItemChildClickArray;
    if (sparseArray != null) {
      OnItemChildClickListener onItemChildClickListener = (OnItemChildClickListener)sparseArray.get(paramView.getId());
      if (onItemChildClickListener != null)
        onItemChildClickListener.onItemClick(this, paramView, paramInt); 
    } 
  }
  
  protected boolean onItemChildLongClick(View paramView, int paramInt) {
    Intrinsics.checkNotNullParameter(paramView, "v");
    SparseArray<OnItemChildLongClickListener<T>> sparseArray = this.mOnItemChildLongClickArray;
    if (sparseArray != null) {
      OnItemChildLongClickListener onItemChildLongClickListener = (OnItemChildLongClickListener)sparseArray.get(paramView.getId());
      if (onItemChildLongClickListener != null)
        return onItemChildLongClickListener.onItemLongClick(this, paramView, paramInt); 
    } 
    return false;
  }
  
  protected void onItemClick(View paramView, int paramInt) {
    Intrinsics.checkNotNullParameter(paramView, "v");
    OnItemClickListener<T> onItemClickListener = this.mOnItemClickListener;
    if (onItemClickListener != null)
      onItemClickListener.onClick(this, paramView, paramInt); 
  }
  
  protected boolean onItemLongClick(View paramView, int paramInt) {
    boolean bool;
    Intrinsics.checkNotNullParameter(paramView, "v");
    OnItemLongClickListener<T> onItemLongClickListener = this.mOnItemLongClickListener;
    if (onItemLongClickListener != null) {
      bool = onItemLongClickListener.onLongClick(this, paramView, paramInt);
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public void onViewAttachedToWindow(RecyclerView.ViewHolder paramViewHolder) {
    Intrinsics.checkNotNullParameter(paramViewHolder, "holder");
    super.onViewAttachedToWindow(paramViewHolder);
    if (paramViewHolder instanceof StateLayoutVH || isFullSpanItem(getItemViewType(paramViewHolder.getBindingAdapterPosition()))) {
      AdapterUtilsKt.asStaggeredGridFullSpan(paramViewHolder);
    } else {
      runAnimator(paramViewHolder);
    } 
    List<OnViewAttachStateChangeListener> list = this.mOnViewAttachStateChangeListeners;
    if (list != null) {
      Iterator<OnViewAttachStateChangeListener> iterator = list.iterator();
      while (iterator.hasNext())
        ((OnViewAttachStateChangeListener)iterator.next()).onViewAttachedToWindow(paramViewHolder); 
    } 
  }
  
  public void onViewDetachedFromWindow(RecyclerView.ViewHolder paramViewHolder) {
    Intrinsics.checkNotNullParameter(paramViewHolder, "holder");
    List<OnViewAttachStateChangeListener> list = this.mOnViewAttachStateChangeListeners;
    if (list != null) {
      Iterator<OnViewAttachStateChangeListener> iterator = list.iterator();
      while (iterator.hasNext())
        ((OnViewAttachStateChangeListener)iterator.next()).onViewDetachedFromWindow(paramViewHolder); 
    } 
  }
  
  public void remove(T paramT) {
    Intrinsics.checkNotNullParameter(paramT, "data");
    int i = getItems().indexOf(paramT);
    if (i == -1)
      return; 
    removeAt(i);
  }
  
  public void removeAt(int paramInt) {
    if (paramInt < getItems().size()) {
      getMutableItems().remove(paramInt);
      notifyItemRemoved(paramInt);
      if (displayEmptyView$default(this, (List)null, 1, (Object)null))
        notifyItemInserted(0); 
      return;
    } 
    throw new IndexOutOfBoundsException("position: " + paramInt + ". size:" + getItems().size());
  }
  
  public void removeAtRange(IntRange paramIntRange) {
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
      int j = paramIntRange.getFirst();
      if (j <= i) {
        int k = i;
        while (true) {
          getMutableItems().remove(k);
          if (k != j) {
            k--;
            continue;
          } 
          break;
        } 
      } 
      notifyItemRangeRemoved(paramIntRange.getFirst(), i - paramIntRange.getFirst() + 1);
      if (displayEmptyView$default(this, (List)null, 1, (Object)null))
        notifyItemInserted(0); 
      return;
    } 
    throw new IndexOutOfBoundsException("Range first position: " + paramIntRange.getFirst() + " - last position: " + paramIntRange.getLast() + ". size:" + getItems().size());
  }
  
  public final BaseQuickAdapter<T, VH> removeOnItemChildClickListener(int paramInt) {
    BaseQuickAdapter baseQuickAdapter = this;
    SparseArray<OnItemChildClickListener<T>> sparseArray = this.mOnItemChildClickArray;
    if (sparseArray != null)
      sparseArray.remove(paramInt); 
    return this;
  }
  
  public final BaseQuickAdapter<T, VH> removeOnItemChildLongClickListener(int paramInt) {
    BaseQuickAdapter baseQuickAdapter = this;
    SparseArray<OnItemChildLongClickListener<T>> sparseArray = this.mOnItemChildLongClickArray;
    if (sparseArray != null)
      sparseArray.remove(paramInt); 
    return this;
  }
  
  public final void removeOnViewAttachStateChangeListener(OnViewAttachStateChangeListener paramOnViewAttachStateChangeListener) {
    Intrinsics.checkNotNullParameter(paramOnViewAttachStateChangeListener, "listener");
    List<OnViewAttachStateChangeListener> list = this.mOnViewAttachStateChangeListeners;
    if (list != null)
      list.remove(paramOnViewAttachStateChangeListener); 
  }
  
  public void set(int paramInt, T paramT) {
    Intrinsics.checkNotNullParameter(paramT, "data");
    if (paramInt < getItems().size()) {
      getMutableItems().set(paramInt, paramT);
      notifyItemChanged(paramInt);
      return;
    } 
    throw new IndexOutOfBoundsException("position: " + paramInt + ". size:" + getItems().size());
  }
  
  public final void setAnimationEnable(boolean paramBoolean) {
    this.animationEnable = paramBoolean;
  }
  
  public final void setAnimationFirstOnly(boolean paramBoolean) {
    this.isAnimationFirstOnly = paramBoolean;
  }
  
  public final void setEmptyView(View paramView) {
    setStateView(paramView);
  }
  
  public final void setEmptyViewEnable(boolean paramBoolean) {
    setStateViewEnable(paramBoolean);
  }
  
  @Deprecated(message = "使用 setStateViewLayout()", replaceWith = @ReplaceWith(expression = "setStateViewLayout(context, layoutResId)", imports = {}))
  public final void setEmptyViewLayout(Context paramContext, int paramInt) {
    Intrinsics.checkNotNullParameter(paramContext, "context");
    setStateViewLayout(paramContext, paramInt);
  }
  
  public final void setItemAnimation(AnimationType paramAnimationType) {
    ItemAnimator itemAnimator;
    Intrinsics.checkNotNullParameter(paramAnimationType, "animationType");
    int i = WhenMappings.$EnumSwitchMapping$0[paramAnimationType.ordinal()];
    if (i != 1) {
      if (i != 2) {
        if (i != 3) {
          if (i != 4) {
            if (i == 5) {
              itemAnimator = (ItemAnimator)new SlideInRightAnimation(0L, 1, null);
            } else {
              throw new NoWhenBranchMatchedException();
            } 
          } else {
            itemAnimator = (ItemAnimator)new SlideInLeftAnimation(0L, 1, null);
          } 
        } else {
          itemAnimator = (ItemAnimator)new SlideInBottomAnimation(0L, 1, null);
        } 
      } else {
        itemAnimator = (ItemAnimator)new ScaleInAnimation(0L, 0.0F, 3, null);
      } 
    } else {
      itemAnimator = (ItemAnimator)new AlphaInAnimation(0L, 0.0F, 3, null);
    } 
    setItemAnimation(itemAnimator);
  }
  
  public final void setItemAnimation(ItemAnimator paramItemAnimator) {
    this.animationEnable = true;
    this.itemAnimation = paramItemAnimator;
  }
  
  public void setItems(List<? extends T> paramList) {
    Intrinsics.checkNotNullParameter(paramList, "<set-?>");
    this.items = paramList;
  }
  
  public final BaseQuickAdapter<T, VH> setOnItemClickListener(OnItemClickListener<T> paramOnItemClickListener) {
    BaseQuickAdapter baseQuickAdapter = this;
    this.mOnItemClickListener = paramOnItemClickListener;
    return this;
  }
  
  public final BaseQuickAdapter<T, VH> setOnItemLongClickListener(OnItemLongClickListener<T> paramOnItemLongClickListener) {
    BaseQuickAdapter baseQuickAdapter = this;
    this.mOnItemLongClickListener = paramOnItemLongClickListener;
    return this;
  }
  
  public final void setStateView(View paramView) {
    boolean bool1 = displayEmptyView$default(this, (List)null, 1, (Object)null);
    this.stateView = paramView;
    boolean bool2 = displayEmptyView$default(this, (List)null, 1, (Object)null);
    if (bool1 && !bool2) {
      notifyItemRemoved(0);
    } else if (bool2 && !bool1) {
      notifyItemInserted(0);
    } else if (bool1 && bool2) {
      notifyItemChanged(0, Integer.valueOf(0));
    } 
  }
  
  public final void setStateViewEnable(boolean paramBoolean) {
    boolean bool = displayEmptyView$default(this, (List)null, 1, (Object)null);
    this.isStateViewEnable = paramBoolean;
    paramBoolean = displayEmptyView$default(this, (List)null, 1, (Object)null);
    if (bool && !paramBoolean) {
      notifyItemRemoved(0);
    } else if (paramBoolean && !bool) {
      notifyItemInserted(0);
    } else if (bool && paramBoolean) {
      notifyItemChanged(0, Integer.valueOf(0));
    } 
  }
  
  public final void setStateViewLayout(Context paramContext, int paramInt) {
    Intrinsics.checkNotNullParameter(paramContext, "context");
    setStateView(LayoutInflater.from(paramContext).inflate(paramInt, (ViewGroup)new FrameLayout(paramContext), false));
  }
  
  protected void startItemAnimator(Animator paramAnimator, RecyclerView.ViewHolder paramViewHolder) {
    Intrinsics.checkNotNullParameter(paramAnimator, "anim");
    Intrinsics.checkNotNullParameter(paramViewHolder, "holder");
    paramAnimator.start();
  }
  
  public void submitList(List<? extends T> paramList) {
    List<? extends T> list = paramList;
    if (paramList == null)
      list = CollectionsKt.emptyList(); 
    this.mLastPosition = -1;
    boolean bool1 = displayEmptyView$default(this, (List)null, 1, (Object)null);
    boolean bool2 = displayEmptyView(list);
    if (bool1 && !bool2) {
      setItems(list);
      notifyItemRemoved(0);
      notifyItemRangeInserted(0, list.size());
    } else if (bool2 && !bool1) {
      notifyItemRangeRemoved(0, getItems().size());
      setItems(list);
      notifyItemInserted(0);
    } else if (bool1 && bool2) {
      setItems(list);
      notifyItemChanged(0, Integer.valueOf(0));
    } else {
      setItems(list);
      notifyDataSetChanged();
    } 
  }
  
  public void swap(int paramInt1, int paramInt2) {
    if (paramInt1 >= 0 && paramInt1 < getItems().size() && paramInt2 >= 0 && paramInt2 < getItems().size()) {
      Collections.swap(getItems(), paramInt1, paramInt2);
      notifyItemChanged(paramInt1);
      notifyItemChanged(paramInt2);
    } 
  }
  
  @Metadata(d1 = {"\000\f\n\002\030\002\n\002\020\020\n\002\b\007\b\002\030\0002\b\022\004\022\0020\0000\001B\007\b\002¢\006\002\020\002j\002\b\003j\002\b\004j\002\b\005j\002\b\006j\002\b\007¨\006\b"}, d2 = {"Lcom/chad/library/adapter4/BaseQuickAdapter$AnimationType;", "", "(Ljava/lang/String;I)V", "AlphaIn", "ScaleIn", "SlideInBottom", "SlideInLeft", "SlideInRight", "com.github.CymChad.brvah"}, k = 1, mv = {1, 9, 0}, xi = 48)
  public enum AnimationType {
    AlphaIn, ScaleIn, SlideInBottom, SlideInLeft, SlideInRight;
    
    private static final EnumEntries $ENTRIES;
    
    private static final AnimationType[] $VALUES;
    
    static {
      AnimationType[] arrayOfAnimationType = $values();
      $VALUES = arrayOfAnimationType;
      $ENTRIES = EnumEntriesKt.enumEntries((Enum[])arrayOfAnimationType);
    }
    
    public static EnumEntries<AnimationType> getEntries() {
      return $ENTRIES;
    }
  }
  
  @Metadata(d1 = {"\000\024\n\002\030\002\n\002\020\000\n\002\b\002\n\002\020\b\n\002\b\004\b\003\030\0002\0020\001B\007\b\002¢\006\002\020\002R\016\020\003\032\0020\004XT¢\006\002\n\000R\021\020\005\032\0020\004¢\006\b\n\000\032\004\b\006\020\007¨\006\b"}, d2 = {"Lcom/chad/library/adapter4/BaseQuickAdapter$Companion;", "", "()V", "EMPTY_PAYLOAD", "", "EMPTY_VIEW", "getEMPTY_VIEW", "()I", "com.github.CymChad.brvah"}, k = 1, mv = {1, 9, 0}, xi = 48)
  public static final class Companion {
    private Companion() {}
    
    public final int getEMPTY_VIEW() {
      return BaseQuickAdapter.EMPTY_VIEW;
    }
  }
  
  @Metadata(d1 = {"\000$\n\002\030\002\n\000\n\002\020\000\n\000\n\002\020\002\n\000\n\002\030\002\n\000\n\002\030\002\n\000\n\002\020\b\n\000\bæ\001\030\000*\b\b\002\020\001*\0020\0022\0020\002J*\020\003\032\0020\0042\020\020\005\032\f\022\004\022\0028\002\022\002\b\0030\0062\006\020\007\032\0020\b2\006\020\t\032\0020\nH&ø\001\000\002\006\n\004\b!0\001¨\006\013À\006\001"}, d2 = {"Lcom/chad/library/adapter4/BaseQuickAdapter$OnItemChildClickListener;", "T", "", "onItemClick", "", "adapter", "Lcom/chad/library/adapter4/BaseQuickAdapter;", "view", "Landroid/view/View;", "position", "", "com.github.CymChad.brvah"}, k = 1, mv = {1, 9, 0}, xi = 48)
  public static interface OnItemChildClickListener<T> {
    void onItemClick(BaseQuickAdapter<T, ?> param1BaseQuickAdapter, View param1View, int param1Int);
  }
  
  @Metadata(d1 = {"\000$\n\002\030\002\n\000\n\002\020\000\n\000\n\002\020\013\n\000\n\002\030\002\n\000\n\002\030\002\n\000\n\002\020\b\n\000\bæ\001\030\000*\b\b\002\020\001*\0020\0022\0020\002J*\020\003\032\0020\0042\020\020\005\032\f\022\004\022\0028\002\022\002\b\0030\0062\006\020\007\032\0020\b2\006\020\t\032\0020\nH&ø\001\000\002\006\n\004\b!0\001¨\006\013À\006\001"}, d2 = {"Lcom/chad/library/adapter4/BaseQuickAdapter$OnItemChildLongClickListener;", "T", "", "onItemLongClick", "", "adapter", "Lcom/chad/library/adapter4/BaseQuickAdapter;", "view", "Landroid/view/View;", "position", "", "com.github.CymChad.brvah"}, k = 1, mv = {1, 9, 0}, xi = 48)
  public static interface OnItemChildLongClickListener<T> {
    boolean onItemLongClick(BaseQuickAdapter<T, ?> param1BaseQuickAdapter, View param1View, int param1Int);
  }
  
  @Metadata(d1 = {"\000$\n\002\030\002\n\000\n\002\020\000\n\000\n\002\020\002\n\000\n\002\030\002\n\000\n\002\030\002\n\000\n\002\020\b\n\000\bæ\001\030\000*\b\b\002\020\001*\0020\0022\0020\002J*\020\003\032\0020\0042\020\020\005\032\f\022\004\022\0028\002\022\002\b\0030\0062\006\020\007\032\0020\b2\006\020\t\032\0020\nH&ø\001\000\002\006\n\004\b!0\001¨\006\013À\006\001"}, d2 = {"Lcom/chad/library/adapter4/BaseQuickAdapter$OnItemClickListener;", "T", "", "onClick", "", "adapter", "Lcom/chad/library/adapter4/BaseQuickAdapter;", "view", "Landroid/view/View;", "position", "", "com.github.CymChad.brvah"}, k = 1, mv = {1, 9, 0}, xi = 48)
  public static interface OnItemClickListener<T> {
    void onClick(BaseQuickAdapter<T, ?> param1BaseQuickAdapter, View param1View, int param1Int);
  }
  
  @Metadata(d1 = {"\000$\n\002\030\002\n\000\n\002\020\000\n\000\n\002\020\013\n\000\n\002\030\002\n\000\n\002\030\002\n\000\n\002\020\b\n\000\bæ\001\030\000*\b\b\002\020\001*\0020\0022\0020\002J*\020\003\032\0020\0042\020\020\005\032\f\022\004\022\0028\002\022\002\b\0030\0062\006\020\007\032\0020\b2\006\020\t\032\0020\nH&ø\001\000\002\006\n\004\b!0\001¨\006\013À\006\001"}, d2 = {"Lcom/chad/library/adapter4/BaseQuickAdapter$OnItemLongClickListener;", "T", "", "onLongClick", "", "adapter", "Lcom/chad/library/adapter4/BaseQuickAdapter;", "view", "Landroid/view/View;", "position", "", "com.github.CymChad.brvah"}, k = 1, mv = {1, 9, 0}, xi = 48)
  public static interface OnItemLongClickListener<T> {
    boolean onLongClick(BaseQuickAdapter<T, ?> param1BaseQuickAdapter, View param1View, int param1Int);
  }
  
  @Metadata(d1 = {"\000\030\n\002\030\002\n\002\020\000\n\000\n\002\020\002\n\000\n\002\030\002\n\002\b\002\bf\030\0002\0020\001J\020\020\002\032\0020\0032\006\020\004\032\0020\005H&J\020\020\006\032\0020\0032\006\020\004\032\0020\005H&ø\001\000\002\006\n\004\b!0\001¨\006\007À\006\001"}, d2 = {"Lcom/chad/library/adapter4/BaseQuickAdapter$OnViewAttachStateChangeListener;", "", "onViewAttachedToWindow", "", "holder", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "onViewDetachedFromWindow", "com.github.CymChad.brvah"}, k = 1, mv = {1, 9, 0}, xi = 48)
  public static interface OnViewAttachStateChangeListener {
    void onViewAttachedToWindow(RecyclerView.ViewHolder param1ViewHolder);
    
    void onViewDetachedFromWindow(RecyclerView.ViewHolder param1ViewHolder);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\chad\library\adapter4\BaseQuickAdapter.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */