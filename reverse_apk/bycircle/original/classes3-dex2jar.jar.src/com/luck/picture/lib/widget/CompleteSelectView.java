package com.luck.picture.lib.widget;

import android.content.Context;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.animation.Animation;
import android.view.animation.AnimationUtils;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.core.content.ContextCompat;
import com.luck.picture.lib.R;
import com.luck.picture.lib.config.SelectorConfig;
import com.luck.picture.lib.config.SelectorProviders;
import com.luck.picture.lib.style.BottomNavBarStyle;
import com.luck.picture.lib.style.PictureSelectorStyle;
import com.luck.picture.lib.style.SelectMainStyle;
import com.luck.picture.lib.utils.StyleUtils;
import com.luck.picture.lib.utils.ValueOf;

public class CompleteSelectView extends LinearLayout {
  private SelectorConfig config;
  
  private Animation numberChangeAnimation;
  
  private TextView tvComplete;
  
  private TextView tvSelectNum;
  
  public CompleteSelectView(Context paramContext) {
    super(paramContext);
    init();
  }
  
  public CompleteSelectView(Context paramContext, AttributeSet paramAttributeSet) {
    super(paramContext, paramAttributeSet);
    init();
  }
  
  public CompleteSelectView(Context paramContext, AttributeSet paramAttributeSet, int paramInt) {
    super(paramContext, paramAttributeSet, paramInt);
    init();
  }
  
  private void init() {
    inflateLayout();
    setOrientation(0);
    this.tvSelectNum = (TextView)findViewById(R.id.ps_tv_select_num);
    this.tvComplete = (TextView)findViewById(R.id.ps_tv_complete);
    setGravity(16);
    this.numberChangeAnimation = AnimationUtils.loadAnimation(getContext(), R.anim.ps_anim_modal_in);
    this.config = SelectorProviders.getInstance().getSelectorConfig();
  }
  
  protected void inflateLayout() {
    LayoutInflater.from(getContext()).inflate(R.layout.ps_complete_selected_layout, (ViewGroup)this);
  }
  
  public void setCompleteSelectViewStyle() {
    String str;
    PictureSelectorStyle pictureSelectorStyle = this.config.selectorStyle;
    SelectMainStyle selectMainStyle = pictureSelectorStyle.getSelectMainStyle();
    if (StyleUtils.checkStyleValidity(selectMainStyle.getSelectNormalBackgroundResources()))
      setBackgroundResource(selectMainStyle.getSelectNormalBackgroundResources()); 
    if (StyleUtils.checkStyleValidity(selectMainStyle.getSelectNormalTextResId())) {
      str = getContext().getString(selectMainStyle.getSelectNormalTextResId());
    } else {
      str = selectMainStyle.getSelectNormalText();
    } 
    if (StyleUtils.checkTextValidity(str)) {
      int j = StyleUtils.getFormatCount(str);
      if (j == 1) {
        this.tvComplete.setText(String.format(str, new Object[] { Integer.valueOf(this.config.getSelectCount()) }));
      } else if (j == 2) {
        this.tvComplete.setText(String.format(str, new Object[] { Integer.valueOf(this.config.getSelectCount()), Integer.valueOf(this.config.maxSelectNum) }));
      } else {
        this.tvComplete.setText(str);
      } 
    } 
    int i = selectMainStyle.getSelectNormalTextSize();
    if (StyleUtils.checkSizeValidity(i))
      this.tvComplete.setTextSize(i); 
    i = selectMainStyle.getSelectNormalTextColor();
    if (StyleUtils.checkStyleValidity(i))
      this.tvComplete.setTextColor(i); 
    BottomNavBarStyle bottomNavBarStyle = pictureSelectorStyle.getBottomBarStyle();
    if (bottomNavBarStyle.isCompleteCountTips()) {
      i = bottomNavBarStyle.getBottomSelectNumResources();
      if (StyleUtils.checkStyleValidity(i))
        this.tvSelectNum.setBackgroundResource(i); 
      i = bottomNavBarStyle.getBottomSelectNumTextSize();
      if (StyleUtils.checkSizeValidity(i))
        this.tvSelectNum.setTextSize(i); 
      i = bottomNavBarStyle.getBottomSelectNumTextColor();
      if (StyleUtils.checkStyleValidity(i))
        this.tvSelectNum.setTextColor(i); 
    } 
  }
  
  public void setSelectedChange(boolean paramBoolean) {
    PictureSelectorStyle pictureSelectorStyle = this.config.selectorStyle;
    SelectMainStyle selectMainStyle = pictureSelectorStyle.getSelectMainStyle();
    if (this.config.getSelectCount() > 0) {
      String str;
      setEnabled(true);
      int i = selectMainStyle.getSelectBackgroundResources();
      if (StyleUtils.checkStyleValidity(i)) {
        setBackgroundResource(i);
      } else {
        setBackgroundResource(R.drawable.ps_ic_trans_1px);
      } 
      if (StyleUtils.checkStyleValidity(selectMainStyle.getSelectTextResId())) {
        str = getContext().getString(selectMainStyle.getSelectTextResId());
      } else {
        str = selectMainStyle.getSelectText();
      } 
      if (StyleUtils.checkTextValidity(str)) {
        i = StyleUtils.getFormatCount(str);
        if (i == 1) {
          this.tvComplete.setText(String.format(str, new Object[] { Integer.valueOf(this.config.getSelectCount()) }));
        } else if (i == 2) {
          this.tvComplete.setText(String.format(str, new Object[] { Integer.valueOf(this.config.getSelectCount()), Integer.valueOf(this.config.maxSelectNum) }));
        } else {
          this.tvComplete.setText(str);
        } 
      } else {
        this.tvComplete.setText(getContext().getString(R.string.ps_completed));
      } 
      i = selectMainStyle.getSelectTextSize();
      if (StyleUtils.checkSizeValidity(i))
        this.tvComplete.setTextSize(i); 
      i = selectMainStyle.getSelectTextColor();
      if (StyleUtils.checkStyleValidity(i)) {
        this.tvComplete.setTextColor(i);
      } else {
        this.tvComplete.setTextColor(ContextCompat.getColor(getContext(), R.color.ps_color_fa632d));
      } 
      if (pictureSelectorStyle.getBottomBarStyle().isCompleteCountTips()) {
        if (this.tvSelectNum.getVisibility() == 8 || this.tvSelectNum.getVisibility() == 4)
          this.tvSelectNum.setVisibility(0); 
        if (!TextUtils.equals(ValueOf.toString(Integer.valueOf(this.config.getSelectCount())), this.tvSelectNum.getText())) {
          this.tvSelectNum.setText(ValueOf.toString(Integer.valueOf(this.config.getSelectCount())));
          if (this.config.onSelectAnimListener != null) {
            this.config.onSelectAnimListener.onSelectAnim((View)this.tvSelectNum);
          } else {
            this.tvSelectNum.startAnimation(this.numberChangeAnimation);
          } 
        } 
      } else {
        this.tvSelectNum.setVisibility(8);
      } 
    } else {
      String str;
      if (paramBoolean && selectMainStyle.isCompleteSelectRelativeTop()) {
        setEnabled(true);
        int j = selectMainStyle.getSelectBackgroundResources();
        if (StyleUtils.checkStyleValidity(j)) {
          setBackgroundResource(j);
        } else {
          setBackgroundResource(R.drawable.ps_ic_trans_1px);
        } 
        j = selectMainStyle.getSelectTextColor();
        if (StyleUtils.checkStyleValidity(j)) {
          this.tvComplete.setTextColor(j);
        } else {
          this.tvComplete.setTextColor(ContextCompat.getColor(getContext(), R.color.ps_color_9b));
        } 
      } else {
        setEnabled(this.config.isEmptyResultReturn);
        int j = selectMainStyle.getSelectNormalBackgroundResources();
        if (StyleUtils.checkStyleValidity(j)) {
          setBackgroundResource(j);
        } else {
          setBackgroundResource(R.drawable.ps_ic_trans_1px);
        } 
        j = selectMainStyle.getSelectNormalTextColor();
        if (StyleUtils.checkStyleValidity(j)) {
          this.tvComplete.setTextColor(j);
        } else {
          this.tvComplete.setTextColor(ContextCompat.getColor(getContext(), R.color.ps_color_9b));
        } 
      } 
      this.tvSelectNum.setVisibility(8);
      if (StyleUtils.checkStyleValidity(selectMainStyle.getSelectNormalTextResId())) {
        str = getContext().getString(selectMainStyle.getSelectNormalTextResId());
      } else {
        str = selectMainStyle.getSelectNormalText();
      } 
      if (StyleUtils.checkTextValidity(str)) {
        int j = StyleUtils.getFormatCount(str);
        if (j == 1) {
          this.tvComplete.setText(String.format(str, new Object[] { Integer.valueOf(this.config.getSelectCount()) }));
        } else if (j == 2) {
          this.tvComplete.setText(String.format(str, new Object[] { Integer.valueOf(this.config.getSelectCount()), Integer.valueOf(this.config.maxSelectNum) }));
        } else {
          this.tvComplete.setText(str);
        } 
      } else {
        this.tvComplete.setText(getContext().getString(R.string.ps_please_select));
      } 
      int i = selectMainStyle.getSelectNormalTextSize();
      if (StyleUtils.checkSizeValidity(i))
        this.tvComplete.setTextSize(i); 
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\luck\picture\lib\widget\CompleteSelectView.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */