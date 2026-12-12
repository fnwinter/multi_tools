package com.chad.library.adapter4.dragswipe.listener;

import android.graphics.Canvas;
import androidx.recyclerview.widget.RecyclerView;

public interface OnItemSwipeListener {
  void onItemSwipeEnd(RecyclerView.ViewHolder paramViewHolder, int paramInt);
  
  void onItemSwipeMoving(Canvas paramCanvas, RecyclerView.ViewHolder paramViewHolder, float paramFloat1, float paramFloat2, boolean paramBoolean);
  
  void onItemSwipeStart(RecyclerView.ViewHolder paramViewHolder, int paramInt);
  
  void onItemSwiped(RecyclerView.ViewHolder paramViewHolder, int paramInt1, int paramInt2);
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\chad\library\adapter4\dragswipe\listener\OnItemSwipeListener.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */