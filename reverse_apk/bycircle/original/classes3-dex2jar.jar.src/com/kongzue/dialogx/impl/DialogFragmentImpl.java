package com.kongzue.dialogx.impl;

import android.app.Activity;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.os.Build;
import android.os.Bundle;
import android.util.Log;
import android.view.LayoutInflater;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.view.WindowManager;
import androidx.fragment.app.DialogFragment;
import androidx.fragment.app.Fragment;
import androidx.fragment.app.FragmentManager;
import androidx.fragment.app.FragmentTransaction;
import com.kongzue.dialogx.DialogX;
import com.kongzue.dialogx.interfaces.BaseDialog;
import java.lang.ref.WeakReference;

public class DialogFragmentImpl extends DialogFragment {
  WeakReference<Activity> activityWeakReference = null;
  
  private BaseDialog baseDialog;
  
  private View dialogView;
  
  public DialogFragmentImpl(BaseDialog paramBaseDialog, View paramView) {
    this.dialogView = paramView;
    this.baseDialog = paramBaseDialog;
  }
  
  public void dismiss() {
    dismissAllowingStateLoss();
  }
  
  public View onCreateView(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, Bundle paramBundle) {
    return this.dialogView;
  }
  
  public void onStart() {
    super.onStart();
    if (BaseDialog.getTopActivity() != null && BaseDialog.getTopActivity() instanceof Activity)
      this.activityWeakReference = new WeakReference<>(BaseDialog.getTopActivity()); 
    WeakReference<Activity> weakReference = this.activityWeakReference;
    if (weakReference != null && weakReference.get() != null) {
      char c;
      final Activity activity = this.activityWeakReference.get();
      if (getDialog() == null)
        return; 
      Window window = getDialog().getWindow();
      if (window == null)
        return; 
      window.clearFlags(8);
      window.setSoftInputMode(16);
      WindowManager.LayoutParams layoutParams = window.getAttributes();
      layoutParams.width = -1;
      layoutParams.height = -1;
      layoutParams.dimAmount = 0.0F;
      layoutParams.format = -2;
      this.dialogView.setOnTouchListener(new View.OnTouchListener() {
            final DialogFragmentImpl this$0;
            
            final Activity val$activity;
            
            public boolean onTouch(View param1View, MotionEvent param1MotionEvent) {
              for (BaseDialog baseDialog : BaseDialog.getRunningDialogList()) {
                if (baseDialog.getOwnActivity() == activity && baseDialog != DialogFragmentImpl.this.baseDialog && !(baseDialog instanceof com.kongzue.dialogx.interfaces.NoTouchInterface)) {
                  Log.e(">>>", "onTouch: " + baseDialog);
                  baseDialog.getDialogView().dispatchTouchEvent(param1MotionEvent);
                  return true;
                } 
              } 
              return activity.dispatchTouchEvent(param1MotionEvent);
            }
          });
      window.setAttributes(layoutParams);
      window.addFlags(67108864);
      window.getDecorView().setPadding(0, 0, 0, 0);
      if (Build.VERSION.SDK_INT >= 28)
        layoutParams.layoutInDisplayCutoutMode = 1; 
      window.setBackgroundDrawable((Drawable)new ColorDrawable(0));
      if (activity != null && (activity.getWindow().getDecorView().getSystemUiVisibility() & 0x2000) == 8192) {
        c = '─';
      } else {
        c = 'Ԁ';
      } 
      window.getDecorView().setSystemUiVisibility(c);
      window.addFlags(-2013265920);
      window.setStatusBarColor(0);
      window.setNavigationBarColor(0);
    } 
  }
  
  public void show(FragmentManager paramFragmentManager, String paramString) {
    if (paramFragmentManager == null) {
      DialogX.error("DialogX.DialogFragment 模式无法支持非 AppCompatActivity 启动。");
      return;
    } 
    FragmentTransaction fragmentTransaction = paramFragmentManager.beginTransaction();
    fragmentTransaction.add((Fragment)this, paramString);
    fragmentTransaction.commitAllowingStateLoss();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\kongzue\dialogx\impl\DialogFragmentImpl.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */