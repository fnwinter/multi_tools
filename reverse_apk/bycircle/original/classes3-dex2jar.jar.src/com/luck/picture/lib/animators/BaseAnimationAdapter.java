package com.luck.picture.lib.animators;

import android.animation.Animator;
import android.animation.TimeInterpolator;
import android.view.View;
import android.view.ViewGroup;
import android.view.animation.Interpolator;
import android.view.animation.LinearInterpolator;
import androidx.recyclerview.widget.RecyclerView;

public abstract class BaseAnimationAdapter extends RecyclerView.Adapter<RecyclerView.ViewHolder> {
  private boolean isFirstOnly = true;
  
  private RecyclerView.Adapter<RecyclerView.ViewHolder> mAdapter;
  
  private int mDuration = 250;
  
  private Interpolator mInterpolator = (Interpolator)new LinearInterpolator();
  
  private int mLastPosition = -1;
  
  public BaseAnimationAdapter(RecyclerView.Adapter<RecyclerView.ViewHolder> paramAdapter) {
    this.mAdapter = paramAdapter;
  }
  
  protected abstract Animator[] getAnimators(View paramView);
  
  public int getItemCount() {
    return this.mAdapter.getItemCount();
  }
  
  public long getItemId(int paramInt) {
    return this.mAdapter.getItemId(paramInt);
  }
  
  public int getItemViewType(int paramInt) {
    return this.mAdapter.getItemViewType(paramInt);
  }
  
  public RecyclerView.Adapter<RecyclerView.ViewHolder> getWrappedAdapter() {
    return this.mAdapter;
  }
  
  public void onAttachedToRecyclerView(RecyclerView paramRecyclerView) {
    super.onAttachedToRecyclerView(paramRecyclerView);
    this.mAdapter.onAttachedToRecyclerView(paramRecyclerView);
  }
  
  public void onBindViewHolder(RecyclerView.ViewHolder paramViewHolder, int paramInt) {
    Animator animator;
    this.mAdapter.onBindViewHolder(paramViewHolder, paramInt);
    int i = paramViewHolder.getAdapterPosition();
    if (!this.isFirstOnly || i > this.mLastPosition) {
      Animator[] arrayOfAnimator = getAnimators(paramViewHolder.itemView);
      int j = arrayOfAnimator.length;
      for (paramInt = 0; paramInt < j; paramInt++) {
        animator = arrayOfAnimator[paramInt];
        animator.setDuration(this.mDuration).start();
        animator.setInterpolator((TimeInterpolator)this.mInterpolator);
      } 
      this.mLastPosition = i;
      return;
    } 
    ViewHelper.clear(((RecyclerView.ViewHolder)animator).itemView);
  }
  
  public RecyclerView.ViewHolder onCreateViewHolder(ViewGroup paramViewGroup, int paramInt) {
    return this.mAdapter.onCreateViewHolder(paramViewGroup, paramInt);
  }
  
  public void onDetachedFromRecyclerView(RecyclerView paramRecyclerView) {
    super.onDetachedFromRecyclerView(paramRecyclerView);
    this.mAdapter.onDetachedFromRecyclerView(paramRecyclerView);
  }
  
  public void onViewAttachedToWindow(RecyclerView.ViewHolder paramViewHolder) {
    super.onViewAttachedToWindow(paramViewHolder);
    this.mAdapter.onViewAttachedToWindow(paramViewHolder);
  }
  
  public void onViewDetachedFromWindow(RecyclerView.ViewHolder paramViewHolder) {
    super.onViewDetachedFromWindow(paramViewHolder);
    this.mAdapter.onViewDetachedFromWindow(paramViewHolder);
  }
  
  public void onViewRecycled(RecyclerView.ViewHolder paramViewHolder) {
    this.mAdapter.onViewRecycled(paramViewHolder);
    super.onViewRecycled(paramViewHolder);
  }
  
  public void registerAdapterDataObserver(RecyclerView.AdapterDataObserver paramAdapterDataObserver) {
    super.registerAdapterDataObserver(paramAdapterDataObserver);
    this.mAdapter.registerAdapterDataObserver(paramAdapterDataObserver);
  }
  
  public void setDuration(int paramInt) {
    this.mDuration = paramInt;
  }
  
  public void setFirstOnly(boolean paramBoolean) {
    this.isFirstOnly = paramBoolean;
  }
  
  public void setInterpolator(Interpolator paramInterpolator) {
    this.mInterpolator = paramInterpolator;
  }
  
  public void setStartPosition(int paramInt) {
    this.mLastPosition = paramInt;
  }
  
  public void unregisterAdapterDataObserver(RecyclerView.AdapterDataObserver paramAdapterDataObserver) {
    super.unregisterAdapterDataObserver(paramAdapterDataObserver);
    this.mAdapter.unregisterAdapterDataObserver(paramAdapterDataObserver);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\luck\picture\lib\animators\BaseAnimationAdapter.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */