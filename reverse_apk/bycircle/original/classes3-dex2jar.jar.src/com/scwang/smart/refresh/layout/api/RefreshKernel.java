package com.scwang.smart.refresh.layout.api;

import android.animation.ValueAnimator;
import com.scwang.smart.refresh.layout.constant.RefreshState;

public interface RefreshKernel {
  ValueAnimator animSpinner(int paramInt);
  
  RefreshKernel finishTwoLevel();
  
  RefreshContent getRefreshContent();
  
  RefreshLayout getRefreshLayout();
  
  RefreshKernel moveSpinner(int paramInt, boolean paramBoolean);
  
  RefreshKernel requestDefaultTranslationContentFor(RefreshComponent paramRefreshComponent, boolean paramBoolean);
  
  RefreshKernel requestDrawBackgroundFor(RefreshComponent paramRefreshComponent, int paramInt);
  
  RefreshKernel requestFloorBottomPullUpToCloseRate(float paramFloat);
  
  RefreshKernel requestFloorDuration(int paramInt);
  
  RefreshKernel requestNeedTouchEventFor(RefreshComponent paramRefreshComponent, boolean paramBoolean);
  
  RefreshKernel requestRemeasureHeightFor(RefreshComponent paramRefreshComponent);
  
  RefreshKernel setState(RefreshState paramRefreshState);
  
  RefreshKernel startTwoLevel(boolean paramBoolean);
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\scwang\smart\refresh\layout\api\RefreshKernel.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */