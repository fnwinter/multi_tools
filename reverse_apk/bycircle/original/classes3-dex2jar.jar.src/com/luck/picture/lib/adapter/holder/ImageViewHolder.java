package com.luck.picture.lib.adapter.holder;

import android.view.View;
import android.widget.ImageView;
import android.widget.RelativeLayout;
import android.widget.TextView;
import com.luck.picture.lib.R;
import com.luck.picture.lib.config.PictureMimeType;
import com.luck.picture.lib.config.SelectorConfig;
import com.luck.picture.lib.entity.LocalMedia;
import com.luck.picture.lib.style.SelectMainStyle;
import com.luck.picture.lib.utils.MediaUtils;
import com.luck.picture.lib.utils.StyleUtils;

public class ImageViewHolder extends BaseRecyclerMediaHolder {
  private final ImageView ivEditor;
  
  private final TextView tvMediaTag;
  
  public ImageViewHolder(View paramView, SelectorConfig paramSelectorConfig) {
    super(paramView, paramSelectorConfig);
    this.tvMediaTag = (TextView)paramView.findViewById(R.id.tv_media_tag);
    ImageView imageView = (ImageView)paramView.findViewById(R.id.ivEditor);
    this.ivEditor = imageView;
    SelectMainStyle selectMainStyle = this.selectorConfig.selectorStyle.getSelectMainStyle();
    int i = selectMainStyle.getAdapterImageEditorResources();
    if (StyleUtils.checkStyleValidity(i))
      imageView.setImageResource(i); 
    int[] arrayOfInt2 = selectMainStyle.getAdapterImageEditorGravity();
    boolean bool = StyleUtils.checkArrayValidity(arrayOfInt2);
    int j = 0;
    if (bool && imageView.getLayoutParams() instanceof RelativeLayout.LayoutParams) {
      ((RelativeLayout.LayoutParams)imageView.getLayoutParams()).removeRule(12);
      int k = arrayOfInt2.length;
      for (i = 0; i < k; i++) {
        int m = arrayOfInt2[i];
        ((RelativeLayout.LayoutParams)this.ivEditor.getLayoutParams()).addRule(m);
      } 
    } 
    int[] arrayOfInt1 = selectMainStyle.getAdapterTagGravity();
    if (StyleUtils.checkArrayValidity(arrayOfInt1) && this.tvMediaTag.getLayoutParams() instanceof RelativeLayout.LayoutParams) {
      ((RelativeLayout.LayoutParams)this.tvMediaTag.getLayoutParams()).removeRule(21);
      ((RelativeLayout.LayoutParams)this.tvMediaTag.getLayoutParams()).removeRule(12);
      int k = arrayOfInt1.length;
      for (i = j; i < k; i++) {
        j = arrayOfInt1[i];
        ((RelativeLayout.LayoutParams)this.tvMediaTag.getLayoutParams()).addRule(j);
      } 
    } 
    i = selectMainStyle.getAdapterTagBackgroundResources();
    if (StyleUtils.checkStyleValidity(i))
      this.tvMediaTag.setBackgroundResource(i); 
    i = selectMainStyle.getAdapterTagTextSize();
    if (StyleUtils.checkSizeValidity(i))
      this.tvMediaTag.setTextSize(i); 
    i = selectMainStyle.getAdapterTagTextColor();
    if (StyleUtils.checkStyleValidity(i))
      this.tvMediaTag.setTextColor(i); 
  }
  
  public void bindData(LocalMedia paramLocalMedia, int paramInt) {
    super.bindData(paramLocalMedia, paramInt);
    if (paramLocalMedia.isEditorImage() && paramLocalMedia.isCut()) {
      this.ivEditor.setVisibility(0);
    } else {
      this.ivEditor.setVisibility(8);
    } 
    this.tvMediaTag.setVisibility(0);
    if (PictureMimeType.isHasGif(paramLocalMedia.getMimeType())) {
      this.tvMediaTag.setText(this.mContext.getString(R.string.ps_gif_tag));
    } else if (PictureMimeType.isHasWebp(paramLocalMedia.getMimeType())) {
      this.tvMediaTag.setText(this.mContext.getString(R.string.ps_webp_tag));
    } else if (MediaUtils.isLongImage(paramLocalMedia.getWidth(), paramLocalMedia.getHeight())) {
      this.tvMediaTag.setText(this.mContext.getString(R.string.ps_long_chart));
    } else {
      this.tvMediaTag.setVisibility(8);
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\luck\picture\lib\adapter\holder\ImageViewHolder.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */