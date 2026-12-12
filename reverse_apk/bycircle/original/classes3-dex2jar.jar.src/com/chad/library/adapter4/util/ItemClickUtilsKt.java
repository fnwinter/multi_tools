package com.chad.library.adapter4.util;

import android.view.View;
import androidx.recyclerview.widget.RecyclerView;
import com.chad.library.adapter4.BaseQuickAdapter;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

@Metadata(d1 = {"\000,\n\000\n\002\030\002\n\002\b\002\n\002\020\000\n\002\030\002\n\000\n\002\020\b\n\000\n\002\020\t\n\000\n\002\030\002\n\000\n\002\030\002\n\000\032X\020\000\032\016\022\004\022\002H\002\022\004\022\002H\0030\001\"\b\b\000\020\002*\0020\004\"\b\b\001\020\003*\0020\005*\016\022\004\022\002H\002\022\004\022\002H\0030\0012\b\b\001\020\006\032\0020\0072\b\b\002\020\b\032\0020\t2\f\020\n\032\b\022\004\022\002H\0020\013\032N\020\f\032\016\022\004\022\002H\002\022\004\022\002H\0030\001\"\b\b\000\020\002*\0020\004\"\b\b\001\020\003*\0020\005*\016\022\004\022\002H\002\022\004\022\002H\0030\0012\b\b\002\020\b\032\0020\t2\f\020\n\032\b\022\004\022\002H\0020\r¨\006\016"}, d2 = {"addOnDebouncedChildClick", "Lcom/chad/library/adapter4/BaseQuickAdapter;", "T", "VH", "", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "id", "", "time", "", "block", "Lcom/chad/library/adapter4/BaseQuickAdapter$OnItemChildClickListener;", "setOnDebouncedItemClick", "Lcom/chad/library/adapter4/BaseQuickAdapter$OnItemClickListener;", "com.github.CymChad.brvah"}, k = 2, mv = {1, 9, 0}, xi = 48)
public final class ItemClickUtilsKt {
  public static final <T, VH extends RecyclerView.ViewHolder> BaseQuickAdapter<T, VH> addOnDebouncedChildClick(BaseQuickAdapter<T, VH> paramBaseQuickAdapter, int paramInt, long paramLong, BaseQuickAdapter.OnItemChildClickListener<T> paramOnItemChildClickListener) {
    Intrinsics.checkNotNullParameter(paramBaseQuickAdapter, "<this>");
    Intrinsics.checkNotNullParameter(paramOnItemChildClickListener, "block");
    return paramBaseQuickAdapter.addOnItemChildClickListener(paramInt, new ItemClickUtilsKt$addOnDebouncedChildClick$1(paramLong, paramOnItemChildClickListener));
  }
  
  public static final <T, VH extends RecyclerView.ViewHolder> BaseQuickAdapter<T, VH> setOnDebouncedItemClick(BaseQuickAdapter<T, VH> paramBaseQuickAdapter, long paramLong, BaseQuickAdapter.OnItemClickListener<T> paramOnItemClickListener) {
    Intrinsics.checkNotNullParameter(paramBaseQuickAdapter, "<this>");
    Intrinsics.checkNotNullParameter(paramOnItemClickListener, "block");
    return paramBaseQuickAdapter.setOnItemClickListener(new ItemClickUtilsKt$setOnDebouncedItemClick$1(paramLong, paramOnItemClickListener));
  }
  
  @Metadata(d1 = {"\000#\n\000\n\002\030\002\n\000\n\002\020\002\n\000\n\002\030\002\n\000\n\002\030\002\n\000\n\002\020\b\n\000*\001\000\b\n\030\0002\b\022\004\022\0028\0000\001J*\020\002\032\0020\0032\020\020\004\032\f\022\004\022\0028\000\022\002\b\0030\0052\006\020\006\032\0020\0072\006\020\b\032\0020\tH\024¨\006\n"}, d2 = {"com/chad/library/adapter4/util/ItemClickUtilsKt$addOnDebouncedChildClick$1", "Lcom/chad/library/adapter4/util/DebouncedClickListener;", "onSingleClick", "", "adapter", "Lcom/chad/library/adapter4/BaseQuickAdapter;", "view", "Landroid/view/View;", "position", "", "com.github.CymChad.brvah"}, k = 1, mv = {1, 9, 0}, xi = 48)
  public static final class ItemClickUtilsKt$addOnDebouncedChildClick$1 extends DebouncedClickListener<T> {
    final BaseQuickAdapter.OnItemChildClickListener<T> $block;
    
    ItemClickUtilsKt$addOnDebouncedChildClick$1(long param1Long, BaseQuickAdapter.OnItemChildClickListener<T> param1OnItemChildClickListener) {
      super(param1Long);
    }
    
    protected void onSingleClick(BaseQuickAdapter<T, ?> param1BaseQuickAdapter, View param1View, int param1Int) {
      Intrinsics.checkNotNullParameter(param1BaseQuickAdapter, "adapter");
      Intrinsics.checkNotNullParameter(param1View, "view");
      this.$block.onItemClick(param1BaseQuickAdapter, param1View, param1Int);
    }
  }
  
  @Metadata(d1 = {"\000#\n\000\n\002\030\002\n\000\n\002\020\002\n\000\n\002\030\002\n\000\n\002\030\002\n\000\n\002\020\b\n\000*\001\000\b\n\030\0002\b\022\004\022\0028\0000\001J*\020\002\032\0020\0032\020\020\004\032\f\022\004\022\0028\000\022\002\b\0030\0052\006\020\006\032\0020\0072\006\020\b\032\0020\tH\024¨\006\n"}, d2 = {"com/chad/library/adapter4/util/ItemClickUtilsKt$setOnDebouncedItemClick$1", "Lcom/chad/library/adapter4/util/DebouncedClickListener;", "onSingleClick", "", "adapter", "Lcom/chad/library/adapter4/BaseQuickAdapter;", "view", "Landroid/view/View;", "position", "", "com.github.CymChad.brvah"}, k = 1, mv = {1, 9, 0}, xi = 48)
  public static final class ItemClickUtilsKt$setOnDebouncedItemClick$1 extends DebouncedClickListener<T> {
    final BaseQuickAdapter.OnItemClickListener<T> $block;
    
    ItemClickUtilsKt$setOnDebouncedItemClick$1(long param1Long, BaseQuickAdapter.OnItemClickListener<T> param1OnItemClickListener) {
      super(param1Long);
    }
    
    protected void onSingleClick(BaseQuickAdapter<T, ?> param1BaseQuickAdapter, View param1View, int param1Int) {
      Intrinsics.checkNotNullParameter(param1BaseQuickAdapter, "adapter");
      Intrinsics.checkNotNullParameter(param1View, "view");
      this.$block.onClick(param1BaseQuickAdapter, param1View, param1Int);
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\chad\library\adapter\\util\ItemClickUtilsKt.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */