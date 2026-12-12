package com.luck.picture.lib.permissions;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.net.Uri;
import androidx.core.app.ActivityCompat;
import androidx.core.content.ContextCompat;
import androidx.fragment.app.Fragment;
import com.luck.picture.lib.utils.SpUtils;

public class PermissionUtil {
  public static final String ACTION_MANAGE_ALL_FILES_ACCESS_PERMISSION = "android.settings.MANAGE_ALL_FILES_ACCESS_PERMISSION";
  
  public static final int DEFAULT = 0;
  
  public static final int REFUSE = 2;
  
  public static final int REFUSE_PERMANENT = 3;
  
  public static final int SUCCESS = 1;
  
  public static int getPermissionStatus(Activity paramActivity, String paramString) {
    int i = ActivityCompat.checkSelfPermission((Context)paramActivity, paramString);
    return ActivityCompat.shouldShowRequestPermissionRationale(paramActivity, paramString) ? 2 : ((i == 0) ? 1 : (!SpUtils.contains((Context)paramActivity, paramString) ? 0 : 3));
  }
  
  public static void goIntentSetting(Fragment paramFragment, int paramInt) {
    try {
      Intent intent = new Intent();
      this("android.settings.APPLICATION_DETAILS_SETTINGS");
      intent.setData(Uri.fromParts("package", paramFragment.getActivity().getPackageName(), null));
      paramFragment.startActivityForResult(intent, paramInt);
    } catch (Exception exception) {
      exception.printStackTrace();
    } 
  }
  
  public static boolean hasPermissions(Context paramContext, String... paramVarArgs) {
    int i = paramVarArgs.length;
    for (byte b = 0; b < i; b++) {
      if (ContextCompat.checkSelfPermission(paramContext, paramVarArgs[b]) != 0)
        return false; 
    } 
    return true;
  }
  
  public static boolean isAllGranted(Context paramContext, String[] paramArrayOfString, int[] paramArrayOfint) {
    int i = (paramContext.getApplicationInfo()).targetSdkVersion;
    boolean bool2 = true;
    boolean bool1 = false;
    if (i >= 34 && ContextCompat.checkSelfPermission(paramContext, "android.permission.READ_MEDIA_VISUAL_USER_SELECTED") == 0) {
      i = 1;
    } else {
      i = 0;
    } 
    if (paramArrayOfint.length > 0) {
      byte b = 0;
      while (true) {
        bool1 = bool2;
        if (b < paramArrayOfint.length) {
          if (paramArrayOfint[b] != 0) {
            if (i != 0) {
              bool1 = bool2;
              if (!paramArrayOfString[b].equals("android.permission.READ_MEDIA_IMAGES")) {
                if (paramArrayOfString[b].equals("android.permission.READ_MEDIA_VIDEO")) {
                  bool1 = bool2;
                  break;
                } 
              } else {
                break;
              } 
            } 
            bool1 = false;
            break;
          } 
          b++;
          continue;
        } 
        break;
      } 
    } 
    return bool1;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\luck\picture\lib\permissions\PermissionUtil.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */