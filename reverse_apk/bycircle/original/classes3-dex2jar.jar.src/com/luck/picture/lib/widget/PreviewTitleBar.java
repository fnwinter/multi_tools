package com.luck.picture.lib.widget;

import android.content.Context;
import android.util.AttributeSet;
import android.widget.RelativeLayout;
import com.luck.picture.lib.R;
import com.luck.picture.lib.style.TitleBarStyle;
import com.luck.picture.lib.utils.StyleUtils;

public class PreviewTitleBar extends TitleBar {
  public PreviewTitleBar(Context paramContext) {
    super(paramContext);
  }
  
  public PreviewTitleBar(Context paramContext, AttributeSet paramAttributeSet) {
    super(paramContext, paramAttributeSet);
  }
  
  public PreviewTitleBar(Context paramContext, AttributeSet paramAttributeSet, int paramInt) {
    super(paramContext, paramAttributeSet, paramInt);
  }
  
  public void setTitleBarStyle() {
    super.setTitleBarStyle();
    TitleBarStyle titleBarStyle = this.config.selectorStyle.getTitleBarStyle();
    if (StyleUtils.checkStyleValidity(titleBarStyle.getPreviewTitleBackgroundColor())) {
      setBackgroundColor(titleBarStyle.getPreviewTitleBackgroundColor());
    } else if (StyleUtils.checkSizeValidity(titleBarStyle.getTitleBackgroundColor())) {
      setBackgroundColor(titleBarStyle.getTitleBackgroundColor());
    } 
    if (StyleUtils.checkStyleValidity(titleBarStyle.getPreviewTitleLeftBackResource()))
      this.ivLeftBack.setImageResource(titleBarStyle.getPreviewTitleLeftBackResource()); 
    this.rlAlbumBg.setOnClickListener(null);
    this.viewAlbumClickArea.setOnClickListener(null);
    RelativeLayout.LayoutParams layoutParams = (RelativeLayout.LayoutParams)this.rlAlbumBg.getLayoutParams();
    layoutParams.removeRule(17);
    layoutParams.addRule(14);
    this.rlAlbumBg.setBackgroundResource(R.drawable.ps_ic_trans_1px);
    this.tvCancel.setVisibility(8);
    this.ivArrow.setVisibility(8);
    this.viewAlbumClickArea.setVisibility(8);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\luck\picture\lib\widget\PreviewTitleBar.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */