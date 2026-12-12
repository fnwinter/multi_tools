package com.yalantis.ucrop;

import android.graphics.ColorFilter;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import androidx.core.content.ContextCompat;
import androidx.core.graphics.BlendModeColorFilterCompat;
import androidx.core.graphics.BlendModeCompat;
import androidx.recyclerview.widget.RecyclerView;
import java.util.List;

public class UCropGalleryAdapter extends RecyclerView.Adapter<UCropGalleryAdapter.ViewHolder> {
  private int currentSelectPosition;
  
  private final List<String> list;
  
  private OnItemClickListener listener;
  
  public UCropGalleryAdapter(List<String> paramList) {
    this.list = paramList;
  }
  
  public int getCurrentSelectPosition() {
    return this.currentSelectPosition;
  }
  
  public int getItemCount() {
    boolean bool;
    List<String> list = this.list;
    if (list != null) {
      bool = list.size();
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public void onBindViewHolder(final ViewHolder holder, int paramInt) {
    ColorFilter colorFilter;
    String str = this.list.get(paramInt);
    if (UCropDevelopConfig.imageEngine != null)
      UCropDevelopConfig.imageEngine.loadImage(holder.itemView.getContext(), str, holder.mIvPhoto); 
    if (this.currentSelectPosition == paramInt) {
      holder.mViewCurrentSelect.setVisibility(0);
      colorFilter = BlendModeColorFilterCompat.createBlendModeColorFilterCompat(ContextCompat.getColor(holder.itemView.getContext(), R.color.ucrop_color_80), BlendModeCompat.SRC_ATOP);
    } else {
      colorFilter = BlendModeColorFilterCompat.createBlendModeColorFilterCompat(ContextCompat.getColor(holder.itemView.getContext(), R.color.ucrop_color_20), BlendModeCompat.SRC_ATOP);
      holder.mViewCurrentSelect.setVisibility(8);
    } 
    holder.mIvPhoto.setColorFilter(colorFilter);
    holder.itemView.setOnClickListener(new View.OnClickListener() {
          final UCropGalleryAdapter this$0;
          
          final UCropGalleryAdapter.ViewHolder val$holder;
          
          public void onClick(View param1View) {
            if (UCropGalleryAdapter.this.listener != null)
              UCropGalleryAdapter.this.listener.onItemClick(holder.getAbsoluteAdapterPosition(), param1View); 
          }
        });
  }
  
  public ViewHolder onCreateViewHolder(ViewGroup paramViewGroup, int paramInt) {
    return new ViewHolder(LayoutInflater.from(paramViewGroup.getContext()).inflate(R.layout.ucrop_gallery_adapter_item, paramViewGroup, false));
  }
  
  public void setCurrentSelectPosition(int paramInt) {
    this.currentSelectPosition = paramInt;
  }
  
  public void setOnItemClickListener(OnItemClickListener paramOnItemClickListener) {
    this.listener = paramOnItemClickListener;
  }
  
  public static interface OnItemClickListener {
    void onItemClick(int param1Int, View param1View);
  }
  
  public static class ViewHolder extends RecyclerView.ViewHolder {
    ImageView mIvPhoto;
    
    View mViewCurrentSelect;
    
    public ViewHolder(View param1View) {
      super(param1View);
      this.mIvPhoto = (ImageView)param1View.findViewById(R.id.iv_photo);
      this.mViewCurrentSelect = param1View.findViewById(R.id.view_current_select);
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\yalanti\\ucrop\UCropGalleryAdapter.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */