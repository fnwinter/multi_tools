package com.luck.picture.lib.adapter.holder;

import android.view.View;
import android.widget.ImageView;
import com.luck.picture.lib.entity.LocalMedia;
import com.luck.picture.lib.photoview.OnViewTapListener;

public class PreviewImageHolder extends BasePreviewHolder {
  public PreviewImageHolder(View paramView) {
    super(paramView);
  }
  
  protected void findViews(View paramView) {}
  
  protected void loadImage(LocalMedia paramLocalMedia, int paramInt1, int paramInt2) {
    if (this.selectorConfig.imageEngine != null) {
      String str = paramLocalMedia.getAvailablePath();
      if (paramInt1 == -1 && paramInt2 == -1) {
        this.selectorConfig.imageEngine.loadImage(this.itemView.getContext(), str, (ImageView)this.coverImageView);
      } else {
        this.selectorConfig.imageEngine.loadImage(this.itemView.getContext(), (ImageView)this.coverImageView, str, paramInt1, paramInt2);
      } 
    } 
  }
  
  protected void onClickBackPressed() {
    this.coverImageView.setOnViewTapListener(new OnViewTapListener() {
          final PreviewImageHolder this$0;
          
          public void onViewTap(View param1View, float param1Float1, float param1Float2) {
            if (PreviewImageHolder.this.mPreviewEventListener != null)
              PreviewImageHolder.this.mPreviewEventListener.onBackPressed(); 
          }
        });
  }
  
  protected void onLongPressDownload(final LocalMedia media) {
    this.coverImageView.setOnLongClickListener(new View.OnLongClickListener() {
          final PreviewImageHolder this$0;
          
          final LocalMedia val$media;
          
          public boolean onLongClick(View param1View) {
            if (PreviewImageHolder.this.mPreviewEventListener != null)
              PreviewImageHolder.this.mPreviewEventListener.onLongPressDownload(media); 
            return false;
          }
        });
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\luck\picture\lib\adapter\holder\PreviewImageHolder.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */