package com.lxj.xpopup.util;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.net.Uri;
import android.os.Bundle;
import android.provider.Settings;
import android.util.Log;
import android.view.MotionEvent;
import androidx.core.content.ContextCompat;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.Iterator;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Set;

public final class XPermission {
  private static List<String> PERMISSIONS;
  
  private static XPermission sInstance;
  
  private static SimpleCallback sSimpleCallback4DrawOverlays;
  
  private static SimpleCallback sSimpleCallback4WriteSettings;
  
  private Context context;
  
  private FullCallback mFullCallback;
  
  private OnRationaleListener mOnRationaleListener;
  
  private Set<String> mPermissions;
  
  private List<String> mPermissionsDenied;
  
  private List<String> mPermissionsDeniedForever;
  
  private List<String> mPermissionsGranted;
  
  private List<String> mPermissionsRequest;
  
  private SimpleCallback mSimpleCallback;
  
  private ThemeCallback mThemeCallback;
  
  private XPermission(Context paramContext, String... paramVarArgs) {
    sInstance = this;
    this.context = paramContext;
    prepare(paramVarArgs);
  }
  
  public static XPermission create(Context paramContext, String... paramVarArgs) {
    XPermission xPermission = sInstance;
    if (xPermission == null)
      return new XPermission(paramContext, paramVarArgs); 
    xPermission.context = paramContext;
    xPermission.prepare(paramVarArgs);
    return sInstance;
  }
  
  public static XPermission getInstance() {
    return sInstance;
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
  
  private boolean isGranted(String paramString) {
    boolean bool;
    if (ContextCompat.checkSelfPermission(this.context, paramString) == 0) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  private boolean isIntentAvailable(Intent paramIntent) {
    boolean bool;
    if (this.context.getPackageManager().queryIntentActivities(paramIntent, 65536).size() > 0) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  private void onRequestPermissionsResult(Activity paramActivity) {
    getPermissionsStatus(paramActivity);
    requestCallback();
  }
  
  private void prepare(String... paramVarArgs) {
    this.mPermissions = new LinkedHashSet<>();
    PERMISSIONS = getPermissions();
    if (paramVarArgs == null)
      return; 
    int i = paramVarArgs.length;
    for (byte b = 0; b < i; b++) {
      for (String str : PermissionConstants.getPermissions(paramVarArgs[b])) {
        if (PERMISSIONS.contains(str))
          this.mPermissions.add(str); 
      } 
    } 
  }
  
  private boolean rationale(Activity paramActivity) {
    OnRationaleListener onRationaleListener = this.mOnRationaleListener;
    boolean bool1 = false;
    boolean bool2 = false;
    if (onRationaleListener != null) {
      Iterator<String> iterator = this.mPermissionsRequest.iterator();
      while (true) {
        bool1 = bool2;
        if (iterator.hasNext()) {
          if (paramActivity.shouldShowRequestPermissionRationale(iterator.next())) {
            getPermissionsStatus(paramActivity);
            this.mOnRationaleListener.rationale(new OnRationaleListener.ShouldRequest() {
                  final XPermission this$0;
                  
                  public void again(boolean param1Boolean) {
                    if (param1Boolean) {
                      XPermission.this.startPermissionActivity();
                    } else {
                      XPermission.this.requestCallback();
                    } 
                  }
                });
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
  
  private void requestCallback() {
    if (this.mSimpleCallback != null) {
      if (this.mPermissionsRequest.size() == 0 || this.mPermissions.size() == this.mPermissionsGranted.size()) {
        this.mSimpleCallback.onGranted();
      } else if (!this.mPermissionsDenied.isEmpty()) {
        this.mSimpleCallback.onDenied();
      } 
      this.mSimpleCallback = null;
    } 
    if (this.mFullCallback != null) {
      if (this.mPermissionsRequest.size() == 0 || this.mPermissions.size() == this.mPermissionsGranted.size()) {
        this.mFullCallback.onGranted(this.mPermissionsGranted);
      } else if (!this.mPermissionsDenied.isEmpty()) {
        this.mFullCallback.onDenied(this.mPermissionsDeniedForever, this.mPermissionsDenied);
      } 
      this.mFullCallback = null;
    } 
    this.mOnRationaleListener = null;
    this.mThemeCallback = null;
  }
  
  private void startOverlayPermissionActivity(Activity paramActivity, int paramInt) {
    Intent intent = new Intent("android.settings.action.MANAGE_OVERLAY_PERMISSION");
    intent.setData(Uri.parse("package:" + this.context.getPackageName()));
    if (!isIntentAvailable(intent)) {
      launchAppDetailsSettings();
      return;
    } 
    paramActivity.startActivityForResult(intent, paramInt);
  }
  
  private void startPermissionActivity() {
    this.mPermissionsDenied = new ArrayList<>();
    this.mPermissionsDeniedForever = new ArrayList<>();
    PermissionActivity.start(this.context, 1);
  }
  
  private void startWriteSettingsActivity(Activity paramActivity, int paramInt) {
    Intent intent = new Intent("android.settings.action.MANAGE_WRITE_SETTINGS");
    intent.setData(Uri.parse("package:" + this.context.getPackageName()));
    if (!isIntentAvailable(intent)) {
      launchAppDetailsSettings();
      return;
    } 
    paramActivity.startActivityForResult(intent, paramInt);
  }
  
  public XPermission callback(FullCallback paramFullCallback) {
    this.mFullCallback = paramFullCallback;
    return this;
  }
  
  public XPermission callback(SimpleCallback paramSimpleCallback) {
    this.mSimpleCallback = paramSimpleCallback;
    return this;
  }
  
  public List<String> getPermissions() {
    return getPermissions(this.context.getPackageName());
  }
  
  public List<String> getPermissions(String paramString) {
    PackageManager packageManager = this.context.getPackageManager();
    try {
      String[] arrayOfString = (packageManager.getPackageInfo(paramString, 4096)).requestedPermissions;
      return (arrayOfString == null) ? Collections.emptyList() : Arrays.asList(arrayOfString);
    } catch (android.content.pm.PackageManager.NameNotFoundException nameNotFoundException) {
      nameNotFoundException.printStackTrace();
      return Collections.emptyList();
    } 
  }
  
  public boolean isGranted(String... paramVarArgs) {
    int i = paramVarArgs.length;
    for (byte b = 0; b < i; b++) {
      if (!isGranted(paramVarArgs[b]))
        return false; 
    } 
    return true;
  }
  
  public boolean isGrantedDrawOverlays() {
    return Settings.canDrawOverlays(this.context);
  }
  
  public boolean isGrantedWriteSettings() {
    return Settings.System.canWrite(this.context);
  }
  
  public void launchAppDetailsSettings() {
    Intent intent = new Intent("android.settings.APPLICATION_DETAILS_SETTINGS");
    intent.setData(Uri.parse("package:" + this.context.getPackageName()));
    if (!isIntentAvailable(intent))
      return; 
    this.context.startActivity(intent.addFlags(268435456));
  }
  
  public XPermission rationale(OnRationaleListener paramOnRationaleListener) {
    this.mOnRationaleListener = paramOnRationaleListener;
    return this;
  }
  
  public void releaseContext() {
    this.context = null;
  }
  
  public void request() {
    this.mPermissionsGranted = new ArrayList<>();
    this.mPermissionsRequest = new ArrayList<>();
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
  
  public void requestDrawOverlays(SimpleCallback paramSimpleCallback) {
    if (isGrantedDrawOverlays()) {
      if (paramSimpleCallback != null)
        paramSimpleCallback.onGranted(); 
      return;
    } 
    sSimpleCallback4DrawOverlays = paramSimpleCallback;
    PermissionActivity.start(this.context, 3);
  }
  
  public void requestWriteSettings(SimpleCallback paramSimpleCallback) {
    if (isGrantedWriteSettings()) {
      if (paramSimpleCallback != null)
        paramSimpleCallback.onGranted(); 
      return;
    } 
    sSimpleCallback4WriteSettings = paramSimpleCallback;
    PermissionActivity.start(this.context, 2);
  }
  
  public static interface FullCallback {
    void onDenied(List<String> param1List1, List<String> param1List2);
    
    void onGranted(List<String> param1List);
  }
  
  public static interface OnRationaleListener {
    void rationale(ShouldRequest param1ShouldRequest);
    
    public static interface ShouldRequest {
      void again(boolean param2Boolean);
    }
  }
  
  public static interface ShouldRequest {
    void again(boolean param1Boolean);
  }
  
  public static class PermissionActivity extends Activity {
    private static final String TYPE = "TYPE";
    
    public static final int TYPE_DRAW_OVERLAYS = 3;
    
    public static final int TYPE_RUNTIME = 1;
    
    public static final int TYPE_WRITE_SETTINGS = 2;
    
    public static void start(Context param1Context, int param1Int) {
      Intent intent = new Intent(param1Context, PermissionActivity.class);
      intent.addFlags(268435456);
      intent.putExtra("TYPE", param1Int);
      param1Context.startActivity(intent);
    }
    
    public boolean dispatchTouchEvent(MotionEvent param1MotionEvent) {
      finish();
      return true;
    }
    
    protected void onActivityResult(int param1Int1, int param1Int2, Intent param1Intent) {
      if (param1Int1 == 2) {
        if (XPermission.sSimpleCallback4WriteSettings == null)
          return; 
        if (XPermission.sInstance.isGrantedWriteSettings()) {
          XPermission.sSimpleCallback4WriteSettings.onGranted();
        } else {
          XPermission.sSimpleCallback4WriteSettings.onDenied();
        } 
        XPermission.access$902(null);
      } else if (param1Int1 == 3) {
        if (XPermission.sSimpleCallback4DrawOverlays == null)
          return; 
        if (XPermission.sInstance.isGrantedDrawOverlays()) {
          XPermission.sSimpleCallback4DrawOverlays.onGranted();
        } else {
          XPermission.sSimpleCallback4DrawOverlays.onDenied();
        } 
        XPermission.access$1002(null);
      } 
      finish();
    }
    
    protected void onCreate(Bundle param1Bundle) {
      getWindow().addFlags(262672);
      (getWindow().getAttributes()).alpha = 0.0F;
      int i = getIntent().getIntExtra("TYPE", 1);
      if (i == 1) {
        if (XPermission.sInstance == null) {
          super.onCreate(param1Bundle);
          Log.e("XPermission", "request permissions failed");
          finish();
          return;
        } 
        if (XPermission.sInstance.mThemeCallback != null)
          XPermission.sInstance.mThemeCallback.onActivityCreate(this); 
        super.onCreate(param1Bundle);
        if (XPermission.sInstance.rationale(this)) {
          finish();
          return;
        } 
        if (XPermission.sInstance.mPermissionsRequest != null) {
          i = XPermission.sInstance.mPermissionsRequest.size();
          if (i <= 0) {
            finish();
            return;
          } 
          requestPermissions((String[])XPermission.sInstance.mPermissionsRequest.toArray((Object[])new String[i]), 1);
        } 
      } else if (i == 2) {
        super.onCreate(param1Bundle);
        XPermission.sInstance.startWriteSettingsActivity(this, 2);
      } else if (i == 3) {
        super.onCreate(param1Bundle);
        XPermission.sInstance.startOverlayPermissionActivity(this, 3);
      } 
    }
    
    public void onRequestPermissionsResult(int param1Int, String[] param1ArrayOfString, int[] param1ArrayOfint) {
      XPermission.sInstance.onRequestPermissionsResult(this);
      finish();
    }
  }
  
  public static interface SimpleCallback {
    void onDenied();
    
    void onGranted();
  }
  
  public static interface ThemeCallback {
    void onActivityCreate(Activity param1Activity);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\lxj\xpopu\\util\XPermission.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */