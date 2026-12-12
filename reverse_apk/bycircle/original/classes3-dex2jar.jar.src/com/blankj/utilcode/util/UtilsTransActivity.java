package com.blankj.utilcode.util;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.os.Bundle;
import android.view.MotionEvent;
import androidx.appcompat.app.AppCompatActivity;
import java.io.Serializable;
import java.util.HashMap;
import java.util.Map;

public class UtilsTransActivity extends AppCompatActivity {
  private static final Map<UtilsTransActivity, TransActivityDelegate> CALLBACK_MAP = new HashMap<>();
  
  protected static final String EXTRA_DELEGATE = "extra_delegate";
  
  public static void start(Activity paramActivity, Utils.Consumer<Intent> paramConsumer, TransActivityDelegate paramTransActivityDelegate) {
    start(paramActivity, paramConsumer, paramTransActivityDelegate, UtilsTransActivity.class);
  }
  
  protected static void start(Activity paramActivity, Utils.Consumer<Intent> paramConsumer, TransActivityDelegate paramTransActivityDelegate, Class<?> paramClass) {
    if (paramTransActivityDelegate == null)
      return; 
    Intent intent = new Intent((Context)Utils.getApp(), paramClass);
    intent.putExtra("extra_delegate", paramTransActivityDelegate);
    if (paramConsumer != null)
      paramConsumer.accept(intent); 
    if (paramActivity == null) {
      intent.addFlags(268435456);
      Utils.getApp().startActivity(intent);
    } else {
      paramActivity.startActivity(intent);
    } 
  }
  
  public static void start(Activity paramActivity, TransActivityDelegate paramTransActivityDelegate) {
    start(paramActivity, (Utils.Consumer<Intent>)null, paramTransActivityDelegate, UtilsTransActivity.class);
  }
  
  public static void start(Utils.Consumer<Intent> paramConsumer, TransActivityDelegate paramTransActivityDelegate) {
    start((Activity)null, paramConsumer, paramTransActivityDelegate, UtilsTransActivity.class);
  }
  
  public static void start(TransActivityDelegate paramTransActivityDelegate) {
    start((Activity)null, (Utils.Consumer<Intent>)null, paramTransActivityDelegate, UtilsTransActivity.class);
  }
  
  public boolean dispatchTouchEvent(MotionEvent paramMotionEvent) {
    TransActivityDelegate transActivityDelegate = CALLBACK_MAP.get(this);
    return (transActivityDelegate == null) ? super.dispatchTouchEvent(paramMotionEvent) : (transActivityDelegate.dispatchTouchEvent(this, paramMotionEvent) ? true : super.dispatchTouchEvent(paramMotionEvent));
  }
  
  protected void onActivityResult(int paramInt1, int paramInt2, Intent paramIntent) {
    super.onActivityResult(paramInt1, paramInt2, paramIntent);
    TransActivityDelegate transActivityDelegate = CALLBACK_MAP.get(this);
    if (transActivityDelegate == null)
      return; 
    transActivityDelegate.onActivityResult(this, paramInt1, paramInt2, paramIntent);
  }
  
  protected void onCreate(Bundle paramBundle) {
    overridePendingTransition(0, 0);
    Serializable serializable = getIntent().getSerializableExtra("extra_delegate");
    if (!(serializable instanceof TransActivityDelegate)) {
      super.onCreate(paramBundle);
      finish();
      return;
    } 
    serializable = serializable;
    CALLBACK_MAP.put(this, serializable);
    serializable.onCreateBefore(this, paramBundle);
    super.onCreate(paramBundle);
    serializable.onCreated(this, paramBundle);
  }
  
  protected void onDestroy() {
    super.onDestroy();
    Map<UtilsTransActivity, TransActivityDelegate> map = CALLBACK_MAP;
    TransActivityDelegate transActivityDelegate = map.get(this);
    if (transActivityDelegate == null)
      return; 
    transActivityDelegate.onDestroy(this);
    map.remove(this);
  }
  
  protected void onPause() {
    overridePendingTransition(0, 0);
    super.onPause();
    TransActivityDelegate transActivityDelegate = CALLBACK_MAP.get(this);
    if (transActivityDelegate == null)
      return; 
    transActivityDelegate.onPaused(this);
  }
  
  public void onRequestPermissionsResult(int paramInt, String[] paramArrayOfString, int[] paramArrayOfint) {
    super.onRequestPermissionsResult(paramInt, paramArrayOfString, paramArrayOfint);
    TransActivityDelegate transActivityDelegate = CALLBACK_MAP.get(this);
    if (transActivityDelegate == null)
      return; 
    transActivityDelegate.onRequestPermissionsResult(this, paramInt, paramArrayOfString, paramArrayOfint);
  }
  
  protected void onResume() {
    super.onResume();
    TransActivityDelegate transActivityDelegate = CALLBACK_MAP.get(this);
    if (transActivityDelegate == null)
      return; 
    transActivityDelegate.onResumed(this);
  }
  
  protected void onSaveInstanceState(Bundle paramBundle) {
    super.onSaveInstanceState(paramBundle);
    TransActivityDelegate transActivityDelegate = CALLBACK_MAP.get(this);
    if (transActivityDelegate == null)
      return; 
    transActivityDelegate.onSaveInstanceState(this, paramBundle);
  }
  
  protected void onStart() {
    super.onStart();
    TransActivityDelegate transActivityDelegate = CALLBACK_MAP.get(this);
    if (transActivityDelegate == null)
      return; 
    transActivityDelegate.onStarted(this);
  }
  
  protected void onStop() {
    super.onStop();
    TransActivityDelegate transActivityDelegate = CALLBACK_MAP.get(this);
    if (transActivityDelegate == null)
      return; 
    transActivityDelegate.onStopped(this);
  }
  
  public static abstract class TransActivityDelegate implements Serializable {
    public boolean dispatchTouchEvent(UtilsTransActivity param1UtilsTransActivity, MotionEvent param1MotionEvent) {
      return false;
    }
    
    public void onActivityResult(UtilsTransActivity param1UtilsTransActivity, int param1Int1, int param1Int2, Intent param1Intent) {}
    
    public void onCreateBefore(UtilsTransActivity param1UtilsTransActivity, Bundle param1Bundle) {}
    
    public void onCreated(UtilsTransActivity param1UtilsTransActivity, Bundle param1Bundle) {}
    
    public void onDestroy(UtilsTransActivity param1UtilsTransActivity) {}
    
    public void onPaused(UtilsTransActivity param1UtilsTransActivity) {}
    
    public void onRequestPermissionsResult(UtilsTransActivity param1UtilsTransActivity, int param1Int, String[] param1ArrayOfString, int[] param1ArrayOfint) {}
    
    public void onResumed(UtilsTransActivity param1UtilsTransActivity) {}
    
    public void onSaveInstanceState(UtilsTransActivity param1UtilsTransActivity, Bundle param1Bundle) {}
    
    public void onStarted(UtilsTransActivity param1UtilsTransActivity) {}
    
    public void onStopped(UtilsTransActivity param1UtilsTransActivity) {}
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\blank\\utilcod\\util\UtilsTransActivity.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */