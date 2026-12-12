package com.kongzue.dialogx.util;

import android.app.Activity;
import android.os.Build;
import android.os.Bundle;
import android.view.MotionEvent;
import android.view.View;
import androidx.appcompat.app.AppCompatActivity;
import com.kongzue.dialogx.R;
import com.kongzue.dialogx.interfaces.BaseDialog;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.List;

public class DialogXFloatingWindowActivity extends AppCompatActivity {
  static WeakReference<DialogXFloatingWindowActivity> dialogXFloatingWindowActivity;
  
  int fromActivityHashCode;
  
  boolean isScreenshot;
  
  List<String> shownDialogXList = new ArrayList<>();
  
  public static DialogXFloatingWindowActivity getDialogXFloatingWindowActivity() {
    WeakReference<DialogXFloatingWindowActivity> weakReference = dialogXFloatingWindowActivity;
    return (weakReference == null) ? null : weakReference.get();
  }
  
  public void finish() {
    WeakReference<DialogXFloatingWindowActivity> weakReference = dialogXFloatingWindowActivity;
    if (weakReference != null)
      weakReference.clear(); 
    dialogXFloatingWindowActivity = null;
    super.finish();
    if (Integer.valueOf(Build.VERSION.SDK_INT).intValue() > 5)
      overridePendingTransition(0, 0); 
  }
  
  public void finish(String paramString) {
    this.shownDialogXList.remove(paramString);
    if (this.shownDialogXList.isEmpty()) {
      WeakReference<DialogXFloatingWindowActivity> weakReference = dialogXFloatingWindowActivity;
      if (weakReference != null)
        weakReference.clear(); 
      dialogXFloatingWindowActivity = null;
      super.finish();
      if (Integer.valueOf(Build.VERSION.SDK_INT).intValue() > 5)
        overridePendingTransition(0, 0); 
    } 
  }
  
  public int getFromActivityHashCode() {
    return this.fromActivityHashCode;
  }
  
  public boolean isSameFrom(int paramInt) {
    boolean bool;
    if (paramInt == this.fromActivityHashCode) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public boolean isScreenshot() {
    return this.isScreenshot;
  }
  
  protected void onCreate(Bundle paramBundle) {
    dialogXFloatingWindowActivity = new WeakReference<>(this);
    super.onCreate(paramBundle);
    setContentView(R.layout.layout_dialogx_empty);
    int i = getIntent().getIntExtra("fromActivityUiStatus", 0);
    if (i == 0) {
      getWindow().getDecorView().setSystemUiVisibility(512);
    } else {
      getWindow().getDecorView().setSystemUiVisibility(i | 0x200);
    } 
    setFromActivityHashCode(getIntent().getIntExtra("from", 0));
    String str = getIntent().getStringExtra("dialogXKey");
    ActivityRunnable activityRunnable = BaseDialog.getActivityRunnable(str);
    if (activityRunnable == null) {
      finish();
    } else {
      this.shownDialogXList.add(str);
      activityRunnable.run((Activity)this);
    } 
    getWindow().getDecorView().setOnTouchListener(new View.OnTouchListener() {
          final DialogXFloatingWindowActivity this$0;
          
          public boolean onTouch(View param1View, MotionEvent param1MotionEvent) {
            return (param1MotionEvent.getAction() != 3 && BaseDialog.getTopActivity() != null && !(BaseDialog.getTopActivity() instanceof DialogXFloatingWindowActivity)) ? BaseDialog.getTopActivity().dispatchTouchEvent(param1MotionEvent) : false;
          }
        });
  }
  
  public DialogXFloatingWindowActivity setFromActivityHashCode(int paramInt) {
    this.fromActivityHashCode = paramInt;
    return this;
  }
  
  public DialogXFloatingWindowActivity setScreenshot(boolean paramBoolean) {
    this.isScreenshot = paramBoolean;
    return this;
  }
  
  public void showDialogX(String paramString) {
    ActivityRunnable activityRunnable = BaseDialog.getActivityRunnable(paramString);
    if (activityRunnable != null) {
      this.shownDialogXList.add(paramString);
      activityRunnable.run((Activity)this);
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\kongzue\dialog\\util\DialogXFloatingWindowActivity.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */