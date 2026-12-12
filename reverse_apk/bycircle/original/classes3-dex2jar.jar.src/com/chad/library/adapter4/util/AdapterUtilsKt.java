package com.chad.library.adapter4.util;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import androidx.recyclerview.widget.RecyclerView;
import androidx.recyclerview.widget.StaggeredGridLayoutManager;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

@Metadata(d1 = {"\000\034\n\000\n\002\020\002\n\002\030\002\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\b\n\000\032\n\020\000\032\0020\001*\0020\002\032\024\020\003\032\0020\004*\0020\0052\b\b\001\020\006\032\0020\007¨\006\b"}, d2 = {"asStaggeredGridFullSpan", "", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "getItemView", "Landroid/view/View;", "Landroid/view/ViewGroup;", "layoutResId", "", "com.github.CymChad.brvah"}, k = 2, mv = {1, 9, 0}, xi = 48)
public final class AdapterUtilsKt {
  public static final void asStaggeredGridFullSpan(RecyclerView.ViewHolder paramViewHolder) {
    Intrinsics.checkNotNullParameter(paramViewHolder, "<this>");
    ViewGroup.LayoutParams layoutParams = paramViewHolder.itemView.getLayoutParams();
    if (layoutParams instanceof StaggeredGridLayoutManager.LayoutParams)
      ((StaggeredGridLayoutManager.LayoutParams)layoutParams).setFullSpan(true); 
  }
  
  public static final View getItemView(ViewGroup paramViewGroup, int paramInt) {
    Intrinsics.checkNotNullParameter(paramViewGroup, "<this>");
    View view = LayoutInflater.from(paramViewGroup.getContext()).inflate(paramInt, paramViewGroup, false);
    Intrinsics.checkNotNullExpressionValue(view, "inflate(...)");
    return view;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\chad\library\adapter\\util\AdapterUtilsKt.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */