package com.luck.picture.lib.adapter.holder;

import android.content.Context;
import android.graphics.ColorFilter;
import android.text.TextUtils;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.RelativeLayout;
import androidx.recyclerview.widget.RecyclerView;
import com.luck.picture.lib.R;
import com.luck.picture.lib.config.InjectResourceSource;
import com.luck.picture.lib.config.PictureMimeType;
import com.luck.picture.lib.config.SelectorConfig;
import com.luck.picture.lib.entity.LocalMedia;
import com.luck.picture.lib.style.SelectMainStyle;
import com.luck.picture.lib.utils.StyleUtils;
import java.util.ArrayList;
import java.util.List;

public class PreviewGalleryAdapter extends RecyclerView.Adapter<PreviewGalleryAdapter.ViewHolder> {
  private final boolean isBottomPreview;
  
  private OnItemClickListener listener;
  
  private final List<LocalMedia> mData;
  
  private OnItemLongClickListener mItemLongClickListener;
  
  private final SelectorConfig selectorConfig;
  
  public PreviewGalleryAdapter(SelectorConfig paramSelectorConfig, boolean paramBoolean) {
    this.selectorConfig = paramSelectorConfig;
    this.isBottomPreview = paramBoolean;
    this.mData = new ArrayList<>(paramSelectorConfig.getSelectedResult());
    for (byte b = 0; b < this.mData.size(); b++) {
      LocalMedia localMedia = this.mData.get(b);
      localMedia.setGalleryEnabledMask(false);
      localMedia.setChecked(false);
    } 
  }
  
  private int getCurrentPosition(LocalMedia paramLocalMedia) {
    for (byte b = 0; b < this.mData.size(); b++) {
      LocalMedia localMedia = this.mData.get(b);
      if (TextUtils.equals(localMedia.getPath(), paramLocalMedia.getPath()) || localMedia.getId() == paramLocalMedia.getId())
        return b; 
    } 
    return -1;
  }
  
  public void addGalleryData(LocalMedia paramLocalMedia) {
    int i = getLastCheckPosition();
    if (i != -1) {
      ((LocalMedia)this.mData.get(i)).setChecked(false);
      notifyItemChanged(i);
    } 
    if (this.isBottomPreview && this.mData.contains(paramLocalMedia)) {
      i = getCurrentPosition(paramLocalMedia);
      paramLocalMedia = this.mData.get(i);
      paramLocalMedia.setGalleryEnabledMask(false);
      paramLocalMedia.setChecked(true);
      notifyItemChanged(i);
    } else {
      paramLocalMedia.setChecked(true);
      this.mData.add(paramLocalMedia);
      notifyItemChanged(this.mData.size() - 1);
    } 
  }
  
  public void clear() {
    this.mData.clear();
  }
  
  public List<LocalMedia> getData() {
    return this.mData;
  }
  
  public int getItemCount() {
    return this.mData.size();
  }
  
  public int getLastCheckPosition() {
    for (byte b = 0; b < this.mData.size(); b++) {
      if (((LocalMedia)this.mData.get(b)).isChecked())
        return b; 
    } 
    return -1;
  }
  
  public void isSelectMedia(LocalMedia paramLocalMedia) {
    int i = getLastCheckPosition();
    if (i != -1) {
      ((LocalMedia)this.mData.get(i)).setChecked(false);
      notifyItemChanged(i);
    } 
    i = getCurrentPosition(paramLocalMedia);
    if (i != -1) {
      ((LocalMedia)this.mData.get(i)).setChecked(true);
      notifyItemChanged(i);
    } 
  }
  
  public void onBindViewHolder(final ViewHolder holder, int paramInt) {
    final LocalMedia item = this.mData.get(paramInt);
    Context context = holder.itemView.getContext();
    if (localMedia.isGalleryEnabledMask()) {
      paramInt = R.color.ps_color_half_white;
    } else {
      paramInt = R.color.ps_color_transparent;
    } 
    ColorFilter colorFilter = StyleUtils.getColorFilter(context, paramInt);
    boolean bool = localMedia.isChecked();
    byte b = 8;
    if (bool && localMedia.isGalleryEnabledMask()) {
      holder.viewBorder.setVisibility(0);
    } else {
      View view = holder.viewBorder;
      if (localMedia.isChecked()) {
        paramInt = 0;
      } else {
        paramInt = 8;
      } 
      view.setVisibility(paramInt);
    } 
    String str = localMedia.getPath();
    if (localMedia.isEditorImage() && !TextUtils.isEmpty(localMedia.getCutPath())) {
      str = localMedia.getCutPath();
      holder.ivEditor.setVisibility(0);
    } else {
      holder.ivEditor.setVisibility(8);
    } 
    holder.ivImage.setColorFilter(colorFilter);
    if (this.selectorConfig.imageEngine != null)
      this.selectorConfig.imageEngine.loadGridImage(holder.itemView.getContext(), str, holder.ivImage); 
    ImageView imageView = holder.ivPlay;
    paramInt = b;
    if (PictureMimeType.isHasVideo(localMedia.getMimeType()))
      paramInt = 0; 
    imageView.setVisibility(paramInt);
    holder.itemView.setOnClickListener(new View.OnClickListener() {
          final PreviewGalleryAdapter this$0;
          
          final PreviewGalleryAdapter.ViewHolder val$holder;
          
          final LocalMedia val$item;
          
          public void onClick(View param1View) {
            if (PreviewGalleryAdapter.this.listener != null)
              PreviewGalleryAdapter.this.listener.onItemClick(holder.getAbsoluteAdapterPosition(), item, param1View); 
          }
        });
    holder.itemView.setOnLongClickListener(new View.OnLongClickListener() {
          final PreviewGalleryAdapter this$0;
          
          final PreviewGalleryAdapter.ViewHolder val$holder;
          
          public boolean onLongClick(View param1View) {
            if (PreviewGalleryAdapter.this.mItemLongClickListener != null) {
              int i = holder.getAbsoluteAdapterPosition();
              PreviewGalleryAdapter.this.mItemLongClickListener.onItemLongClick(holder, i, param1View);
            } 
            return true;
          }
        });
  }
  
  public ViewHolder onCreateViewHolder(ViewGroup paramViewGroup, int paramInt) {
    paramInt = InjectResourceSource.getLayoutResource(paramViewGroup.getContext(), 9, this.selectorConfig);
    LayoutInflater layoutInflater = LayoutInflater.from(paramViewGroup.getContext());
    if (paramInt == 0)
      paramInt = R.layout.ps_preview_gallery_item; 
    return new ViewHolder(layoutInflater.inflate(paramInt, paramViewGroup, false));
  }
  
  public void removeGalleryData(LocalMedia paramLocalMedia) {
    int i = getCurrentPosition(paramLocalMedia);
    if (i != -1)
      if (this.isBottomPreview) {
        ((LocalMedia)this.mData.get(i)).setGalleryEnabledMask(true);
        notifyItemChanged(i);
      } else {
        this.mData.remove(i);
        notifyItemRemoved(i);
      }  
  }
  
  public void setItemClickListener(OnItemClickListener paramOnItemClickListener) {
    this.listener = paramOnItemClickListener;
  }
  
  public void setItemLongClickListener(OnItemLongClickListener paramOnItemLongClickListener) {
    this.mItemLongClickListener = paramOnItemLongClickListener;
  }
  
  public static interface OnItemClickListener {
    void onItemClick(int param1Int, LocalMedia param1LocalMedia, View param1View);
  }
  
  public static interface OnItemLongClickListener {
    void onItemLongClick(RecyclerView.ViewHolder param1ViewHolder, int param1Int, View param1View);
  }
  
  public class ViewHolder extends RecyclerView.ViewHolder {
    ImageView ivEditor;
    
    ImageView ivImage;
    
    ImageView ivPlay;
    
    final PreviewGalleryAdapter this$0;
    
    View viewBorder;
    
    public ViewHolder(View param1View) {
      super(param1View);
      this.ivImage = (ImageView)param1View.findViewById(R.id.ivImage);
      this.ivPlay = (ImageView)param1View.findViewById(R.id.ivPlay);
      this.ivEditor = (ImageView)param1View.findViewById(R.id.ivEditor);
      this.viewBorder = param1View.findViewById(R.id.viewBorder);
      SelectMainStyle selectMainStyle = PreviewGalleryAdapter.this.selectorConfig.selectorStyle.getSelectMainStyle();
      if (StyleUtils.checkStyleValidity(selectMainStyle.getAdapterImageEditorResources()))
        this.ivEditor.setImageResource(selectMainStyle.getAdapterImageEditorResources()); 
      if (StyleUtils.checkStyleValidity(selectMainStyle.getAdapterPreviewGalleryFrameResource()))
        this.viewBorder.setBackgroundResource(selectMainStyle.getAdapterPreviewGalleryFrameResource()); 
      int i = selectMainStyle.getAdapterPreviewGalleryItemSize();
      if (StyleUtils.checkSizeValidity(i))
        param1View.setLayoutParams((ViewGroup.LayoutParams)new RelativeLayout.LayoutParams(i, i)); 
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\luck\picture\lib\adapter\holder\PreviewGalleryAdapter.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */