package com.luck.picture.lib.adapter;

import android.content.Context;
import android.view.View;
import android.view.ViewGroup;
import androidx.recyclerview.widget.RecyclerView;
import com.luck.picture.lib.R;
import com.luck.picture.lib.adapter.holder.BaseRecyclerMediaHolder;
import com.luck.picture.lib.config.InjectResourceSource;
import com.luck.picture.lib.config.PictureMimeType;
import com.luck.picture.lib.config.SelectorConfig;
import com.luck.picture.lib.entity.LocalMedia;
import java.util.ArrayList;

public class PictureImageGridAdapter extends RecyclerView.Adapter<BaseRecyclerMediaHolder> {
  public static final int ADAPTER_TYPE_AUDIO = 4;
  
  public static final int ADAPTER_TYPE_CAMERA = 1;
  
  public static final int ADAPTER_TYPE_IMAGE = 2;
  
  public static final int ADAPTER_TYPE_VIDEO = 3;
  
  private boolean isDisplayCamera;
  
  private OnItemClickListener listener;
  
  private final SelectorConfig mConfig;
  
  private final Context mContext;
  
  private ArrayList<LocalMedia> mData = new ArrayList<>();
  
  public PictureImageGridAdapter(Context paramContext, SelectorConfig paramSelectorConfig) {
    this.mConfig = paramSelectorConfig;
    this.mContext = paramContext;
  }
  
  private int getItemResourceId(int paramInt) {
    if (paramInt != 1) {
      if (paramInt != 3) {
        if (paramInt != 4) {
          paramInt = InjectResourceSource.getLayoutResource(this.mContext, 3, this.mConfig);
          if (paramInt == 0)
            paramInt = R.layout.ps_item_grid_image; 
          return paramInt;
        } 
        paramInt = InjectResourceSource.getLayoutResource(this.mContext, 5, this.mConfig);
        if (paramInt == 0)
          paramInt = R.layout.ps_item_grid_audio; 
        return paramInt;
      } 
      paramInt = InjectResourceSource.getLayoutResource(this.mContext, 4, this.mConfig);
      if (paramInt == 0)
        paramInt = R.layout.ps_item_grid_video; 
      return paramInt;
    } 
    return R.layout.ps_item_grid_camera;
  }
  
  public ArrayList<LocalMedia> getData() {
    return this.mData;
  }
  
  public int getItemCount() {
    int i;
    if (this.isDisplayCamera) {
      i = this.mData.size() + 1;
    } else {
      i = this.mData.size();
    } 
    return i;
  }
  
  public int getItemViewType(int paramInt) {
    boolean bool = this.isDisplayCamera;
    if (bool && paramInt == 0)
      return 1; 
    int i = paramInt;
    if (bool)
      i = paramInt - 1; 
    String str = ((LocalMedia)this.mData.get(i)).getMimeType();
    return PictureMimeType.isHasVideo(str) ? 3 : (PictureMimeType.isHasAudio(str) ? 4 : 2);
  }
  
  public boolean isDataEmpty() {
    boolean bool;
    if (this.mData.size() == 0) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public boolean isDisplayCamera() {
    return this.isDisplayCamera;
  }
  
  public void notifyItemPositionChanged(int paramInt) {
    notifyItemChanged(paramInt);
  }
  
  public void onBindViewHolder(BaseRecyclerMediaHolder paramBaseRecyclerMediaHolder, int paramInt) {
    if (getItemViewType(paramInt) == 1) {
      paramBaseRecyclerMediaHolder.itemView.setOnClickListener(new View.OnClickListener() {
            final PictureImageGridAdapter this$0;
            
            public void onClick(View param1View) {
              if (PictureImageGridAdapter.this.listener != null)
                PictureImageGridAdapter.this.listener.openCameraClick(); 
            }
          });
    } else {
      int i = paramInt;
      if (this.isDisplayCamera)
        i = paramInt - 1; 
      paramBaseRecyclerMediaHolder.bindData(this.mData.get(i), i);
      paramBaseRecyclerMediaHolder.setOnItemClickListener(this.listener);
    } 
  }
  
  public BaseRecyclerMediaHolder onCreateViewHolder(ViewGroup paramViewGroup, int paramInt) {
    return BaseRecyclerMediaHolder.generate(paramViewGroup, paramInt, getItemResourceId(paramInt), this.mConfig);
  }
  
  public void setDataAndDataSetChanged(ArrayList<LocalMedia> paramArrayList) {
    if (paramArrayList != null) {
      this.mData = paramArrayList;
      notifyDataSetChanged();
    } 
  }
  
  public void setDisplayCamera(boolean paramBoolean) {
    this.isDisplayCamera = paramBoolean;
  }
  
  public void setOnItemClickListener(OnItemClickListener paramOnItemClickListener) {
    this.listener = paramOnItemClickListener;
  }
  
  public static interface OnItemClickListener {
    void onItemClick(View param1View, int param1Int, LocalMedia param1LocalMedia);
    
    void onItemLongClick(View param1View, int param1Int);
    
    int onSelected(View param1View, int param1Int, LocalMedia param1LocalMedia);
    
    void openCameraClick();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\luck\picture\lib\adapter\PictureImageGridAdapter.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */