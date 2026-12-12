package com.chad.library.adapter4.util;

import android.view.View;
import com.chad.library.adapter4.BaseQuickAdapter;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

@Metadata(d1 = {"\0006\n\002\030\002\n\000\n\002\020\000\n\002\030\002\n\002\030\002\n\000\n\002\020\t\n\002\b\003\n\002\020\002\n\000\n\002\030\002\n\000\n\002\030\002\n\000\n\002\020\b\n\002\b\003\b\"\030\000*\b\b\000\020\001*\0020\0022\b\022\004\022\002H\0010\0032\b\022\004\022\002H\0010\004B\r\022\006\020\005\032\0020\006¢\006\002\020\007J*\020\t\032\0020\n2\020\020\013\032\f\022\004\022\0028\000\022\002\b\0030\f2\006\020\r\032\0020\0162\006\020\017\032\0020\020H\026J*\020\021\032\0020\n2\020\020\013\032\f\022\004\022\0028\000\022\002\b\0030\f2\006\020\r\032\0020\0162\006\020\017\032\0020\020H\026J*\020\022\032\0020\n2\020\020\013\032\f\022\004\022\0028\000\022\002\b\0030\f2\006\020\r\032\0020\0162\006\020\017\032\0020\020H$R\016\020\005\032\0020\006X\004¢\006\002\n\000R\016\020\b\032\0020\006X\016¢\006\002\n\000¨\006\023"}, d2 = {"Lcom/chad/library/adapter4/util/DebouncedClickListener;", "T", "", "Lcom/chad/library/adapter4/BaseQuickAdapter$OnItemClickListener;", "Lcom/chad/library/adapter4/BaseQuickAdapter$OnItemChildClickListener;", "interval", "", "(J)V", "mLastClickTime", "onClick", "", "adapter", "Lcom/chad/library/adapter4/BaseQuickAdapter;", "view", "Landroid/view/View;", "position", "", "onItemClick", "onSingleClick", "com.github.CymChad.brvah"}, k = 1, mv = {1, 9, 0}, xi = 48)
abstract class DebouncedClickListener<T> implements BaseQuickAdapter.OnItemClickListener<T>, BaseQuickAdapter.OnItemChildClickListener<T> {
  private final long interval;
  
  private long mLastClickTime;
  
  public DebouncedClickListener(long paramLong) {
    this.interval = paramLong;
  }
  
  public void onClick(BaseQuickAdapter<T, ?> paramBaseQuickAdapter, View paramView, int paramInt) {
    Intrinsics.checkNotNullParameter(paramBaseQuickAdapter, "adapter");
    Intrinsics.checkNotNullParameter(paramView, "view");
    long l1 = System.currentTimeMillis();
    long l2 = l1 - this.mLastClickTime;
    if (l2 >= this.interval || l2 < 0L) {
      this.mLastClickTime = l1;
      onSingleClick(paramBaseQuickAdapter, paramView, paramInt);
    } 
  }
  
  public void onItemClick(BaseQuickAdapter<T, ?> paramBaseQuickAdapter, View paramView, int paramInt) {
    Intrinsics.checkNotNullParameter(paramBaseQuickAdapter, "adapter");
    Intrinsics.checkNotNullParameter(paramView, "view");
    long l2 = System.currentTimeMillis();
    long l1 = l2 - this.mLastClickTime;
    if (l1 >= this.interval || l1 < 0L) {
      this.mLastClickTime = l2;
      onSingleClick(paramBaseQuickAdapter, paramView, paramInt);
    } 
  }
  
  protected abstract void onSingleClick(BaseQuickAdapter<T, ?> paramBaseQuickAdapter, View paramView, int paramInt);
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\chad\library\adapter\\util\DebouncedClickListener.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */