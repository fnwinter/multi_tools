package com.luck.picture.lib.adapter;

import android.view.ViewGroup;
import android.widget.ImageView;
import androidx.recyclerview.widget.RecyclerView;
import com.luck.picture.lib.R;
import com.luck.picture.lib.adapter.holder.BasePreviewHolder;
import com.luck.picture.lib.adapter.holder.PreviewVideoHolder;
import com.luck.picture.lib.config.InjectResourceSource;
import com.luck.picture.lib.config.PictureMimeType;
import com.luck.picture.lib.config.SelectorConfig;
import com.luck.picture.lib.config.SelectorProviders;
import com.luck.picture.lib.entity.LocalMedia;
import java.util.LinkedHashMap;
import java.util.List;

public class PicturePreviewAdapter extends RecyclerView.Adapter<BasePreviewHolder> {
  private List<LocalMedia> mData;
  
  private final LinkedHashMap<Integer, BasePreviewHolder> mHolderCache = new LinkedHashMap<>();
  
  private BasePreviewHolder.OnPreviewEventListener onPreviewEventListener;
  
  private final SelectorConfig selectorConfig;
  
  public PicturePreviewAdapter() {
    this(SelectorProviders.getInstance().getSelectorConfig());
  }
  
  public PicturePreviewAdapter(SelectorConfig paramSelectorConfig) {
    this.selectorConfig = paramSelectorConfig;
  }
  
  public void destroy() {
    for (Integer integer : this.mHolderCache.keySet()) {
      BasePreviewHolder basePreviewHolder = this.mHolderCache.get(integer);
      if (basePreviewHolder != null)
        basePreviewHolder.release(); 
    } 
  }
  
  public BasePreviewHolder getCurrentHolder(int paramInt) {
    return this.mHolderCache.get(Integer.valueOf(paramInt));
  }
  
  public LocalMedia getItem(int paramInt) {
    return (paramInt > this.mData.size()) ? null : this.mData.get(paramInt);
  }
  
  public int getItemCount() {
    boolean bool;
    List<LocalMedia> list = this.mData;
    if (list != null) {
      bool = list.size();
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public int getItemViewType(int paramInt) {
    return PictureMimeType.isHasVideo(((LocalMedia)this.mData.get(paramInt)).getMimeType()) ? 2 : (PictureMimeType.isHasAudio(((LocalMedia)this.mData.get(paramInt)).getMimeType()) ? 3 : 1);
  }
  
  public boolean isPlaying(int paramInt) {
    boolean bool;
    BasePreviewHolder basePreviewHolder = getCurrentHolder(paramInt);
    if (basePreviewHolder != null && basePreviewHolder.isPlaying()) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public void onBindViewHolder(BasePreviewHolder paramBasePreviewHolder, int paramInt) {
    paramBasePreviewHolder.setOnPreviewEventListener(this.onPreviewEventListener);
    LocalMedia localMedia = getItem(paramInt);
    this.mHolderCache.put(Integer.valueOf(paramInt), paramBasePreviewHolder);
    paramBasePreviewHolder.bindData(localMedia, paramInt);
  }
  
  public BasePreviewHolder onCreateViewHolder(ViewGroup paramViewGroup, int paramInt) {
    if (paramInt == 2) {
      int j = InjectResourceSource.getLayoutResource(paramViewGroup.getContext(), 8, this.selectorConfig);
      if (j == 0)
        j = R.layout.ps_preview_video; 
      return BasePreviewHolder.generate(paramViewGroup, paramInt, j);
    } 
    if (paramInt == 3) {
      int j = InjectResourceSource.getLayoutResource(paramViewGroup.getContext(), 10, this.selectorConfig);
      if (j == 0)
        j = R.layout.ps_preview_audio; 
      return BasePreviewHolder.generate(paramViewGroup, paramInt, j);
    } 
    int i = InjectResourceSource.getLayoutResource(paramViewGroup.getContext(), 7, this.selectorConfig);
    if (i == 0)
      i = R.layout.ps_preview_image; 
    return BasePreviewHolder.generate(paramViewGroup, paramInt, i);
  }
  
  public void onViewAttachedToWindow(BasePreviewHolder paramBasePreviewHolder) {
    super.onViewAttachedToWindow((RecyclerView.ViewHolder)paramBasePreviewHolder);
    paramBasePreviewHolder.onViewAttachedToWindow();
  }
  
  public void onViewDetachedFromWindow(BasePreviewHolder paramBasePreviewHolder) {
    super.onViewDetachedFromWindow((RecyclerView.ViewHolder)paramBasePreviewHolder);
    paramBasePreviewHolder.onViewDetachedFromWindow();
  }
  
  public void setCoverScaleType(int paramInt) {
    BasePreviewHolder basePreviewHolder = getCurrentHolder(paramInt);
    if (basePreviewHolder != null) {
      LocalMedia localMedia = getItem(paramInt);
      if (localMedia.getWidth() == 0 && localMedia.getHeight() == 0) {
        basePreviewHolder.coverImageView.setScaleType(ImageView.ScaleType.FIT_CENTER);
      } else {
        basePreviewHolder.coverImageView.setScaleType(ImageView.ScaleType.CENTER_CROP);
      } 
    } 
  }
  
  public void setData(List<LocalMedia> paramList) {
    this.mData = paramList;
  }
  
  public void setOnPreviewEventListener(BasePreviewHolder.OnPreviewEventListener paramOnPreviewEventListener) {
    this.onPreviewEventListener = paramOnPreviewEventListener;
  }
  
  public void setVideoPlayButtonUI(int paramInt) {
    BasePreviewHolder basePreviewHolder = getCurrentHolder(paramInt);
    if (basePreviewHolder instanceof PreviewVideoHolder) {
      PreviewVideoHolder previewVideoHolder = (PreviewVideoHolder)basePreviewHolder;
      if (!previewVideoHolder.isPlaying())
        previewVideoHolder.ivPlayButton.setVisibility(0); 
    } 
  }
  
  public void startAutoVideoPlay(int paramInt) {
    BasePreviewHolder basePreviewHolder = getCurrentHolder(paramInt);
    if (basePreviewHolder instanceof PreviewVideoHolder)
      ((PreviewVideoHolder)basePreviewHolder).startPlay(); 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\luck\picture\lib\adapter\PicturePreviewAdapter.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */