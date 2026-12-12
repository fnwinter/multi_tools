package com.youth.banner.indicator;

import android.view.View;
import com.youth.banner.config.IndicatorConfig;
import com.youth.banner.listener.OnPageChangeListener;

public interface Indicator extends OnPageChangeListener {
  IndicatorConfig getIndicatorConfig();
  
  View getIndicatorView();
  
  void onPageChanged(int paramInt1, int paramInt2);
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\youth\banner\indicator\Indicator.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */