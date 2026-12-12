package com.youth.banner.holder;

import android.view.ViewGroup;

public interface IViewHolder<T, VH> {
  void onBindView(VH paramVH, T paramT, int paramInt1, int paramInt2);
  
  VH onCreateHolder(ViewGroup paramViewGroup, int paramInt);
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\youth\banner\holder\IViewHolder.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */