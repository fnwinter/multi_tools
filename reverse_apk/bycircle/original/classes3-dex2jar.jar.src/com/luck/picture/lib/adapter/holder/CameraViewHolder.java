package com.luck.picture.lib.adapter.holder;

import android.view.View;
import android.widget.TextView;
import com.luck.picture.lib.R;
import com.luck.picture.lib.config.SelectMimeType;
import com.luck.picture.lib.config.SelectorProviders;
import com.luck.picture.lib.style.SelectMainStyle;
import com.luck.picture.lib.utils.StyleUtils;

public class CameraViewHolder extends BaseRecyclerMediaHolder {
  public CameraViewHolder(View paramView) {
    super(paramView);
    String str;
    TextView textView = (TextView)paramView.findViewById(R.id.tvCamera);
    this.selectorConfig = SelectorProviders.getInstance().getSelectorConfig();
    SelectMainStyle selectMainStyle = this.selectorConfig.selectorStyle.getSelectMainStyle();
    int i = selectMainStyle.getAdapterCameraBackgroundColor();
    if (StyleUtils.checkStyleValidity(i))
      textView.setBackgroundColor(i); 
    i = selectMainStyle.getAdapterCameraDrawableTop();
    if (StyleUtils.checkStyleValidity(i))
      textView.setCompoundDrawablesRelativeWithIntrinsicBounds(0, i, 0, 0); 
    if (StyleUtils.checkStyleValidity(selectMainStyle.getAdapterCameraTextResId())) {
      str = paramView.getContext().getString(selectMainStyle.getAdapterCameraTextResId());
    } else {
      str = selectMainStyle.getAdapterCameraText();
    } 
    if (StyleUtils.checkTextValidity(str)) {
      textView.setText(str);
    } else if (this.selectorConfig.chooseMode == SelectMimeType.ofAudio()) {
      textView.setText(paramView.getContext().getString(R.string.ps_tape));
    } 
    i = selectMainStyle.getAdapterCameraTextSize();
    if (StyleUtils.checkSizeValidity(i))
      textView.setTextSize(i); 
    i = selectMainStyle.getAdapterCameraTextColor();
    if (StyleUtils.checkStyleValidity(i))
      textView.setTextColor(i); 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\luck\picture\lib\adapter\holder\CameraViewHolder.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */