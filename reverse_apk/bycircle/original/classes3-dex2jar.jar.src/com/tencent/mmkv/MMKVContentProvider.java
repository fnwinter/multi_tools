package com.tencent.mmkv;

import android.app.ActivityManager;
import android.content.ComponentName;
import android.content.ContentProvider;
import android.content.ContentValues;
import android.content.Context;
import android.content.pm.PackageManager;
import android.content.pm.ProviderInfo;
import android.database.Cursor;
import android.net.Uri;
import android.os.Bundle;
import android.os.Process;
import android.util.Log;

public class MMKVContentProvider extends ContentProvider {
  protected static final String FUNCTION_NAME = "mmkvFromAshmemID";
  
  protected static final String KEY = "KEY";
  
  protected static final String KEY_CRYPT = "KEY_CRYPT";
  
  protected static final String KEY_MODE = "KEY_MODE";
  
  protected static final String KEY_SIZE = "KEY_SIZE";
  
  private static Uri gUri;
  
  protected static Uri contentUri(Context paramContext) {
    Uri uri2 = gUri;
    if (uri2 != null)
      return uri2; 
    if (paramContext == null)
      return null; 
    String str = queryAuthority(paramContext);
    if (str == null)
      return null; 
    Uri uri1 = Uri.parse("content://" + str);
    gUri = uri1;
    return uri1;
  }
  
  protected static String getProcessNameByPID(Context paramContext, int paramInt) {
    if (paramInt == Process.myPid())
      return MMKVProcessUtil.getCurrentProcessName(paramContext); 
    ActivityManager activityManager = (ActivityManager)paramContext.getSystemService("activity");
    if (activityManager != null)
      for (ActivityManager.RunningAppProcessInfo runningAppProcessInfo : activityManager.getRunningAppProcesses()) {
        if (runningAppProcessInfo.pid == paramInt)
          return runningAppProcessInfo.processName; 
      }  
    return "";
  }
  
  private Bundle mmkvFromAshmemID(String paramString1, int paramInt1, int paramInt2, String paramString2) throws RuntimeException {
    MMKV mMKV = MMKV.mmkvWithAshmemID(getContext(), paramString1, paramInt1, paramInt2, paramString2);
    ParcelableMMKV parcelableMMKV = new ParcelableMMKV(mMKV);
    Log.i("MMKV", paramString1 + " fd = " + mMKV.ashmemFD() + ", meta fd = " + mMKV.ashmemMetaFD());
    Bundle bundle = new Bundle();
    bundle.putParcelable("KEY", parcelableMMKV);
    return bundle;
  }
  
  private static String queryAuthority(Context paramContext) {
    try {
      ComponentName componentName = new ComponentName();
      this(paramContext, MMKVContentProvider.class.getName());
      PackageManager packageManager = paramContext.getPackageManager();
      if (packageManager != null) {
        ProviderInfo providerInfo = packageManager.getProviderInfo(componentName, 0);
        if (providerInfo != null)
          return providerInfo.authority; 
      } 
    } catch (Exception exception) {
      exception.printStackTrace();
    } 
    return null;
  }
  
  public Bundle call(String paramString1, String paramString2, Bundle paramBundle) {
    if (paramString1.equals("mmkvFromAshmemID") && paramBundle != null) {
      int j = paramBundle.getInt("KEY_SIZE");
      int i = paramBundle.getInt("KEY_MODE");
      paramString1 = paramBundle.getString("KEY_CRYPT");
      try {
        return mmkvFromAshmemID(paramString2, j, i, paramString1);
      } catch (Exception exception) {
        Log.e("MMKV", exception.getMessage());
      } 
    } 
    return null;
  }
  
  public int delete(Uri paramUri, String paramString, String[] paramArrayOfString) {
    throw new UnsupportedOperationException("Not implement in MMKV");
  }
  
  public String getType(Uri paramUri) {
    return null;
  }
  
  public Uri insert(Uri paramUri, ContentValues paramContentValues) {
    throw new UnsupportedOperationException("Not implement in MMKV");
  }
  
  public boolean onCreate() {
    return !(getContext() == null);
  }
  
  public Cursor query(Uri paramUri, String[] paramArrayOfString1, String paramString1, String[] paramArrayOfString2, String paramString2) {
    throw new UnsupportedOperationException("Not implement in MMKV");
  }
  
  public int update(Uri paramUri, ContentValues paramContentValues, String paramString, String[] paramArrayOfString) {
    throw new UnsupportedOperationException("Not implement in MMKV");
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\tencent\mmkv\MMKVContentProvider.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */