package com.king.camera.scan.util;

import android.app.Activity;
import android.content.Context;
import androidx.core.app.ActivityCompat;
import androidx.fragment.app.Fragment;
import com.king.logx.LogX;
import java.util.Arrays;

public class PermissionUtils {
  private PermissionUtils() {
    throw new AssertionError();
  }
  
  public static boolean checkPermission(Context paramContext, String paramString) {
    boolean bool;
    if (ActivityCompat.checkSelfPermission(paramContext, paramString) == 0) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public static void requestPermission(Activity paramActivity, String paramString, int paramInt) {
    requestPermissions(paramActivity, new String[] { paramString }, paramInt);
  }
  
  public static void requestPermission(Fragment paramFragment, String paramString, int paramInt) {
    requestPermissions(paramFragment, new String[] { paramString }, paramInt);
  }
  
  public static void requestPermissions(Activity paramActivity, String[] paramArrayOfString, int paramInt) {
    LogX.d("requestPermissions: %s", new Object[] { Arrays.toString((Object[])paramArrayOfString) });
    ActivityCompat.requestPermissions(paramActivity, paramArrayOfString, paramInt);
  }
  
  public static void requestPermissions(Fragment paramFragment, String[] paramArrayOfString, int paramInt) {
    LogX.d("requestPermissions: %s", new Object[] { Arrays.toString((Object[])paramArrayOfString) });
    paramFragment.requestPermissions(paramArrayOfString, paramInt);
  }
  
  public static boolean requestPermissionsResult(String paramString, String[] paramArrayOfString, int[] paramArrayOfint) {
    int i = paramArrayOfString.length;
    for (byte b = 0; b < i; b++) {
      if (paramString.equals(paramArrayOfString[b]) && paramArrayOfint[b] == 0)
        return true; 
    } 
    return false;
  }
  
  public static boolean requestPermissionsResult(String[] paramArrayOfString1, String[] paramArrayOfString2, int[] paramArrayOfint) {
    int i = paramArrayOfString2.length;
    for (byte b = 0; b < i; b++) {
      int j = paramArrayOfString1.length;
      for (byte b1 = 0; b1 < j; b1++) {
        if (paramArrayOfString1[b1].equals(paramArrayOfString2[b]) && paramArrayOfint[b] != 0)
          return false; 
      } 
    } 
    return true;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\king\camera\sca\\util\PermissionUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */