package com.ltwoo.estep.view;

import android.content.Context;
import android.util.AttributeSet;
import android.view.MotionEvent;
import android.view.View;
import cn.jzvd.JzvdStd;

public class JzvdStdAssert extends JzvdStd {
  public JzvdStdAssert(Context paramContext) {
    super(paramContext);
  }
  
  public JzvdStdAssert(Context paramContext, AttributeSet paramAttributeSet) {
    super(paramContext, paramAttributeSet);
  }
  
  public void changeUiToComplete() {
    super.changeUiToComplete();
    this.bottomContainer.setVisibility(8);
    this.bottomProgressBar.setVisibility(8);
    this.loadingProgressBar.setVisibility(8);
  }
  
  public void changeUiToPreparing() {
    super.changeUiToPreparing();
    this.bottomContainer.setVisibility(8);
    this.bottomProgressBar.setVisibility(8);
    this.loadingProgressBar.setVisibility(8);
  }
  
  public void dissmissControlView() {
    if (this.state != 0 && this.state != 8 && this.state != 7)
      post(new JzvdStdAssert$$ExternalSyntheticLambda0(this)); 
  }
  
  public void onPrepared() {
    this.state = 4;
    if (!this.preloading) {
      this.mediaInterface.start();
      this.preloading = false;
    } 
    onStatePlaying();
    this.fullscreenButton.setVisibility(8);
    this.bottomContainer.setVisibility(8);
    this.bottomProgressBar.setVisibility(8);
  }
  
  public void onStateAutoComplete() {
    startVideoAfterPreloading();
  }
  
  public boolean onTouch(View paramView, MotionEvent paramMotionEvent) {
    return false;
  }
  
  public void updateStartImage() {
    super.updateStartImage();
    this.startButton.setVisibility(8);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\view\JzvdStdAssert.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */