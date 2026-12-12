package com.chad.library.adapter4.layoutmanager;

import android.content.Context;
import android.util.AttributeSet;
import android.util.Pair;
import androidx.recyclerview.widget.ConcatAdapter;
import androidx.recyclerview.widget.GridLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import com.chad.library.adapter4.BaseQuickAdapter;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

@Metadata(d1 = {"\000R\n\002\030\002\n\002\030\002\n\000\n\002\030\002\n\000\n\002\030\002\n\000\n\002\020\b\n\002\b\006\n\002\020\013\n\002\b\002\n\002\030\002\n\000\n\002\030\002\n\000\n\002\020\002\n\002\b\004\n\002\030\002\n\002\b\002\n\002\030\002\n\002\b\002\n\002\030\002\n\002\b\002\b\026\030\0002\0020\001:\001!B)\b\026\022\006\020\002\032\0020\003\022\b\020\004\032\004\030\0010\005\022\006\020\006\032\0020\007\022\006\020\b\032\0020\007¢\006\002\020\tB\027\b\026\022\006\020\002\032\0020\003\022\006\020\n\032\0020\007¢\006\002\020\013B'\b\026\022\006\020\002\032\0020\003\022\006\020\n\032\0020\007\022\006\020\f\032\0020\007\022\006\020\r\032\0020\016¢\006\002\020\017J$\020\024\032\0020\0252\f\020\026\032\b\022\002\b\003\030\0010\0212\f\020\027\032\b\022\002\b\003\030\0010\021H\027J\022\020\030\032\0020\0252\b\020\031\032\004\030\0010\032H\026J \020\033\032\0020\0252\b\020\031\032\004\030\0010\0322\f\020\034\032\b\030\0010\035R\0020\032H\026J\022\020\036\032\0020\0252\b\020\037\032\004\030\0010 H\026R\024\020\020\032\b\022\002\b\003\030\0010\021X\016¢\006\002\n\000R\022\020\022\032\0060\023R\0020\000X\004¢\006\002\n\000¨\006\""}, d2 = {"Lcom/chad/library/adapter4/layoutmanager/QuickGridLayoutManager;", "Landroidx/recyclerview/widget/GridLayoutManager;", "context", "Landroid/content/Context;", "attrs", "Landroid/util/AttributeSet;", "defStyleAttr", "", "defStyleRes", "(Landroid/content/Context;Landroid/util/AttributeSet;II)V", "spanCount", "(Landroid/content/Context;I)V", "orientation", "reverseLayout", "", "(Landroid/content/Context;IIZ)V", "adapter", "Landroidx/recyclerview/widget/RecyclerView$Adapter;", "fullSpanSizeLookup", "Lcom/chad/library/adapter4/layoutmanager/QuickGridLayoutManager$FullSpanSizeLookup;", "onAdapterChanged", "", "oldAdapter", "newAdapter", "onAttachedToWindow", "view", "Landroidx/recyclerview/widget/RecyclerView;", "onDetachedFromWindow", "recycler", "Landroidx/recyclerview/widget/RecyclerView$Recycler;", "setSpanSizeLookup", "spanSizeLookup", "Landroidx/recyclerview/widget/GridLayoutManager$SpanSizeLookup;", "FullSpanSizeLookup", "com.github.CymChad.brvah"}, k = 1, mv = {1, 9, 0}, xi = 48)
public class QuickGridLayoutManager extends GridLayoutManager {
  private RecyclerView.Adapter<?> adapter;
  
  private final FullSpanSizeLookup fullSpanSizeLookup;
  
  public QuickGridLayoutManager(Context paramContext, int paramInt) {
    super(paramContext, paramInt);
    FullSpanSizeLookup fullSpanSizeLookup = new FullSpanSizeLookup();
    this.fullSpanSizeLookup = fullSpanSizeLookup;
    fullSpanSizeLookup.setOriginalSpanSizeLookup(getSpanSizeLookup());
    super.setSpanSizeLookup(fullSpanSizeLookup);
  }
  
  public QuickGridLayoutManager(Context paramContext, int paramInt1, int paramInt2, boolean paramBoolean) {
    super(paramContext, paramInt1, paramInt2, paramBoolean);
    FullSpanSizeLookup fullSpanSizeLookup = new FullSpanSizeLookup();
    this.fullSpanSizeLookup = fullSpanSizeLookup;
    fullSpanSizeLookup.setOriginalSpanSizeLookup(getSpanSizeLookup());
    super.setSpanSizeLookup(fullSpanSizeLookup);
  }
  
  public QuickGridLayoutManager(Context paramContext, AttributeSet paramAttributeSet, int paramInt1, int paramInt2) {
    super(paramContext, paramAttributeSet, paramInt1, paramInt2);
    FullSpanSizeLookup fullSpanSizeLookup = new FullSpanSizeLookup();
    this.fullSpanSizeLookup = fullSpanSizeLookup;
    fullSpanSizeLookup.setOriginalSpanSizeLookup(getSpanSizeLookup());
    super.setSpanSizeLookup(fullSpanSizeLookup);
  }
  
  public void onAdapterChanged(RecyclerView.Adapter<?> paramAdapter1, RecyclerView.Adapter<?> paramAdapter2) {
    this.adapter = paramAdapter2;
  }
  
  public void onAttachedToWindow(RecyclerView paramRecyclerView) {
    super.onAttachedToWindow(paramRecyclerView);
    if (paramRecyclerView != null) {
      RecyclerView.Adapter adapter = paramRecyclerView.getAdapter();
    } else {
      paramRecyclerView = null;
    } 
    this.adapter = (RecyclerView.Adapter<?>)paramRecyclerView;
  }
  
  public void onDetachedFromWindow(RecyclerView paramRecyclerView, RecyclerView.Recycler paramRecycler) {
    super.onDetachedFromWindow(paramRecyclerView, paramRecycler);
    this.adapter = null;
  }
  
  public void setSpanSizeLookup(GridLayoutManager.SpanSizeLookup paramSpanSizeLookup) {
    this.fullSpanSizeLookup.setOriginalSpanSizeLookup(paramSpanSizeLookup);
  }
  
  @Metadata(d1 = {"\000\024\n\002\030\002\n\002\030\002\n\002\b\007\n\002\020\b\n\002\b\002\b\004\030\0002\0020\001B\005¢\006\002\020\002J\020\020\b\032\0020\t2\006\020\n\032\0020\tH\026R\034\020\003\032\004\030\0010\001X\016¢\006\016\n\000\032\004\b\004\020\005\"\004\b\006\020\007¨\006\013"}, d2 = {"Lcom/chad/library/adapter4/layoutmanager/QuickGridLayoutManager$FullSpanSizeLookup;", "Landroidx/recyclerview/widget/GridLayoutManager$SpanSizeLookup;", "(Lcom/chad/library/adapter4/layoutmanager/QuickGridLayoutManager;)V", "originalSpanSizeLookup", "getOriginalSpanSizeLookup", "()Landroidx/recyclerview/widget/GridLayoutManager$SpanSizeLookup;", "setOriginalSpanSizeLookup", "(Landroidx/recyclerview/widget/GridLayoutManager$SpanSizeLookup;)V", "getSpanSize", "", "position", "com.github.CymChad.brvah"}, k = 1, mv = {1, 9, 0}, xi = 48)
  private final class FullSpanSizeLookup extends GridLayoutManager.SpanSizeLookup {
    private GridLayoutManager.SpanSizeLookup originalSpanSizeLookup;
    
    final QuickGridLayoutManager this$0;
    
    public final GridLayoutManager.SpanSizeLookup getOriginalSpanSizeLookup() {
      return this.originalSpanSizeLookup;
    }
    
    public int getSpanSize(int param1Int) {
      GridLayoutManager.SpanSizeLookup spanSizeLookup;
      RecyclerView.Adapter adapter = QuickGridLayoutManager.this.adapter;
      int j = 1;
      int i = 1;
      if (adapter == null)
        return 1; 
      if (adapter instanceof ConcatAdapter) {
        Pair pair = ((ConcatAdapter)adapter).getWrappedAdapterAndPosition(param1Int);
        Intrinsics.checkNotNullExpressionValue(pair, "getWrappedAdapterAndPosition(...)");
        adapter = (RecyclerView.Adapter)pair.first;
        if (adapter instanceof com.chad.library.adapter4.fullspan.FullSpanAdapterType) {
          i = QuickGridLayoutManager.this.getSpanCount();
        } else if (adapter instanceof BaseQuickAdapter) {
          Object object = pair.second;
          Intrinsics.checkNotNullExpressionValue(object, "second");
          j = adapter.getItemViewType(((Number)object).intValue());
          if (((BaseQuickAdapter)adapter).isFullSpanItem(j)) {
            i = QuickGridLayoutManager.this.getSpanCount();
          } else {
            spanSizeLookup = this.originalSpanSizeLookup;
            if (spanSizeLookup != null)
              i = spanSizeLookup.getSpanSize(param1Int); 
          } 
        } else {
          spanSizeLookup = this.originalSpanSizeLookup;
          if (spanSizeLookup != null)
            i = spanSizeLookup.getSpanSize(param1Int); 
        } 
        return i;
      } 
      if (spanSizeLookup instanceof com.chad.library.adapter4.fullspan.FullSpanAdapterType) {
        i = QuickGridLayoutManager.this.getSpanCount();
      } else if (spanSizeLookup instanceof BaseQuickAdapter) {
        i = spanSizeLookup.getItemViewType(param1Int);
        if (((BaseQuickAdapter)spanSizeLookup).isFullSpanItem(i)) {
          i = QuickGridLayoutManager.this.getSpanCount();
        } else {
          spanSizeLookup = this.originalSpanSizeLookup;
          i = j;
          if (spanSizeLookup != null)
            i = spanSizeLookup.getSpanSize(param1Int); 
        } 
      } else {
        spanSizeLookup = this.originalSpanSizeLookup;
        i = j;
        if (spanSizeLookup != null)
          i = spanSizeLookup.getSpanSize(param1Int); 
      } 
      return i;
    }
    
    public final void setOriginalSpanSizeLookup(GridLayoutManager.SpanSizeLookup param1SpanSizeLookup) {
      this.originalSpanSizeLookup = param1SpanSizeLookup;
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\chad\library\adapter4\layoutmanager\QuickGridLayoutManager.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */