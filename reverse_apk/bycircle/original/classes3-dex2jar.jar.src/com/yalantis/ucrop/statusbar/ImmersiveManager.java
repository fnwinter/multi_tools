package com.yalantis.ucrop.statusbar;

import android.app.Activity;
import android.content.Context;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.widget.FrameLayout;
import androidx.appcompat.app.AppCompatActivity;
import com.yalantis.ucrop.util.DensityUtil;

public class ImmersiveManager {
  private static final String TAG_FAKE_STATUS_BAR_VIEW = "TAG_FAKE_STATUS_BAR_VIEW";
  
  private static final String TAG_MARGIN_ADDED = "TAG_MARGIN_ADDED";
  
  public static void immersiveAboveAPI23(AppCompatActivity paramAppCompatActivity, int paramInt1, int paramInt2, boolean paramBoolean) {
    immersiveAboveAPI23(paramAppCompatActivity, false, false, paramInt1, paramInt2, paramBoolean);
  }
  
  public static void immersiveAboveAPI23(AppCompatActivity paramAppCompatActivity, boolean paramBoolean1, boolean paramBoolean2, int paramInt1, int paramInt2, boolean paramBoolean3) {
    try {
      Window window = paramAppCompatActivity.getWindow();
      boolean bool2 = false;
      boolean bool1 = true;
      if (paramBoolean1 && paramBoolean2) {
        window.clearFlags(201326592);
        paramBoolean1 = bool2;
        if (paramInt1 == 0)
          paramBoolean1 = true; 
        LightStatusBarUtils.setLightStatusBar((Activity)paramAppCompatActivity, true, true, paramBoolean1, paramBoolean3);
        window.addFlags(-2147483648);
      } else if (!paramBoolean1 && !paramBoolean2) {
        window.requestFeature(1);
        window.clearFlags(201326592);
        if (paramInt1 == 0) {
          paramBoolean1 = bool1;
        } else {
          paramBoolean1 = false;
        } 
        LightStatusBarUtils.setLightStatusBar((Activity)paramAppCompatActivity, false, false, paramBoolean1, paramBoolean3);
        window.addFlags(-2147483648);
      } else if (!paramBoolean1) {
        window.requestFeature(1);
        window.clearFlags(201326592);
        if (paramInt1 == 0) {
          paramBoolean1 = true;
        } else {
          paramBoolean1 = false;
        } 
        LightStatusBarUtils.setLightStatusBar((Activity)paramAppCompatActivity, false, true, paramBoolean1, paramBoolean3);
        window.addFlags(-2147483648);
      } else {
        return;
      } 
      window.setStatusBarColor(paramInt1);
      window.setNavigationBarColor(paramInt2);
    } catch (Exception exception) {
      exception.printStackTrace();
    } 
  }
  
  private static void initBarBelowLOLLIPOP(Activity paramActivity) {
    paramActivity.getWindow().addFlags(67108864);
    setupStatusBarView(paramActivity);
  }
  
  private static void setupStatusBarView(Activity paramActivity) {
    Window window = paramActivity.getWindow();
    View view2 = window.getDecorView().findViewWithTag("TAG_FAKE_STATUS_BAR_VIEW");
    View view1 = view2;
    if (view2 == null) {
      view1 = new View((Context)paramActivity);
      FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(-1, DensityUtil.getStatusBarHeight((Context)paramActivity));
      layoutParams.gravity = 48;
      view1.setLayoutParams((ViewGroup.LayoutParams)layoutParams);
      view1.setVisibility(0);
      view1.setTag("TAG_MARGIN_ADDED");
      ((ViewGroup)window.getDecorView()).addView(view1);
    } 
    view1.setBackgroundColor(0);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\yalanti\\ucrop\statusbar\ImmersiveManager.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */