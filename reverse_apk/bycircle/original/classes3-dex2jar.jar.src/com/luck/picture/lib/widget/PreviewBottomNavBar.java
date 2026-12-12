package com.luck.picture.lib.widget;

import android.content.Context;
import android.util.AttributeSet;
import android.view.View;
import android.widget.TextView;
import com.luck.picture.lib.R;
import com.luck.picture.lib.style.BottomNavBarStyle;
import com.luck.picture.lib.utils.StyleUtils;

public class PreviewBottomNavBar extends BottomNavBar {
  public PreviewBottomNavBar(Context paramContext) {
    super(paramContext);
  }
  
  public PreviewBottomNavBar(Context paramContext, AttributeSet paramAttributeSet) {
    super(paramContext, paramAttributeSet);
  }
  
  public PreviewBottomNavBar(Context paramContext, AttributeSet paramAttributeSet, int paramInt) {
    super(paramContext, paramAttributeSet, paramInt);
  }
  
  public TextView getEditor() {
    return this.tvImageEditor;
  }
  
  protected void handleLayoutUI() {
    TextView textView = this.tvPreview;
    byte b = 8;
    textView.setVisibility(8);
    this.tvImageEditor.setOnClickListener(this);
    textView = this.tvImageEditor;
    if (this.config.onEditMediaEventListener != null)
      b = 0; 
    textView.setVisibility(b);
  }
  
  public void isDisplayEditor(boolean paramBoolean) {
    byte b;
    TextView textView = this.tvImageEditor;
    if (this.config.onEditMediaEventListener != null && !paramBoolean) {
      b = 0;
    } else {
      b = 8;
    } 
    textView.setVisibility(b);
  }
  
  public void onClick(View paramView) {
    super.onClick(paramView);
    if (paramView.getId() == R.id.ps_tv_editor && this.bottomNavBarListener != null)
      this.bottomNavBarListener.onEditImage(); 
  }
  
  public void setBottomNavBarStyle() {
    super.setBottomNavBarStyle();
    BottomNavBarStyle bottomNavBarStyle = this.config.selectorStyle.getBottomBarStyle();
    if (StyleUtils.checkStyleValidity(bottomNavBarStyle.getBottomPreviewNarBarBackgroundColor())) {
      setBackgroundColor(bottomNavBarStyle.getBottomPreviewNarBarBackgroundColor());
    } else if (StyleUtils.checkSizeValidity(bottomNavBarStyle.getBottomNarBarBackgroundColor())) {
      setBackgroundColor(bottomNavBarStyle.getBottomNarBarBackgroundColor());
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\luck\picture\lib\widget\PreviewBottomNavBar.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */