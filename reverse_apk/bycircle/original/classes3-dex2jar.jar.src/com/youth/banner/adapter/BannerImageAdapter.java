package com.youth.banner.adapter;

import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import com.youth.banner.holder.BannerImageHolder;
import java.util.List;

public abstract class BannerImageAdapter<T> extends BannerAdapter<T, BannerImageHolder> {
  public BannerImageAdapter(List<T> paramList) {
    super(paramList);
  }
  
  public BannerImageHolder onCreateHolder(ViewGroup paramViewGroup, int paramInt) {
    ImageView imageView = new ImageView(paramViewGroup.getContext());
    imageView.setLayoutParams(new ViewGroup.LayoutParams(-1, -1));
    imageView.setScaleType(ImageView.ScaleType.CENTER_CROP);
    return new BannerImageHolder((View)imageView);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\youth\banner\adapter\BannerImageAdapter.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */