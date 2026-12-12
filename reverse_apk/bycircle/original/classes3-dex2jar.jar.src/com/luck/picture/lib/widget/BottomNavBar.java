package com.luck.picture.lib.widget;

import android.content.Context;
import android.util.AttributeSet;
import android.view.View;
import android.view.ViewGroup;
import android.widget.CheckBox;
import android.widget.CompoundButton;
import android.widget.RelativeLayout;
import android.widget.TextView;
import androidx.core.content.ContextCompat;
import com.luck.picture.lib.R;
import com.luck.picture.lib.config.SelectorConfig;
import com.luck.picture.lib.config.SelectorProviders;
import com.luck.picture.lib.entity.LocalMedia;
import com.luck.picture.lib.style.BottomNavBarStyle;
import com.luck.picture.lib.utils.DensityUtil;
import com.luck.picture.lib.utils.PictureFileUtils;
import com.luck.picture.lib.utils.StyleUtils;

public class BottomNavBar extends RelativeLayout implements View.OnClickListener {
  protected OnBottomNavBarListener bottomNavBarListener;
  
  protected SelectorConfig config;
  
  private CheckBox originalCheckbox;
  
  protected TextView tvImageEditor;
  
  protected TextView tvPreview;
  
  public BottomNavBar(Context paramContext) {
    super(paramContext);
    init();
  }
  
  public BottomNavBar(Context paramContext, AttributeSet paramAttributeSet) {
    super(paramContext, paramAttributeSet);
    init();
  }
  
  public BottomNavBar(Context paramContext, AttributeSet paramAttributeSet, int paramInt) {
    super(paramContext, paramAttributeSet, paramInt);
    init();
  }
  
  private void calculateFileTotalSize() {
    if (this.config.isOriginalControl) {
      byte b = 0;
      long l = 0L;
      while (b < this.config.getSelectCount()) {
        l += ((LocalMedia)this.config.getSelectedResult().get(b)).getSize();
        b++;
      } 
      if (l > 0L) {
        String str = PictureFileUtils.formatAccurateUnitFileSize(l);
        this.originalCheckbox.setText(getContext().getString(R.string.ps_original_image, new Object[] { str }));
      } else {
        this.originalCheckbox.setText(getContext().getString(R.string.ps_default_original_image));
      } 
    } else {
      this.originalCheckbox.setText(getContext().getString(R.string.ps_default_original_image));
    } 
  }
  
  protected void handleLayoutUI() {}
  
  protected void inflateLayout() {
    inflate(getContext(), R.layout.ps_bottom_nav_bar, (ViewGroup)this);
  }
  
  protected void init() {
    inflateLayout();
    setClickable(true);
    setFocusable(true);
    this.config = SelectorProviders.getInstance().getSelectorConfig();
    this.tvPreview = (TextView)findViewById(R.id.ps_tv_preview);
    this.tvImageEditor = (TextView)findViewById(R.id.ps_tv_editor);
    this.originalCheckbox = (CheckBox)findViewById(R.id.cb_original);
    this.tvPreview.setOnClickListener(this);
    this.tvImageEditor.setVisibility(8);
    setBackgroundColor(ContextCompat.getColor(getContext(), R.color.ps_color_grey));
    this.originalCheckbox.setChecked(this.config.isCheckOriginalImage);
    this.originalCheckbox.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() {
          final BottomNavBar this$0;
          
          public void onCheckedChanged(CompoundButton param1CompoundButton, boolean param1Boolean) {
            BottomNavBar.this.config.isCheckOriginalImage = param1Boolean;
            BottomNavBar.this.originalCheckbox.setChecked(BottomNavBar.this.config.isCheckOriginalImage);
            if (BottomNavBar.this.bottomNavBarListener != null) {
              BottomNavBar.this.bottomNavBarListener.onCheckOriginalChange();
              if (param1Boolean && BottomNavBar.this.config.getSelectCount() == 0)
                BottomNavBar.this.bottomNavBarListener.onFirstCheckOriginalSelectedChange(); 
            } 
          }
        });
    handleLayoutUI();
  }
  
  public void onClick(View paramView) {
    if (this.bottomNavBarListener == null)
      return; 
    if (paramView.getId() == R.id.ps_tv_preview)
      this.bottomNavBarListener.onPreview(); 
  }
  
  public void setBottomNavBarStyle() {
    String str;
    if (this.config.isDirectReturnSingle) {
      setVisibility(8);
      return;
    } 
    BottomNavBarStyle bottomNavBarStyle = this.config.selectorStyle.getBottomBarStyle();
    if (this.config.isOriginalControl) {
      this.originalCheckbox.setVisibility(0);
      int j = bottomNavBarStyle.getBottomOriginalDrawableLeft();
      if (StyleUtils.checkStyleValidity(j))
        this.originalCheckbox.setButtonDrawable(j); 
      if (StyleUtils.checkStyleValidity(bottomNavBarStyle.getBottomOriginalTextResId())) {
        str = getContext().getString(bottomNavBarStyle.getBottomOriginalTextResId());
      } else {
        str = bottomNavBarStyle.getBottomOriginalText();
      } 
      if (StyleUtils.checkTextValidity(str))
        this.originalCheckbox.setText(str); 
      j = bottomNavBarStyle.getBottomOriginalTextSize();
      if (StyleUtils.checkSizeValidity(j))
        this.originalCheckbox.setTextSize(j); 
      j = bottomNavBarStyle.getBottomOriginalTextColor();
      if (StyleUtils.checkStyleValidity(j))
        this.originalCheckbox.setTextColor(j); 
    } 
    int i = bottomNavBarStyle.getBottomNarBarHeight();
    if (StyleUtils.checkSizeValidity(i)) {
      (getLayoutParams()).height = i;
    } else {
      (getLayoutParams()).height = DensityUtil.dip2px(getContext(), 46.0F);
    } 
    i = bottomNavBarStyle.getBottomNarBarBackgroundColor();
    if (StyleUtils.checkStyleValidity(i))
      setBackgroundColor(i); 
    i = bottomNavBarStyle.getBottomPreviewNormalTextColor();
    if (StyleUtils.checkStyleValidity(i))
      this.tvPreview.setTextColor(i); 
    i = bottomNavBarStyle.getBottomPreviewNormalTextSize();
    if (StyleUtils.checkSizeValidity(i))
      this.tvPreview.setTextSize(i); 
    if (StyleUtils.checkStyleValidity(bottomNavBarStyle.getBottomPreviewNormalTextResId())) {
      str = getContext().getString(bottomNavBarStyle.getBottomPreviewNormalTextResId());
    } else {
      str = bottomNavBarStyle.getBottomPreviewNormalText();
    } 
    if (StyleUtils.checkTextValidity(str))
      this.tvPreview.setText(str); 
    if (StyleUtils.checkStyleValidity(bottomNavBarStyle.getBottomEditorTextResId())) {
      str = getContext().getString(bottomNavBarStyle.getBottomEditorTextResId());
    } else {
      str = bottomNavBarStyle.getBottomEditorText();
    } 
    if (StyleUtils.checkTextValidity(str))
      this.tvImageEditor.setText(str); 
    i = bottomNavBarStyle.getBottomEditorTextSize();
    if (StyleUtils.checkSizeValidity(i))
      this.tvImageEditor.setTextSize(i); 
    i = bottomNavBarStyle.getBottomEditorTextColor();
    if (StyleUtils.checkStyleValidity(i))
      this.tvImageEditor.setTextColor(i); 
    i = bottomNavBarStyle.getBottomOriginalDrawableLeft();
    if (StyleUtils.checkStyleValidity(i))
      this.originalCheckbox.setButtonDrawable(i); 
    if (StyleUtils.checkStyleValidity(bottomNavBarStyle.getBottomOriginalTextResId())) {
      str = getContext().getString(bottomNavBarStyle.getBottomOriginalTextResId());
    } else {
      str = bottomNavBarStyle.getBottomOriginalText();
    } 
    if (StyleUtils.checkTextValidity(str))
      this.originalCheckbox.setText(str); 
    i = bottomNavBarStyle.getBottomOriginalTextSize();
    if (StyleUtils.checkSizeValidity(i))
      this.originalCheckbox.setTextSize(i); 
    i = bottomNavBarStyle.getBottomOriginalTextColor();
    if (StyleUtils.checkStyleValidity(i))
      this.originalCheckbox.setTextColor(i); 
  }
  
  public void setOnBottomNavBarListener(OnBottomNavBarListener paramOnBottomNavBarListener) {
    this.bottomNavBarListener = paramOnBottomNavBarListener;
  }
  
  public void setOriginalCheck() {
    this.originalCheckbox.setChecked(this.config.isCheckOriginalImage);
  }
  
  public void setSelectedChange() {
    String str;
    calculateFileTotalSize();
    BottomNavBarStyle bottomNavBarStyle = this.config.selectorStyle.getBottomBarStyle();
    if (this.config.getSelectCount() > 0) {
      this.tvPreview.setEnabled(true);
      int i = bottomNavBarStyle.getBottomPreviewSelectTextColor();
      if (StyleUtils.checkStyleValidity(i)) {
        this.tvPreview.setTextColor(i);
      } else {
        this.tvPreview.setTextColor(ContextCompat.getColor(getContext(), R.color.ps_color_fa632d));
      } 
      if (StyleUtils.checkStyleValidity(bottomNavBarStyle.getBottomPreviewSelectTextResId())) {
        str = getContext().getString(bottomNavBarStyle.getBottomPreviewSelectTextResId());
      } else {
        str = str.getBottomPreviewSelectText();
      } 
      if (StyleUtils.checkTextValidity(str)) {
        i = StyleUtils.getFormatCount(str);
        if (i == 1) {
          this.tvPreview.setText(String.format(str, new Object[] { Integer.valueOf(this.config.getSelectCount()) }));
        } else if (i == 2) {
          this.tvPreview.setText(String.format(str, new Object[] { Integer.valueOf(this.config.getSelectCount()), Integer.valueOf(this.config.maxSelectNum) }));
        } else {
          this.tvPreview.setText(str);
        } 
      } else {
        this.tvPreview.setText(getContext().getString(R.string.ps_preview_num, new Object[] { Integer.valueOf(this.config.getSelectCount()) }));
      } 
    } else {
      this.tvPreview.setEnabled(false);
      int i = str.getBottomPreviewNormalTextColor();
      if (StyleUtils.checkStyleValidity(i)) {
        this.tvPreview.setTextColor(i);
      } else {
        this.tvPreview.setTextColor(ContextCompat.getColor(getContext(), R.color.ps_color_9b));
      } 
      if (StyleUtils.checkStyleValidity(str.getBottomPreviewNormalTextResId())) {
        str = getContext().getString(str.getBottomPreviewNormalTextResId());
      } else {
        str = str.getBottomPreviewNormalText();
      } 
      if (StyleUtils.checkTextValidity(str)) {
        this.tvPreview.setText(str);
      } else {
        this.tvPreview.setText(getContext().getString(R.string.ps_preview));
      } 
    } 
  }
  
  public static class OnBottomNavBarListener {
    public void onCheckOriginalChange() {}
    
    public void onEditImage() {}
    
    public void onFirstCheckOriginalSelectedChange() {}
    
    public void onPreview() {}
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\luck\picture\lib\widget\BottomNavBar.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */