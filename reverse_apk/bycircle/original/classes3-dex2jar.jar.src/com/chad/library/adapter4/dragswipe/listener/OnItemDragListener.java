package com.chad.library.adapter4.dragswipe.listener;

import androidx.recyclerview.widget.RecyclerView;

public interface OnItemDragListener {
  void onItemDragEnd(RecyclerView.ViewHolder paramViewHolder, int paramInt);
  
  void onItemDragMoving(RecyclerView.ViewHolder paramViewHolder1, int paramInt1, RecyclerView.ViewHolder paramViewHolder2, int paramInt2);
  
  void onItemDragStart(RecyclerView.ViewHolder paramViewHolder, int paramInt);
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\chad\library\adapter4\dragswipe\listener\OnItemDragListener.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */