package com.luck.picture.lib.adapter.holder;

import android.view.View;
import android.widget.RelativeLayout;
import android.widget.TextView;
import com.luck.picture.lib.R;
import com.luck.picture.lib.config.SelectorConfig;
import com.luck.picture.lib.entity.LocalMedia;
import com.luck.picture.lib.style.SelectMainStyle;
import com.luck.picture.lib.utils.DateUtils;
import com.luck.picture.lib.utils.StyleUtils;

public class AudioViewHolder extends BaseRecyclerMediaHolder {
  private final TextView tvDuration;
  
  public AudioViewHolder(View paramView, SelectorConfig paramSelectorConfig) {
    super(paramView, paramSelectorConfig);
    TextView textView = (TextView)paramView.findViewById(R.id.tv_duration);
    this.tvDuration = textView;
    SelectMainStyle selectMainStyle = this.selectorConfig.selectorStyle.getSelectMainStyle();
    int i = selectMainStyle.getAdapterDurationDrawableLeft();
    boolean bool = StyleUtils.checkStyleValidity(i);
    byte b = 0;
    if (bool)
      textView.setCompoundDrawablesRelativeWithIntrinsicBounds(i, 0, 0, 0); 
    i = selectMainStyle.getAdapterDurationTextSize();
    if (StyleUtils.checkSizeValidity(i))
      textView.setTextSize(i); 
    i = selectMainStyle.getAdapterDurationTextColor();
    if (StyleUtils.checkStyleValidity(i))
      textView.setTextColor(i); 
    i = selectMainStyle.getAdapterDurationBackgroundResources();
    if (StyleUtils.checkStyleValidity(i))
      textView.setBackgroundResource(i); 
    int[] arrayOfInt = selectMainStyle.getAdapterDurationGravity();
    if (StyleUtils.checkArrayValidity(arrayOfInt) && textView.getLayoutParams() instanceof RelativeLayout.LayoutParams) {
      ((RelativeLayout.LayoutParams)textView.getLayoutParams()).removeRule(12);
      i = arrayOfInt.length;
      while (b < i) {
        int j = arrayOfInt[b];
        ((RelativeLayout.LayoutParams)this.tvDuration.getLayoutParams()).addRule(j);
        b++;
      } 
    } 
  }
  
  public void bindData(LocalMedia paramLocalMedia, int paramInt) {
    super.bindData(paramLocalMedia, paramInt);
    this.tvDuration.setText(DateUtils.formatDurationTime(paramLocalMedia.getDuration()));
  }
  
  protected void loadCover(String paramString) {
    this.ivPicture.setImageResource(R.drawable.ps_audio_placeholder);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\luck\picture\lib\adapter\holder\AudioViewHolder.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */