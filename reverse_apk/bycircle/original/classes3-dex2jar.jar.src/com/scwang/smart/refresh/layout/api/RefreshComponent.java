package com.scwang.smart.refresh.layout.api;

import android.view.View;
import com.scwang.smart.refresh.layout.constant.SpinnerStyle;
import com.scwang.smart.refresh.layout.listener.OnStateChangedListener;

public interface RefreshComponent extends OnStateChangedListener {
  SpinnerStyle getSpinnerStyle();
  
  View getView();
  
  boolean isSupportHorizontalDrag();
  
  int onFinish(RefreshLayout paramRefreshLayout, boolean paramBoolean);
  
  void onHorizontalDrag(float paramFloat, int paramInt1, int paramInt2);
  
  void onInitialized(RefreshKernel paramRefreshKernel, int paramInt1, int paramInt2);
  
  void onMoving(boolean paramBoolean, float paramFloat, int paramInt1, int paramInt2, int paramInt3);
  
  void onReleased(RefreshLayout paramRefreshLayout, int paramInt1, int paramInt2);
  
  void onStartAnimator(RefreshLayout paramRefreshLayout, int paramInt1, int paramInt2);
  
  void setPrimaryColors(int... paramVarArgs);
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\scwang\smart\refresh\layout\api\RefreshComponent.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */