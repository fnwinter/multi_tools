package com.luck.picture.lib.widget;

import android.content.Context;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.RelativeLayout;
import android.widget.TextView;
import androidx.core.content.ContextCompat;
import com.luck.picture.lib.R;
import com.luck.picture.lib.config.SelectMimeType;
import com.luck.picture.lib.config.SelectorConfig;
import com.luck.picture.lib.config.SelectorProviders;
import com.luck.picture.lib.style.TitleBarStyle;
import com.luck.picture.lib.utils.DensityUtil;
import com.luck.picture.lib.utils.StyleUtils;

public class TitleBar extends RelativeLayout implements View.OnClickListener {
  protected SelectorConfig config;
  
  protected ImageView ivArrow;
  
  protected ImageView ivDelete;
  
  protected ImageView ivLeftBack;
  
  protected RelativeLayout rlAlbumBg;
  
  protected RelativeLayout titleBarLayout;
  
  protected View titleBarLine;
  
  protected OnTitleBarListener titleBarListener;
  
  protected TextView tvCancel;
  
  protected MarqueeTextView tvTitle;
  
  protected View viewAlbumClickArea;
  
  protected View viewTopStatusBar;
  
  public TitleBar(Context paramContext) {
    super(paramContext);
    init();
  }
  
  public TitleBar(Context paramContext, AttributeSet paramAttributeSet) {
    super(paramContext, paramAttributeSet);
    init();
  }
  
  public TitleBar(Context paramContext, AttributeSet paramAttributeSet, int paramInt) {
    super(paramContext, paramAttributeSet, paramInt);
    init();
  }
  
  public ImageView getImageArrow() {
    return this.ivArrow;
  }
  
  public ImageView getImageDelete() {
    return this.ivDelete;
  }
  
  public View getTitleBarLine() {
    return this.titleBarLine;
  }
  
  public TextView getTitleCancelView() {
    return this.tvCancel;
  }
  
  public String getTitleText() {
    return this.tvTitle.getText().toString();
  }
  
  protected void handleLayoutUI() {}
  
  protected void inflateLayout() {
    LayoutInflater.from(getContext()).inflate(R.layout.ps_title_bar, (ViewGroup)this);
  }
  
  protected void init() {
    inflateLayout();
    setClickable(true);
    setFocusable(true);
    this.config = SelectorProviders.getInstance().getSelectorConfig();
    this.viewTopStatusBar = findViewById(R.id.top_status_bar);
    this.titleBarLayout = (RelativeLayout)findViewById(R.id.rl_title_bar);
    this.ivLeftBack = (ImageView)findViewById(R.id.ps_iv_left_back);
    this.rlAlbumBg = (RelativeLayout)findViewById(R.id.ps_rl_album_bg);
    this.ivDelete = (ImageView)findViewById(R.id.ps_iv_delete);
    this.viewAlbumClickArea = findViewById(R.id.ps_rl_album_click);
    this.tvTitle = (MarqueeTextView)findViewById(R.id.ps_tv_title);
    this.ivArrow = (ImageView)findViewById(R.id.ps_iv_arrow);
    this.tvCancel = (TextView)findViewById(R.id.ps_tv_cancel);
    this.titleBarLine = findViewById(R.id.title_bar_line);
    this.ivLeftBack.setOnClickListener(this);
    this.tvCancel.setOnClickListener(this);
    this.rlAlbumBg.setOnClickListener(this);
    this.titleBarLayout.setOnClickListener(this);
    this.viewAlbumClickArea.setOnClickListener(this);
    setBackgroundColor(ContextCompat.getColor(getContext(), R.color.ps_color_grey));
    handleLayoutUI();
    if (TextUtils.isEmpty(this.config.defaultAlbumName)) {
      int i;
      Context context;
      if (this.config.chooseMode == SelectMimeType.ofAudio()) {
        context = getContext();
        i = R.string.ps_all_audio;
      } else {
        context = getContext();
        i = R.string.ps_camera_roll;
      } 
      setTitle(context.getString(i));
    } else {
      setTitle(this.config.defaultAlbumName);
    } 
  }
  
  public void onClick(View paramView) {
    int i = paramView.getId();
    if (i == R.id.ps_iv_left_back || i == R.id.ps_tv_cancel) {
      OnTitleBarListener onTitleBarListener = this.titleBarListener;
      if (onTitleBarListener != null)
        onTitleBarListener.onBackPressed(); 
      return;
    } 
    if (i == R.id.ps_rl_album_bg || i == R.id.ps_rl_album_click) {
      OnTitleBarListener onTitleBarListener = this.titleBarListener;
      if (onTitleBarListener != null)
        onTitleBarListener.onShowAlbumPopWindow((View)this); 
      return;
    } 
    if (i == R.id.rl_title_bar) {
      OnTitleBarListener onTitleBarListener = this.titleBarListener;
      if (onTitleBarListener != null)
        onTitleBarListener.onTitleDoubleClick(); 
    } 
  }
  
  public void setOnTitleBarListener(OnTitleBarListener paramOnTitleBarListener) {
    this.titleBarListener = paramOnTitleBarListener;
  }
  
  public void setTitle(String paramString) {
    this.tvTitle.setText(paramString);
  }
  
  public void setTitleBarStyle() {
    String str;
    if (this.config.isPreviewFullScreenMode)
      (this.viewTopStatusBar.getLayoutParams()).height = DensityUtil.getStatusBarHeight(getContext()); 
    TitleBarStyle titleBarStyle = this.config.selectorStyle.getTitleBarStyle();
    int i = titleBarStyle.getTitleBarHeight();
    if (StyleUtils.checkSizeValidity(i)) {
      (this.titleBarLayout.getLayoutParams()).height = i;
    } else {
      (this.titleBarLayout.getLayoutParams()).height = DensityUtil.dip2px(getContext(), 48.0F);
    } 
    if (this.titleBarLine != null)
      if (titleBarStyle.isDisplayTitleBarLine()) {
        this.titleBarLine.setVisibility(0);
        if (StyleUtils.checkStyleValidity(titleBarStyle.getTitleBarLineColor()))
          this.titleBarLine.setBackgroundColor(titleBarStyle.getTitleBarLineColor()); 
      } else {
        this.titleBarLine.setVisibility(8);
      }  
    i = titleBarStyle.getTitleBackgroundColor();
    if (StyleUtils.checkStyleValidity(i))
      setBackgroundColor(i); 
    i = titleBarStyle.getTitleLeftBackResource();
    if (StyleUtils.checkStyleValidity(i))
      this.ivLeftBack.setImageResource(i); 
    if (StyleUtils.checkStyleValidity(titleBarStyle.getTitleDefaultTextResId())) {
      str = getContext().getString(titleBarStyle.getTitleDefaultTextResId());
    } else {
      str = titleBarStyle.getTitleDefaultText();
    } 
    if (StyleUtils.checkTextValidity(str))
      this.tvTitle.setText(str); 
    i = titleBarStyle.getTitleTextSize();
    if (StyleUtils.checkSizeValidity(i))
      this.tvTitle.setTextSize(i); 
    i = titleBarStyle.getTitleTextColor();
    if (StyleUtils.checkStyleValidity(i))
      this.tvTitle.setTextColor(i); 
    if (this.config.isOnlySandboxDir) {
      this.ivArrow.setImageResource(R.drawable.ps_ic_trans_1px);
    } else {
      i = titleBarStyle.getTitleDrawableRightResource();
      if (StyleUtils.checkStyleValidity(i))
        this.ivArrow.setImageResource(i); 
    } 
    i = titleBarStyle.getTitleAlbumBackgroundResource();
    if (StyleUtils.checkStyleValidity(i))
      this.rlAlbumBg.setBackgroundResource(i); 
    if (titleBarStyle.isHideCancelButton()) {
      this.tvCancel.setVisibility(8);
    } else {
      this.tvCancel.setVisibility(0);
      i = titleBarStyle.getTitleCancelBackgroundResource();
      if (StyleUtils.checkStyleValidity(i))
        this.tvCancel.setBackgroundResource(i); 
      if (StyleUtils.checkStyleValidity(titleBarStyle.getTitleCancelTextResId())) {
        str = getContext().getString(titleBarStyle.getTitleCancelTextResId());
      } else {
        str = titleBarStyle.getTitleCancelText();
      } 
      if (StyleUtils.checkTextValidity(str))
        this.tvCancel.setText(str); 
      i = titleBarStyle.getTitleCancelTextColor();
      if (StyleUtils.checkStyleValidity(i))
        this.tvCancel.setTextColor(i); 
      i = titleBarStyle.getTitleCancelTextSize();
      if (StyleUtils.checkSizeValidity(i))
        this.tvCancel.setTextSize(i); 
    } 
    i = titleBarStyle.getPreviewDeleteBackgroundResource();
    if (StyleUtils.checkStyleValidity(i)) {
      this.ivDelete.setBackgroundResource(i);
    } else {
      this.ivDelete.setBackgroundResource(R.drawable.ps_ic_delete);
    } 
  }
  
  public static class OnTitleBarListener {
    public void onBackPressed() {}
    
    public void onShowAlbumPopWindow(View param1View) {}
    
    public void onTitleDoubleClick() {}
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\luck\picture\lib\widget\TitleBar.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */