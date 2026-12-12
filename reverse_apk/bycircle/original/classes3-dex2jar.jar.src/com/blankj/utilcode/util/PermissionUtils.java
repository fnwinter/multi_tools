package com.blankj.utilcode.util;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.net.Uri;
import android.os.Bundle;
import android.provider.Settings;
import android.util.Log;
import android.util.Pair;
import android.view.MotionEvent;
import androidx.core.content.ContextCompat;
import com.blankj.utilcode.constant.PermissionConstants;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collection;
import java.util.Collections;
import java.util.Iterator;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Set;

public final class PermissionUtils {
  private static PermissionUtils sInstance;
  
  private static SimpleCallback sSimpleCallback4DrawOverlays;
  
  private static SimpleCallback sSimpleCallback4WriteSettings;
  
  private FullCallback mFullCallback;
  
  private OnExplainListener mOnExplainListener;
  
  private OnRationaleListener mOnRationaleListener;
  
  private Set<String> mPermissions;
  
  private List<String> mPermissionsDenied;
  
  private List<String> mPermissionsDeniedForever;
  
  private List<String> mPermissionsGranted;
  
  private String[] mPermissionsParam;
  
  private List<String> mPermissionsRequest;
  
  private SimpleCallback mSimpleCallback;
  
  private SingleCallback mSingleCallback;
  
  private ThemeCallback mThemeCallback;
  
  private PermissionUtils(String... paramVarArgs) {
    this.mPermissionsParam = paramVarArgs;
    sInstance = this;
  }
  
  public static List<String> getPermissions() {
    return getPermissions(Utils.getApp().getPackageName());
  }
  
  public static List<String> getPermissions(String paramString) {
    PackageManager packageManager = Utils.getApp().getPackageManager();
    try {
      String[] arrayOfString = (packageManager.getPackageInfo(paramString, 4096)).requestedPermissions;
      return (arrayOfString == null) ? Collections.emptyList() : Arrays.asList(arrayOfString);
    } catch (android.content.pm.PackageManager.NameNotFoundException nameNotFoundException) {
      nameNotFoundException.printStackTrace();
      return Collections.emptyList();
    } 
  }
  
  private void getPermissionsStatus(Activity paramActivity) {
    for (String str : this.mPermissionsRequest) {
      if (isGranted(str)) {
        this.mPermissionsGranted.add(str);
        continue;
      } 
      this.mPermissionsDenied.add(str);
      if (!paramActivity.shouldShowRequestPermissionRationale(str))
        this.mPermissionsDeniedForever.add(str); 
    } 
  }
  
  private static Pair<List<String>, List<String>> getRequestAndDeniedPermissions(String... paramVarArgs) {
    ArrayList<String> arrayList1 = new ArrayList();
    ArrayList<String> arrayList2 = new ArrayList();
    List<String> list = getPermissions();
    int i = paramVarArgs.length;
    for (byte b = 0; b < i; b++) {
      String str = paramVarArgs[b];
      String[] arrayOfString = PermissionConstants.getPermissions(str);
      int j = arrayOfString.length;
      byte b1 = 0;
      boolean bool = false;
      while (b1 < j) {
        String str1 = arrayOfString[b1];
        if (list.contains(str1)) {
          arrayList1.add(str1);
          bool = true;
        } 
        b1++;
      } 
      if (!bool) {
        arrayList2.add(str);
        Log.e("PermissionUtils", "U should add the permission of " + str + " in manifest.");
      } 
    } 
    return Pair.create(arrayList1, arrayList2);
  }
  
  private static boolean isGranted(String paramString) {
    boolean bool;
    if (ContextCompat.checkSelfPermission((Context)Utils.getApp(), paramString) == 0) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public static boolean isGranted(String... paramVarArgs) {
    Pair<List<String>, List<String>> pair = getRequestAndDeniedPermissions(paramVarArgs);
    if (!((List)pair.second).isEmpty())
      return false; 
    Iterator<String> iterator = ((List)pair.first).iterator();
    while (iterator.hasNext()) {
      if (!isGranted(iterator.next()))
        return false; 
    } 
    return true;
  }
  
  public static boolean isGrantedDrawOverlays() {
    return Settings.canDrawOverlays((Context)Utils.getApp());
  }
  
  public static boolean isGrantedWriteSettings() {
    return Settings.System.canWrite((Context)Utils.getApp());
  }
  
  public static void launchAppDetailsSettings() {
    Intent intent = UtilsBridge.getLaunchAppDetailsSettingsIntent(Utils.getApp().getPackageName(), true);
    if (!UtilsBridge.isIntentAvailable(intent))
      return; 
    Utils.getApp().startActivity(intent);
  }
  
  private void onRequestPermissionsResult(Activity paramActivity) {
    getPermissionsStatus(paramActivity);
    requestCallback();
  }
  
  public static PermissionUtils permission(String... paramVarArgs) {
    return new PermissionUtils(paramVarArgs);
  }
  
  public static PermissionUtils permissionGroup(String... paramVarArgs) {
    return permission(paramVarArgs);
  }
  
  private void rationalInner(final UtilsTransActivity activity, final Runnable againRunnable) {
    getPermissionsStatus((Activity)activity);
    this.mOnRationaleListener.rationale(activity, new OnRationaleListener.ShouldRequest() {
          final PermissionUtils this$0;
          
          final UtilsTransActivity val$activity;
          
          final Runnable val$againRunnable;
          
          public void again(boolean param1Boolean) {
            if (param1Boolean) {
              PermissionUtils.access$002(PermissionUtils.this, new ArrayList());
              PermissionUtils.access$102(PermissionUtils.this, new ArrayList());
              againRunnable.run();
            } else {
              activity.finish();
              PermissionUtils.this.requestCallback();
            } 
          }
        });
  }
  
  private void requestCallback() {
    SingleCallback singleCallback = this.mSingleCallback;
    if (singleCallback != null) {
      singleCallback.callback(this.mPermissionsDenied.isEmpty(), this.mPermissionsGranted, this.mPermissionsDeniedForever, this.mPermissionsDenied);
      this.mSingleCallback = null;
    } 
    if (this.mSimpleCallback != null) {
      if (this.mPermissionsDenied.isEmpty()) {
        this.mSimpleCallback.onGranted();
      } else {
        this.mSimpleCallback.onDenied();
      } 
      this.mSimpleCallback = null;
    } 
    if (this.mFullCallback != null) {
      if (this.mPermissionsRequest.size() == 0 || this.mPermissionsGranted.size() > 0)
        this.mFullCallback.onGranted(this.mPermissionsGranted); 
      if (!this.mPermissionsDenied.isEmpty())
        this.mFullCallback.onDenied(this.mPermissionsDeniedForever, this.mPermissionsDenied); 
      this.mFullCallback = null;
    } 
    this.mOnRationaleListener = null;
    this.mThemeCallback = null;
  }
  
  public static void requestDrawOverlays(SimpleCallback paramSimpleCallback) {
    if (isGrantedDrawOverlays()) {
      if (paramSimpleCallback != null)
        paramSimpleCallback.onGranted(); 
      return;
    } 
    sSimpleCallback4DrawOverlays = paramSimpleCallback;
    PermissionActivityImpl.start(3);
  }
  
  public static void requestWriteSettings(SimpleCallback paramSimpleCallback) {
    if (isGrantedWriteSettings()) {
      if (paramSimpleCallback != null)
        paramSimpleCallback.onGranted(); 
      return;
    } 
    sSimpleCallback4WriteSettings = paramSimpleCallback;
    PermissionActivityImpl.start(2);
  }
  
  private boolean shouldRationale(UtilsTransActivity paramUtilsTransActivity, Runnable paramRunnable) {
    OnRationaleListener onRationaleListener = this.mOnRationaleListener;
    boolean bool1 = false;
    boolean bool2 = false;
    if (onRationaleListener != null) {
      Iterator<String> iterator = this.mPermissionsRequest.iterator();
      while (true) {
        bool1 = bool2;
        if (iterator.hasNext()) {
          if (paramUtilsTransActivity.shouldShowRequestPermissionRationale(iterator.next())) {
            rationalInner(paramUtilsTransActivity, paramRunnable);
            bool1 = true;
            break;
          } 
          continue;
        } 
        break;
      } 
      this.mOnRationaleListener = null;
    } 
    return bool1;
  }
  
  private static void startOverlayPermissionActivity(Activity paramActivity, int paramInt) {
    Intent intent = new Intent("android.settings.action.MANAGE_OVERLAY_PERMISSION");
    intent.setData(Uri.parse("package:" + Utils.getApp().getPackageName()));
    if (!UtilsBridge.isIntentAvailable(intent)) {
      launchAppDetailsSettings();
      return;
    } 
    paramActivity.startActivityForResult(intent, paramInt);
  }
  
  private void startPermissionActivity() {
    PermissionActivityImpl.start(1);
  }
  
  private static void startWriteSettingsActivity(Activity paramActivity, int paramInt) {
    Intent intent = new Intent("android.settings.action.MANAGE_WRITE_SETTINGS");
    intent.setData(Uri.parse("package:" + Utils.getApp().getPackageName()));
    if (!UtilsBridge.isIntentAvailable(intent)) {
      launchAppDetailsSettings();
      return;
    } 
    paramActivity.startActivityForResult(intent, paramInt);
  }
  
  public PermissionUtils callback(FullCallback paramFullCallback) {
    this.mFullCallback = paramFullCallback;
    return this;
  }
  
  public PermissionUtils callback(SimpleCallback paramSimpleCallback) {
    this.mSimpleCallback = paramSimpleCallback;
    return this;
  }
  
  public PermissionUtils callback(SingleCallback paramSingleCallback) {
    this.mSingleCallback = paramSingleCallback;
    return this;
  }
  
  public PermissionUtils explain(OnExplainListener paramOnExplainListener) {
    this.mOnExplainListener = paramOnExplainListener;
    return this;
  }
  
  public PermissionUtils rationale(OnRationaleListener paramOnRationaleListener) {
    this.mOnRationaleListener = paramOnRationaleListener;
    return this;
  }
  
  public void request() {
    String[] arrayOfString = this.mPermissionsParam;
    if (arrayOfString == null || arrayOfString.length <= 0) {
      Log.w("PermissionUtils", "No permissions to request.");
      return;
    } 
    this.mPermissions = new LinkedHashSet<>();
    this.mPermissionsRequest = new ArrayList<>();
    this.mPermissionsGranted = new ArrayList<>();
    this.mPermissionsDenied = new ArrayList<>();
    this.mPermissionsDeniedForever = new ArrayList<>();
    Pair<List<String>, List<String>> pair = getRequestAndDeniedPermissions(this.mPermissionsParam);
    this.mPermissions.addAll((Collection<? extends String>)pair.first);
    this.mPermissionsDenied.addAll((Collection<? extends String>)pair.second);
    for (String str : this.mPermissions) {
      if (isGranted(str)) {
        this.mPermissionsGranted.add(str);
        continue;
      } 
      this.mPermissionsRequest.add(str);
    } 
    if (this.mPermissionsRequest.isEmpty()) {
      requestCallback();
    } else {
      startPermissionActivity();
    } 
  }
  
  public PermissionUtils theme(ThemeCallback paramThemeCallback) {
    this.mThemeCallback = paramThemeCallback;
    return this;
  }
  
  public static interface FullCallback {
    void onDenied(List<String> param1List1, List<String> param1List2);
    
    void onGranted(List<String> param1List);
  }
  
  public static interface OnExplainListener {
    void explain(UtilsTransActivity param1UtilsTransActivity, List<String> param1List, ShouldRequest param1ShouldRequest);
    
    public static interface ShouldRequest {
      void start(boolean param2Boolean);
    }
  }
  
  public static interface ShouldRequest {
    void start(boolean param1Boolean);
  }
  
  public static interface OnRationaleListener {
    void rationale(UtilsTransActivity param1UtilsTransActivity, ShouldRequest param1ShouldRequest);
    
    public static interface ShouldRequest {
      void again(boolean param2Boolean);
    }
  }
  
  public static interface ShouldRequest {
    void again(boolean param1Boolean);
  }
  
  static final class PermissionActivityImpl extends UtilsTransActivity.TransActivityDelegate {
    private static PermissionActivityImpl INSTANCE = new PermissionActivityImpl();
    
    private static final String TYPE = "TYPE";
    
    private static final int TYPE_DRAW_OVERLAYS = 3;
    
    private static final int TYPE_RUNTIME = 1;
    
    private static final int TYPE_WRITE_SETTINGS = 2;
    
    private static int currentRequestCode = -1;
    
    private void checkRequestCallback(int param1Int) {
      if (param1Int == 2) {
        if (PermissionUtils.sSimpleCallback4WriteSettings == null)
          return; 
        if (PermissionUtils.isGrantedWriteSettings()) {
          PermissionUtils.sSimpleCallback4WriteSettings.onGranted();
        } else {
          PermissionUtils.sSimpleCallback4WriteSettings.onDenied();
        } 
        PermissionUtils.access$1202(null);
      } else if (param1Int == 3) {
        if (PermissionUtils.sSimpleCallback4DrawOverlays == null)
          return; 
        if (PermissionUtils.isGrantedDrawOverlays()) {
          PermissionUtils.sSimpleCallback4DrawOverlays.onGranted();
        } else {
          PermissionUtils.sSimpleCallback4DrawOverlays.onDenied();
        } 
        PermissionUtils.access$1302(null);
      } 
    }
    
    private void requestPermissions(final UtilsTransActivity activity) {
      if (PermissionUtils.sInstance.shouldRationale(activity, new Runnable() {
            final PermissionUtils.PermissionActivityImpl this$0;
            
            final UtilsTransActivity val$activity;
            
            public void run() {
              activity.requestPermissions((String[])PermissionUtils.sInstance.mPermissionsRequest.toArray((Object[])new String[0]), 1);
            }
          }))
        return; 
      activity.requestPermissions((String[])PermissionUtils.sInstance.mPermissionsRequest.toArray((Object[])new String[0]), 1);
    }
    
    public static void start(final int type) {
      UtilsTransActivity.start(new Utils.Consumer<Intent>() {
            final int val$type;
            
            public void accept(Intent param2Intent) {
              param2Intent.putExtra("TYPE", type);
            }
          }INSTANCE);
    }
    
    public boolean dispatchTouchEvent(UtilsTransActivity param1UtilsTransActivity, MotionEvent param1MotionEvent) {
      param1UtilsTransActivity.finish();
      return true;
    }
    
    public void onActivityResult(UtilsTransActivity param1UtilsTransActivity, int param1Int1, int param1Int2, Intent param1Intent) {
      param1UtilsTransActivity.finish();
    }
    
    public void onCreated(final UtilsTransActivity activity, Bundle param1Bundle) {
      activity.getWindow().addFlags(262160);
      int i = activity.getIntent().getIntExtra("TYPE", -1);
      if (i == 1) {
        if (PermissionUtils.sInstance == null) {
          Log.e("PermissionUtils", "sInstance is null.");
          activity.finish();
          return;
        } 
        if (PermissionUtils.sInstance.mPermissionsRequest == null) {
          Log.e("PermissionUtils", "mPermissionsRequest is null.");
          activity.finish();
          return;
        } 
        if (PermissionUtils.sInstance.mPermissionsRequest.size() <= 0) {
          Log.e("PermissionUtils", "mPermissionsRequest's size is no more than 0.");
          activity.finish();
          return;
        } 
        if (PermissionUtils.sInstance.mThemeCallback != null)
          PermissionUtils.sInstance.mThemeCallback.onActivityCreate((Activity)activity); 
        if (PermissionUtils.sInstance.mOnExplainListener != null) {
          PermissionUtils.sInstance.mOnExplainListener.explain(activity, PermissionUtils.sInstance.mPermissionsRequest, new PermissionUtils.OnExplainListener.ShouldRequest() {
                final PermissionUtils.PermissionActivityImpl this$0;
                
                final UtilsTransActivity val$activity;
                
                public void start(boolean param2Boolean) {
                  if (!param2Boolean) {
                    activity.finish();
                  } else {
                    PermissionUtils.PermissionActivityImpl.this.requestPermissions(activity);
                  } 
                }
              });
          PermissionUtils.access$602(PermissionUtils.sInstance, null);
          return;
        } 
        requestPermissions(activity);
      } else if (i == 2) {
        currentRequestCode = 2;
        PermissionUtils.startWriteSettingsActivity((Activity)activity, 2);
      } else if (i == 3) {
        currentRequestCode = 3;
        PermissionUtils.startOverlayPermissionActivity((Activity)activity, 3);
      } else {
        activity.finish();
        Log.e("PermissionUtils", "type is wrong.");
      } 
    }
    
    public void onDestroy(UtilsTransActivity param1UtilsTransActivity) {
      int i = currentRequestCode;
      if (i != -1) {
        checkRequestCallback(i);
        currentRequestCode = -1;
      } 
      super.onDestroy(param1UtilsTransActivity);
    }
    
    public void onRequestPermissionsResult(UtilsTransActivity param1UtilsTransActivity, int param1Int, String[] param1ArrayOfString, int[] param1ArrayOfint) {
      param1UtilsTransActivity.finish();
      if (PermissionUtils.sInstance != null && PermissionUtils.sInstance.mPermissionsRequest != null)
        PermissionUtils.sInstance.onRequestPermissionsResult((Activity)param1UtilsTransActivity); 
    }
  }
  
  class null implements Utils.Consumer<Intent> {
    final int val$type;
    
    public void accept(Intent param1Intent) {
      param1Intent.putExtra("TYPE", type);
    }
  }
  
  class null implements OnExplainListener.ShouldRequest {
    final PermissionUtils.PermissionActivityImpl this$0;
    
    final UtilsTransActivity val$activity;
    
    public void start(boolean param1Boolean) {
      if (!param1Boolean) {
        activity.finish();
      } else {
        this.this$0.requestPermissions(activity);
      } 
    }
  }
  
  class null implements Runnable {
    final PermissionUtils.PermissionActivityImpl this$0;
    
    final UtilsTransActivity val$activity;
    
    public void run() {
      activity.requestPermissions((String[])PermissionUtils.sInstance.mPermissionsRequest.toArray((Object[])new String[0]), 1);
    }
  }
  
  public static interface SimpleCallback {
    void onDenied();
    
    void onGranted();
  }
  
  public static interface SingleCallback {
    void callback(boolean param1Boolean, List<String> param1List1, List<String> param1List2, List<String> param1List3);
  }
  
  public static interface ThemeCallback {
    void onActivityCreate(Activity param1Activity);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\blank\\utilcod\\util\PermissionUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */