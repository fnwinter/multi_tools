package com.scwang.smart.refresh.header.falsify;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.DashPathEffect;
import android.graphics.Paint;
import android.graphics.PathEffect;
import android.util.AttributeSet;
import android.view.View;
import android.widget.TextView;
import com.scwang.smart.refresh.layout.api.RefreshHeader;
import com.scwang.smart.refresh.layout.api.RefreshKernel;
import com.scwang.smart.refresh.layout.api.RefreshLayout;
import com.scwang.smart.refresh.layout.constant.RefreshState;
import com.scwang.smart.refresh.layout.simple.SimpleComponent;
import com.scwang.smart.refresh.layout.util.SmartUtil;

public abstract class FalsifyAbstract extends SimpleComponent implements RefreshHeader {
  protected RefreshKernel mRefreshKernel;
  
  protected FalsifyAbstract(Context paramContext, AttributeSet paramAttributeSet, int paramInt) {
    super(paramContext, paramAttributeSet, paramInt);
  }
  
  protected void dispatchDraw(Canvas paramCanvas) {
    super.dispatchDraw(paramCanvas);
    if (isInEditMode()) {
      int i = SmartUtil.dp2px(5.0F);
      Context context = getContext();
      Paint paint = new Paint();
      paint.setStyle(Paint.Style.STROKE);
      paint.setColor(-858993460);
      paint.setStrokeWidth(SmartUtil.dp2px(1.0F));
      float f = i;
      paint.setPathEffect((PathEffect)new DashPathEffect(new float[] { f, f, f, f }, 1.0F));
      paramCanvas.drawRect(f, f, (getWidth() - i), (getBottom() - i), paint);
      TextView textView = new TextView(context);
      textView.setText(context.getString(R.string.srl_component_falsify, new Object[] { getClass().getSimpleName(), Float.valueOf(SmartUtil.px2dp(getHeight())) }));
      textView.setTextColor(-858993460);
      textView.setGravity(17);
      textView.measure(View.MeasureSpec.makeMeasureSpec(getWidth(), 1073741824), View.MeasureSpec.makeMeasureSpec(getHeight(), 1073741824));
      textView.layout(0, 0, getWidth(), getHeight());
      textView.draw(paramCanvas);
    } 
  }
  
  public void onInitialized(RefreshKernel paramRefreshKernel, int paramInt1, int paramInt2) {
    this.mRefreshKernel = paramRefreshKernel;
  }
  
  public void onReleased(RefreshLayout paramRefreshLayout, int paramInt1, int paramInt2) {
    RefreshKernel refreshKernel = this.mRefreshKernel;
    if (refreshKernel != null) {
      refreshKernel.setState(RefreshState.None);
      this.mRefreshKernel.setState(RefreshState.RefreshFinish);
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\scwang\smart\refresh\header\falsify\FalsifyAbstract.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */