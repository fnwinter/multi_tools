package com.kongzue.dialogx.util;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.os.Build;
import android.provider.Settings;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowManager;
import android.widget.FrameLayout;
import android.widget.Toast;
import com.kongzue.dialogx.DialogX;
import com.kongzue.dialogx.interfaces.BaseDialog;

public class WindowUtil {
  public static void dismiss(View paramView) {
    BaseDialog baseDialog = (BaseDialog)paramView.getTag();
    if (baseDialog != null && baseDialog.getOwnActivity() != null)
      ((WindowManager)baseDialog.getOwnActivity().getSystemService("window")).removeViewImmediate((View)paramView.getParent()); 
  }
  
  public static void show(Activity paramActivity, View paramView, boolean paramBoolean) {
    try {
      if (paramActivity.getWindow().getDecorView().isAttachedToWindow()) {
        showNow(paramActivity, paramView, paramBoolean);
      } else {
        View view = paramActivity.getWindow().getDecorView();
        Runnable runnable = new Runnable() {
            final Activity val$activity;
            
            final View val$dialogView;
            
            final boolean val$touchEnable;
            
            public void run() {
              WindowUtil.showNow(activity, dialogView, touchEnable);
            }
          };
        super(paramActivity, paramView, paramBoolean);
        view.post(runnable);
      } 
    } catch (Exception exception) {
      if (paramActivity != null && !paramActivity.isDestroyed())
        showNow(paramActivity, paramView, paramBoolean); 
    } 
  }
  
  private static void showNow(final Activity activity, View paramView, boolean paramBoolean) {
    Intent intent;
    if (DialogX.globalHoverWindow && !Settings.canDrawOverlays((Context)activity)) {
      Toast.makeText((Context)activity, "使用 DialogX.globalHoverWindow 必须开启悬浮窗权限", 1).show();
      intent = new Intent();
      intent.setAction("android.settings.action.MANAGE_OVERLAY_PERMISSION");
      activity.startActivity(intent);
      return;
    } 
    FrameLayout frameLayout = new FrameLayout((Context)activity);
    if (intent.getParent() != null)
      ((ViewGroup)intent.getParent()).removeView((View)intent); 
    frameLayout.addView((View)intent, (ViewGroup.LayoutParams)new FrameLayout.LayoutParams(-1, -1));
    WindowManager windowManager = (WindowManager)activity.getSystemService("window");
    WindowManager.LayoutParams layoutParams = new WindowManager.LayoutParams();
    layoutParams.gravity = 16;
    layoutParams.format = -2;
    if (DialogX.globalHoverWindow) {
      layoutParams.type = 2038;
    } else {
      layoutParams.type = 1003;
    } 
    layoutParams.flags = 201327872;
    if (!paramBoolean)
      intent.setOnTouchListener(new View.OnTouchListener() {
            final Activity val$activity;
            
            public boolean onTouch(View param1View, MotionEvent param1MotionEvent) {
              for (int i = BaseDialog.getRunningDialogList().size() - 1; i >= 0; i--) {
                BaseDialog baseDialog = BaseDialog.getRunningDialogList().get(i);
                if (!(baseDialog instanceof com.kongzue.dialogx.interfaces.NoTouchInterface) && baseDialog.getOwnActivity() == activity)
                  return (baseDialog.getDialogView() == null) ? false : baseDialog.getOwnActivity().dispatchTouchEvent(param1MotionEvent); 
              } 
              return activity.dispatchTouchEvent(param1MotionEvent);
            }
          }); 
    if (Build.VERSION.SDK_INT >= 28)
      layoutParams.layoutInDisplayCutoutMode = 1; 
    windowManager.addView((View)frameLayout, (ViewGroup.LayoutParams)layoutParams);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\kongzue\dialog\\util\WindowUtil.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */