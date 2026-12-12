package com.youth.banner.adapter;

import android.view.View;
import android.view.ViewGroup;
import androidx.recyclerview.widget.RecyclerView;
import com.youth.banner.R;
import com.youth.banner.holder.IViewHolder;
import com.youth.banner.listener.OnBannerListener;
import com.youth.banner.util.BannerUtils;
import java.util.ArrayList;
import java.util.List;

public abstract class BannerAdapter<T, VH extends RecyclerView.ViewHolder> extends RecyclerView.Adapter<VH> implements IViewHolder<T, VH> {
  protected List<T> mDatas = new ArrayList<>();
  
  private int mIncreaseCount = 2;
  
  private OnBannerListener<T> mOnBannerListener;
  
  private VH mViewHolder;
  
  public BannerAdapter(List<T> paramList) {
    setDatas(paramList);
  }
  
  public T getData(int paramInt) {
    return (paramInt > this.mDatas.size() - 1) ? null : this.mDatas.get(paramInt);
  }
  
  public int getItemCount() {
    int i;
    if (getRealCount() > 1) {
      i = getRealCount() + this.mIncreaseCount;
    } else {
      i = getRealCount();
    } 
    return i;
  }
  
  public int getRealCount() {
    int i;
    List<T> list = this.mDatas;
    if (list == null) {
      i = 0;
    } else {
      i = list.size();
    } 
    return i;
  }
  
  public T getRealData(int paramInt) {
    paramInt = getRealPosition(paramInt);
    return (paramInt > this.mDatas.size() - 1) ? null : this.mDatas.get(paramInt);
  }
  
  public int getRealPosition(int paramInt) {
    boolean bool;
    if (this.mIncreaseCount == 2) {
      bool = true;
    } else {
      bool = false;
    } 
    return BannerUtils.getRealPosition(bool, paramInt, getRealCount());
  }
  
  public VH getViewHolder() {
    return this.mViewHolder;
  }
  
  public final void onBindViewHolder(VH paramVH, int paramInt) {
    this.mViewHolder = paramVH;
    paramInt = getRealPosition(paramInt);
    T t = this.mDatas.get(paramInt);
    ((RecyclerView.ViewHolder)paramVH).itemView.setTag(R.id.banner_data_key, t);
    ((RecyclerView.ViewHolder)paramVH).itemView.setTag(R.id.banner_pos_key, Integer.valueOf(paramInt));
    onBindView(paramVH, this.mDatas.get(paramInt), paramInt, getRealCount());
    if (this.mOnBannerListener != null)
      ((RecyclerView.ViewHolder)paramVH).itemView.setOnClickListener(new BannerAdapter$$ExternalSyntheticLambda1(this, t, paramInt)); 
  }
  
  public VH onCreateViewHolder(ViewGroup paramViewGroup, int paramInt) {
    RecyclerView.ViewHolder viewHolder = (RecyclerView.ViewHolder)onCreateHolder(paramViewGroup, paramInt);
    viewHolder.itemView.setOnClickListener(new BannerAdapter$$ExternalSyntheticLambda0(this, viewHolder));
    return (VH)viewHolder;
  }
  
  public void setDatas(List<T> paramList) {
    List<T> list = paramList;
    if (paramList == null)
      list = new ArrayList<>(); 
    this.mDatas.clear();
    this.mDatas.addAll(list);
    notifyDataSetChanged();
  }
  
  public void setIncreaseCount(int paramInt) {
    this.mIncreaseCount = paramInt;
  }
  
  public void setOnBannerListener(OnBannerListener<T> paramOnBannerListener) {
    this.mOnBannerListener = paramOnBannerListener;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\youth\banner\adapter\BannerAdapter.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */