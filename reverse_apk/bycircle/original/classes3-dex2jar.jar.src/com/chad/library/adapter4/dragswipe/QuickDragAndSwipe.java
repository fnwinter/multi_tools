package com.chad.library.adapter4.dragswipe;

import android.graphics.Canvas;
import androidx.recyclerview.widget.ItemTouchHelper;
import androidx.recyclerview.widget.RecyclerView;
import com.chad.library.adapter4.dragswipe.listener.DragAndSwipeDataCallback;
import com.chad.library.adapter4.dragswipe.listener.OnItemDragListener;
import com.chad.library.adapter4.dragswipe.listener.OnItemSwipeListener;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

@Metadata(d1 = {"\000X\n\002\030\002\n\002\030\002\n\002\b\002\n\002\030\002\n\000\n\002\020\b\n\000\n\002\020\013\n\002\b\002\n\002\030\002\n\002\b\n\n\002\030\002\n\000\n\002\030\002\n\000\n\002\030\002\n\002\b\006\n\002\020\002\n\000\n\002\030\002\n\002\b\t\n\002\030\002\n\000\n\002\020\007\n\002\b\036\b\026\030\0002\0020\001B\005¢\006\002\020\002J\020\020\037\032\0020\0002\006\020\031\032\0020\032H\026J\030\020 \032\0020!2\006\020\031\032\0020\0322\006\020\"\032\0020#H\026J\006\020$\032\0020\006J\030\020%\032\0020\0062\006\020\031\032\0020\0322\006\020\"\032\0020#H\026J\006\020&\032\0020\006J\022\020'\032\0020\0062\b\020\"\032\004\030\0010#H\002J\020\020(\032\0020\b2\006\020\"\032\0020#H\002J\b\020)\032\0020\bH\026J\b\020*\032\0020\bH\026J@\020+\032\0020!2\006\020,\032\0020-2\006\020\031\032\0020\0322\006\020\"\032\0020#2\006\020.\032\0020/2\006\0200\032\0020/2\006\0201\032\0020\0062\006\0202\032\0020\bH\026J \0203\032\0020\b2\006\020\031\032\0020\0322\006\020\"\032\0020#2\006\0204\032\0020#H\026J@\0205\032\0020!2\006\020\031\032\0020\0322\006\020\"\032\0020#2\006\0206\032\0020\0062\006\0204\032\0020#2\006\0207\032\0020\0062\006\0208\032\0020\0062\006\0209\032\0020\006H\026J\032\020:\032\0020!2\b\020\"\032\004\030\0010#2\006\0201\032\0020\006H\026J\030\020;\032\0020!2\006\020\"\032\0020#2\006\020<\032\0020\006H\026J\016\020=\032\0020\0002\006\020>\032\0020\004J\016\020?\032\0020\0002\006\020@\032\0020\006J\020\020A\032\0020\0002\b\020B\032\004\030\0010\026J\020\020C\032\0020\0002\b\020D\032\004\030\0010\030J\016\020E\032\0020\0002\006\020)\032\0020\bJ\016\020F\032\0020\0002\006\020*\032\0020\bJ\016\020G\032\0020\0002\006\020H\032\0020\006J\020\020I\032\0020\0002\006\020J\032\0020#H\026J\020\020I\032\0020\0002\006\020K\032\0020\006H\026J\020\020L\032\0020\0002\006\020J\032\0020#H\026J\020\020L\032\0020\0002\006\020K\032\0020\006H\026R\020\020\003\032\004\030\0010\004X\016¢\006\002\n\000R\016\020\005\032\0020\006X\016¢\006\002\n\000R\016\020\007\032\0020\bX\016¢\006\002\n\000R\016\020\t\032\0020\bX\016¢\006\002\n\000R\016\020\n\032\0020\013X\004¢\006\002\n\000R\016\020\f\032\0020\006X\016¢\006\002\n\000R\021\020\r\032\0020\0048F¢\006\006\032\004\b\016\020\017R\016\020\020\032\0020\bX\016¢\006\002\n\000R\016\020\021\032\0020\bX\016¢\006\002\n\000R\021\020\022\032\0020\0138F¢\006\006\032\004\b\023\020\024R\020\020\025\032\004\030\0010\026X\016¢\006\002\n\000R\020\020\027\032\004\030\0010\030X\016¢\006\002\n\000R\034\020\031\032\004\030\0010\032X\016¢\006\016\n\000\032\004\b\033\020\034\"\004\b\035\020\036¨\006M"}, d2 = {"Lcom/chad/library/adapter4/dragswipe/QuickDragAndSwipe;", "Landroidx/recyclerview/widget/ItemTouchHelper$Callback;", "()V", "_dataCallback", "Lcom/chad/library/adapter4/dragswipe/listener/DragAndSwipeDataCallback;", "_dragMoveFlags", "", "_isItemViewSwipeEnabled", "", "_isLongPressDragEnabled", "_itemTouchHelper", "Landroidx/recyclerview/widget/ItemTouchHelper;", "_swipeMoveFlags", "dataCallback", "getDataCallback", "()Lcom/chad/library/adapter4/dragswipe/listener/DragAndSwipeDataCallback;", "isDrag", "isSwipe", "itemTouchHelper", "getItemTouchHelper", "()Landroidx/recyclerview/widget/ItemTouchHelper;", "mOnItemDragListener", "Lcom/chad/library/adapter4/dragswipe/listener/OnItemDragListener;", "mOnItemSwipeListener", "Lcom/chad/library/adapter4/dragswipe/listener/OnItemSwipeListener;", "recyclerView", "Landroidx/recyclerview/widget/RecyclerView;", "getRecyclerView", "()Landroidx/recyclerview/widget/RecyclerView;", "setRecyclerView", "(Landroidx/recyclerview/widget/RecyclerView;)V", "attachToRecyclerView", "clearView", "", "viewHolder", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "getDragMoveFlags", "getMovementFlags", "getSwipeMoveFlags", "getViewHolderPosition", "isEmptyView", "isItemViewSwipeEnabled", "isLongPressDragEnabled", "onChildDraw", "c", "Landroid/graphics/Canvas;", "dX", "", "dY", "actionState", "isCurrentlyActive", "onMove", "target", "onMoved", "fromPos", "toPos", "x", "y", "onSelectedChanged", "onSwiped", "direction", "setDataCallback", "callback", "setDragMoveFlags", "dragMoveFlags", "setItemDragListener", "onItemDragListener", "setItemSwipeListener", "onItemSwipeListener", "setItemViewSwipeEnabled", "setLongPressDragEnabled", "setSwipeMoveFlags", "swipeMoveFlags", "startDrag", "holder", "position", "startSwipe", "com.github.CymChad.brvah"}, k = 1, mv = {1, 9, 0}, xi = 48)
public class QuickDragAndSwipe extends ItemTouchHelper.Callback {
  private DragAndSwipeDataCallback _dataCallback;
  
  private int _dragMoveFlags;
  
  private boolean _isItemViewSwipeEnabled = true;
  
  private boolean _isLongPressDragEnabled = true;
  
  private final ItemTouchHelper _itemTouchHelper = new ItemTouchHelper(this);
  
  private int _swipeMoveFlags;
  
  private boolean isDrag;
  
  private boolean isSwipe;
  
  private OnItemDragListener mOnItemDragListener;
  
  private OnItemSwipeListener mOnItemSwipeListener;
  
  private RecyclerView recyclerView;
  
  private final int getViewHolderPosition(RecyclerView.ViewHolder paramViewHolder) {
    byte b;
    if (paramViewHolder != null) {
      b = paramViewHolder.getBindingAdapterPosition();
    } else {
      b = -1;
    } 
    return b;
  }
  
  private final boolean isEmptyView(RecyclerView.ViewHolder paramViewHolder) {
    return paramViewHolder instanceof com.chad.library.adapter4.viewholder.StateLayoutVH;
  }
  
  public QuickDragAndSwipe attachToRecyclerView(RecyclerView paramRecyclerView) {
    Intrinsics.checkNotNullParameter(paramRecyclerView, "recyclerView");
    QuickDragAndSwipe quickDragAndSwipe = this;
    if (Intrinsics.areEqual(this.recyclerView, paramRecyclerView))
      return this; 
    this.recyclerView = paramRecyclerView;
    this._itemTouchHelper.attachToRecyclerView(paramRecyclerView);
    return this;
  }
  
  public void clearView(RecyclerView paramRecyclerView, RecyclerView.ViewHolder paramViewHolder) {
    Intrinsics.checkNotNullParameter(paramRecyclerView, "recyclerView");
    Intrinsics.checkNotNullParameter(paramViewHolder, "viewHolder");
    super.clearView(paramRecyclerView, paramViewHolder);
    int i = paramViewHolder.getBindingAdapterPosition();
    if (this.isSwipe) {
      OnItemSwipeListener onItemSwipeListener = this.mOnItemSwipeListener;
      if (onItemSwipeListener != null)
        onItemSwipeListener.onItemSwipeEnd(paramViewHolder, i); 
      this.isSwipe = false;
    } 
    if (this.isDrag) {
      OnItemDragListener onItemDragListener = this.mOnItemDragListener;
      if (onItemDragListener != null)
        onItemDragListener.onItemDragEnd(paramViewHolder, i); 
      this.isDrag = false;
    } 
  }
  
  public final DragAndSwipeDataCallback getDataCallback() {
    DragAndSwipeDataCallback dragAndSwipeDataCallback = this._dataCallback;
    if (dragAndSwipeDataCallback != null) {
      Intrinsics.checkNotNull(dragAndSwipeDataCallback);
      return dragAndSwipeDataCallback;
    } 
    throw new IllegalStateException("Please set _adapterImpl".toString());
  }
  
  public final int getDragMoveFlags() {
    return this._dragMoveFlags;
  }
  
  public final ItemTouchHelper getItemTouchHelper() {
    return this._itemTouchHelper;
  }
  
  public int getMovementFlags(RecyclerView paramRecyclerView, RecyclerView.ViewHolder paramViewHolder) {
    Intrinsics.checkNotNullParameter(paramRecyclerView, "recyclerView");
    Intrinsics.checkNotNullParameter(paramViewHolder, "viewHolder");
    return isEmptyView(paramViewHolder) ? ItemTouchHelper.Callback.makeMovementFlags(0, 0) : ItemTouchHelper.Callback.makeMovementFlags(this._dragMoveFlags, this._swipeMoveFlags);
  }
  
  protected final RecyclerView getRecyclerView() {
    return this.recyclerView;
  }
  
  public final int getSwipeMoveFlags() {
    return this._swipeMoveFlags;
  }
  
  public boolean isItemViewSwipeEnabled() {
    return this._isItemViewSwipeEnabled;
  }
  
  public boolean isLongPressDragEnabled() {
    return this._isLongPressDragEnabled;
  }
  
  public void onChildDraw(Canvas paramCanvas, RecyclerView paramRecyclerView, RecyclerView.ViewHolder paramViewHolder, float paramFloat1, float paramFloat2, int paramInt, boolean paramBoolean) {
    Intrinsics.checkNotNullParameter(paramCanvas, "c");
    Intrinsics.checkNotNullParameter(paramRecyclerView, "recyclerView");
    Intrinsics.checkNotNullParameter(paramViewHolder, "viewHolder");
    super.onChildDraw(paramCanvas, paramRecyclerView, paramViewHolder, paramFloat1, paramFloat2, paramInt, paramBoolean);
    if (paramInt == 1) {
      OnItemSwipeListener onItemSwipeListener = this.mOnItemSwipeListener;
      if (onItemSwipeListener != null)
        onItemSwipeListener.onItemSwipeMoving(paramCanvas, paramViewHolder, paramFloat1, paramFloat2, paramBoolean); 
    } 
  }
  
  public boolean onMove(RecyclerView paramRecyclerView, RecyclerView.ViewHolder paramViewHolder1, RecyclerView.ViewHolder paramViewHolder2) {
    boolean bool;
    Intrinsics.checkNotNullParameter(paramRecyclerView, "recyclerView");
    Intrinsics.checkNotNullParameter(paramViewHolder1, "viewHolder");
    Intrinsics.checkNotNullParameter(paramViewHolder2, "target");
    if (paramViewHolder1.getItemViewType() == paramViewHolder2.getItemViewType()) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public void onMoved(RecyclerView paramRecyclerView, RecyclerView.ViewHolder paramViewHolder1, int paramInt1, RecyclerView.ViewHolder paramViewHolder2, int paramInt2, int paramInt3, int paramInt4) {
    Intrinsics.checkNotNullParameter(paramRecyclerView, "recyclerView");
    Intrinsics.checkNotNullParameter(paramViewHolder1, "viewHolder");
    Intrinsics.checkNotNullParameter(paramViewHolder2, "target");
    super.onMoved(paramRecyclerView, paramViewHolder1, paramInt1, paramViewHolder2, paramInt2, paramInt3, paramInt4);
    paramInt2 = paramViewHolder1.getBindingAdapterPosition();
    paramInt1 = paramViewHolder2.getBindingAdapterPosition();
    if (paramInt2 != -1 && paramInt1 != -1) {
      DragAndSwipeDataCallback dragAndSwipeDataCallback = this._dataCallback;
      if (dragAndSwipeDataCallback != null)
        dragAndSwipeDataCallback.dataMove(paramInt2, paramInt1); 
      OnItemDragListener onItemDragListener = this.mOnItemDragListener;
      if (onItemDragListener != null)
        onItemDragListener.onItemDragMoving(paramViewHolder1, paramInt2, paramViewHolder2, paramInt1); 
    } 
  }
  
  public void onSelectedChanged(RecyclerView.ViewHolder paramViewHolder, int paramInt) {
    if (paramInt != 1) {
      if (paramInt == 2) {
        this.isDrag = true;
        OnItemDragListener onItemDragListener = this.mOnItemDragListener;
        if (onItemDragListener != null)
          onItemDragListener.onItemDragStart(paramViewHolder, getViewHolderPosition(paramViewHolder)); 
      } 
    } else {
      this.isSwipe = true;
      OnItemSwipeListener onItemSwipeListener = this.mOnItemSwipeListener;
      if (onItemSwipeListener != null)
        onItemSwipeListener.onItemSwipeStart(paramViewHolder, getViewHolderPosition(paramViewHolder)); 
    } 
    super.onSelectedChanged(paramViewHolder, paramInt);
  }
  
  public void onSwiped(RecyclerView.ViewHolder paramViewHolder, int paramInt) {
    Intrinsics.checkNotNullParameter(paramViewHolder, "viewHolder");
    int i = paramViewHolder.getBindingAdapterPosition();
    if (i == -1)
      return; 
    DragAndSwipeDataCallback dragAndSwipeDataCallback = this._dataCallback;
    if (dragAndSwipeDataCallback != null)
      dragAndSwipeDataCallback.dataRemoveAt(i); 
    OnItemSwipeListener onItemSwipeListener = this.mOnItemSwipeListener;
    if (onItemSwipeListener != null)
      onItemSwipeListener.onItemSwiped(paramViewHolder, paramInt, i); 
  }
  
  public final QuickDragAndSwipe setDataCallback(DragAndSwipeDataCallback paramDragAndSwipeDataCallback) {
    Intrinsics.checkNotNullParameter(paramDragAndSwipeDataCallback, "callback");
    QuickDragAndSwipe quickDragAndSwipe = this;
    this._dataCallback = paramDragAndSwipeDataCallback;
    return this;
  }
  
  public final QuickDragAndSwipe setDragMoveFlags(int paramInt) {
    QuickDragAndSwipe quickDragAndSwipe = this;
    this._dragMoveFlags = paramInt;
    return this;
  }
  
  public final QuickDragAndSwipe setItemDragListener(OnItemDragListener paramOnItemDragListener) {
    QuickDragAndSwipe quickDragAndSwipe = this;
    this.mOnItemDragListener = paramOnItemDragListener;
    return this;
  }
  
  public final QuickDragAndSwipe setItemSwipeListener(OnItemSwipeListener paramOnItemSwipeListener) {
    QuickDragAndSwipe quickDragAndSwipe = this;
    this.mOnItemSwipeListener = paramOnItemSwipeListener;
    return this;
  }
  
  public final QuickDragAndSwipe setItemViewSwipeEnabled(boolean paramBoolean) {
    QuickDragAndSwipe quickDragAndSwipe = this;
    this._isItemViewSwipeEnabled = paramBoolean;
    return this;
  }
  
  public final QuickDragAndSwipe setLongPressDragEnabled(boolean paramBoolean) {
    QuickDragAndSwipe quickDragAndSwipe = this;
    this._isLongPressDragEnabled = paramBoolean;
    return this;
  }
  
  protected final void setRecyclerView(RecyclerView paramRecyclerView) {
    this.recyclerView = paramRecyclerView;
  }
  
  public final QuickDragAndSwipe setSwipeMoveFlags(int paramInt) {
    QuickDragAndSwipe quickDragAndSwipe = this;
    this._swipeMoveFlags = paramInt;
    return this;
  }
  
  public QuickDragAndSwipe startDrag(int paramInt) {
    QuickDragAndSwipe quickDragAndSwipe = this;
    RecyclerView recyclerView = this.recyclerView;
    if (recyclerView != null) {
      RecyclerView.ViewHolder viewHolder = recyclerView.findViewHolderForAdapterPosition(paramInt);
      if (viewHolder != null) {
        Intrinsics.checkNotNull(viewHolder);
        this._itemTouchHelper.startDrag(viewHolder);
      } 
    } 
    return this;
  }
  
  public QuickDragAndSwipe startDrag(RecyclerView.ViewHolder paramViewHolder) {
    Intrinsics.checkNotNullParameter(paramViewHolder, "holder");
    QuickDragAndSwipe quickDragAndSwipe = this;
    this._itemTouchHelper.startDrag(paramViewHolder);
    return this;
  }
  
  public QuickDragAndSwipe startSwipe(int paramInt) {
    QuickDragAndSwipe quickDragAndSwipe = this;
    RecyclerView recyclerView = this.recyclerView;
    if (recyclerView != null) {
      RecyclerView.ViewHolder viewHolder = recyclerView.findViewHolderForAdapterPosition(paramInt);
      if (viewHolder != null) {
        Intrinsics.checkNotNull(viewHolder);
        this._itemTouchHelper.startSwipe(viewHolder);
      } 
    } 
    return this;
  }
  
  public QuickDragAndSwipe startSwipe(RecyclerView.ViewHolder paramViewHolder) {
    Intrinsics.checkNotNullParameter(paramViewHolder, "holder");
    QuickDragAndSwipe quickDragAndSwipe = this;
    this._itemTouchHelper.startSwipe(paramViewHolder);
    return this;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\chad\library\adapter4\dragswipe\QuickDragAndSwipe.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */