package com.lxj.xpopup.impl;

import android.content.Context;
import android.graphics.Color;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.TextView;
import androidx.transition.ChangeBounds;
import androidx.transition.Transition;
import androidx.transition.TransitionManager;
import androidx.transition.TransitionSet;
import com.google.android.material.transition.MaterialFade;
import com.lxj.xpopup.R;
import com.lxj.xpopup.core.CenterPopupView;
import com.lxj.xpopup.util.XPopupUtils;

public class LoadingPopupView extends CenterPopupView {
  private boolean firstShow = true;
  
  private Style loadingStyle = Style.Spinner;
  
  private View progressBar;
  
  private View spinnerView;
  
  private CharSequence title;
  
  private TextView tv_title;
  
  public LoadingPopupView(Context paramContext, int paramInt) {
    super(paramContext);
    this.bindLayoutId = paramInt;
    addInnerContent();
  }
  
  protected int getImplLayoutId() {
    int i;
    if (this.bindLayoutId != 0) {
      i = this.bindLayoutId;
    } else {
      i = R.layout._xpopup_center_impl_loading;
    } 
    return i;
  }
  
  protected void onCreate() {
    super.onCreate();
    this.tv_title = (TextView)findViewById(R.id.tv_title);
    this.progressBar = findViewById(R.id.loadProgress);
    this.spinnerView = findViewById(R.id.loadview);
    getPopupImplView().setElevation(10.0F);
    if (this.bindLayoutId == 0)
      getPopupImplView().setBackground(XPopupUtils.createDrawable(Color.parseColor("#212121"), this.popupInfo.borderRadius)); 
    setup();
  }
  
  protected void onDismiss() {
    super.onDismiss();
    this.firstShow = true;
  }
  
  protected void onShow() {
    super.onShow();
    this.firstShow = false;
  }
  
  public LoadingPopupView setStyle(Style paramStyle) {
    this.loadingStyle = paramStyle;
    setup();
    return this;
  }
  
  public LoadingPopupView setTitle(CharSequence paramCharSequence) {
    this.title = paramCharSequence;
    setup();
    return this;
  }
  
  protected void setup() {
    post(new Runnable() {
          final LoadingPopupView this$0;
          
          public void run() {
            if (!LoadingPopupView.this.firstShow) {
              TransitionSet transitionSet = (new TransitionSet()).setDuration(LoadingPopupView.this.getAnimationDuration()).addTransition((Transition)new MaterialFade()).addTransition((Transition)new ChangeBounds());
              TransitionManager.beginDelayedTransition((ViewGroup)LoadingPopupView.this.centerPopupContainer, (Transition)transitionSet);
            } 
            if (LoadingPopupView.this.title == null || LoadingPopupView.this.title.length() == 0) {
              XPopupUtils.setVisible((View)LoadingPopupView.this.tv_title, false);
            } else {
              XPopupUtils.setVisible((View)LoadingPopupView.this.tv_title, true);
              if (LoadingPopupView.this.tv_title != null)
                LoadingPopupView.this.tv_title.setText(LoadingPopupView.this.title); 
            } 
            if (LoadingPopupView.this.loadingStyle == LoadingPopupView.Style.Spinner) {
              XPopupUtils.setVisible(LoadingPopupView.this.progressBar, false);
              XPopupUtils.setVisible(LoadingPopupView.this.spinnerView, true);
            } else {
              XPopupUtils.setVisible(LoadingPopupView.this.progressBar, true);
              XPopupUtils.setVisible(LoadingPopupView.this.spinnerView, false);
            } 
          }
        });
  }
  
  public enum Style {
    ProgressBar, Spinner;
    
    private static final Style[] $VALUES;
    
    static {
      Style style2 = new Style("Spinner", 0);
      Spinner = style2;
      Style style1 = new Style("ProgressBar", 1);
      ProgressBar = style1;
      $VALUES = new Style[] { style2, style1 };
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\lxj\xpopup\impl\LoadingPopupView.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */