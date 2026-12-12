package com.ltwoo.estep.module.movement;

import android.content.Context;
import android.net.ConnectivityManager;
import android.net.NetworkCapabilities;
import android.net.NetworkInfo;
import android.os.Build;
import android.util.Log;

public class NetUtil {
  public static boolean isNetworkAvailable(Context paramContext) {
    boolean bool = false;
    try {
      NetworkCapabilities networkCapabilities;
      ConnectivityManager connectivityManager = (ConnectivityManager)paramContext.getSystemService("connectivity");
      if (connectivityManager == null)
        return false; 
      if (Build.VERSION.SDK_INT >= 29) {
        networkCapabilities = connectivityManager.getNetworkCapabilities(connectivityManager.getActiveNetwork());
        boolean bool1 = bool;
        if (networkCapabilities != null) {
          bool1 = bool;
          if (networkCapabilities.hasCapability(12))
            bool1 = true; 
        } 
        return bool1;
      } 
      NetworkInfo networkInfo = networkCapabilities.getActiveNetworkInfo();
      if (networkInfo != null && networkInfo.isConnected()) {
        boolean bool1 = networkInfo.isAvailable();
        if (bool1)
          return true; 
      } 
      return false;
    } catch (Exception exception) {
      Log.e("LTWOO_MOVEMENT", "current network is not available");
      return false;
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\module\movement\NetUtil.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */