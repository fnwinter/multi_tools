package com.angcyo.tablayout;

import android.view.View;
import android.widget.TextView;
import kotlin.Metadata;

@Metadata(d1 = {"\0000\n\002\030\002\n\002\020\000\n\002\b\002\n\002\020\002\n\000\n\002\030\002\n\000\n\002\020\b\n\002\b\002\n\002\020\007\n\002\b\005\n\002\030\002\n\002\b\005\b\026\030\0002\0020\001B\005¢\006\002\020\002J*\020\003\032\0020\0042\b\020\005\032\004\030\0010\0062\006\020\007\032\0020\b2\006\020\t\032\0020\b2\006\020\n\032\0020\013H\026J*\020\f\032\0020\0042\b\020\005\032\004\030\0010\0062\006\020\007\032\0020\b2\006\020\t\032\0020\b2\006\020\n\032\0020\013H\026J*\020\r\032\0020\0042\b\020\005\032\004\030\0010\0062\006\020\016\032\0020\0132\006\020\017\032\0020\0132\006\020\n\032\0020\013H\026J*\020\020\032\0020\0042\b\020\005\032\004\030\0010\0212\006\020\022\032\0020\0132\006\020\023\032\0020\0132\006\020\n\032\0020\013H\026J\032\020\024\032\0020\0042\b\020\005\032\004\030\0010\0062\006\020\025\032\0020\bH\026¨\006\026"}, d2 = {"Lcom/angcyo/tablayout/TabGradientCallback;", "", "()V", "onGradientColor", "", "view", "Landroid/view/View;", "startColor", "", "endColor", "percent", "", "onGradientIcoColor", "onGradientScale", "startScale", "endScale", "onGradientTextSize", "Landroid/widget/TextView;", "startTextSize", "endTextSize", "onUpdateIcoColor", "color", "TabLayout_release"}, k = 1, mv = {1, 9, 0}, xi = 48)
public class TabGradientCallback {
  public void onGradientColor(View paramView, int paramInt1, int paramInt2, float paramFloat) {
    if (paramView instanceof TextView) {
      TextView textView = (TextView)paramView;
    } else {
      paramView = null;
    } 
    if (paramView != null)
      paramView.setTextColor(LibExKt.evaluateColor(paramFloat, paramInt1, paramInt2)); 
  }
  
  public void onGradientIcoColor(View paramView, int paramInt1, int paramInt2, float paramFloat) {
    onUpdateIcoColor(paramView, LibExKt.evaluateColor(paramFloat, paramInt1, paramInt2));
  }
  
  public void onGradientScale(View paramView, float paramFloat1, float paramFloat2, float paramFloat3) {
    if (paramView != null) {
      paramFloat1 += (paramFloat2 - paramFloat1) * paramFloat3;
      paramView.setScaleX(paramFloat1);
      paramView.setScaleY(paramFloat1);
    } 
  }
  
  public void onGradientTextSize(TextView paramTextView, float paramFloat1, float paramFloat2, float paramFloat3) {
    if (paramTextView != null)
      paramTextView.setTextSize(0, paramFloat1 + (paramFloat2 - paramFloat1) * paramFloat3); 
  }
  
  public void onUpdateIcoColor(View paramView, int paramInt) {
    if (paramView != null)
      LibExKt.tintDrawableColor(paramView, paramInt); 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\angcyo\tablayout\TabGradientCallback.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */