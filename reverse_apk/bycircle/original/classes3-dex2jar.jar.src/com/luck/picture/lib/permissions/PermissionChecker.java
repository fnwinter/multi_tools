package com.luck.picture.lib.permissions;

import android.app.Activity;
import android.content.Context;
import androidx.core.app.ActivityCompat;
import androidx.core.content.ContextCompat;
import androidx.fragment.app.Fragment;
import androidx.fragment.app.FragmentActivity;
import com.luck.picture.lib.basic.PictureCommonFragment;
import com.luck.picture.lib.config.SelectMimeType;
import com.luck.picture.lib.utils.ActivityCompatHelper;
import com.luck.picture.lib.utils.SdkVersionUtils;
import com.luck.picture.lib.utils.SpUtils;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

public class PermissionChecker {
  private static final int REQUEST_CODE = 10086;
  
  private static PermissionChecker mInstance;
  
  public static boolean checkSelfPermission(Context paramContext, String[] paramArrayOfString) {
    // Byte code:
    //   0: aload_1
    //   1: ifnull -> 43
    //   4: aload_1
    //   5: arraylength
    //   6: istore_3
    //   7: iconst_0
    //   8: istore #4
    //   10: iconst_0
    //   11: istore_2
    //   12: iload_2
    //   13: iload_3
    //   14: if_icmpge -> 43
    //   17: aload_1
    //   18: iload_2
    //   19: aaload
    //   20: astore #5
    //   22: aload_0
    //   23: invokevirtual getApplicationContext : ()Landroid/content/Context;
    //   26: aload #5
    //   28: invokestatic checkSelfPermission : (Landroid/content/Context;Ljava/lang/String;)I
    //   31: ifeq -> 37
    //   34: goto -> 46
    //   37: iinc #2, 1
    //   40: goto -> 12
    //   43: iconst_1
    //   44: istore #4
    //   46: iload #4
    //   48: ireturn
  }
  
  public static PermissionChecker getInstance() {
    // Byte code:
    //   0: getstatic com/luck/picture/lib/permissions/PermissionChecker.mInstance : Lcom/luck/picture/lib/permissions/PermissionChecker;
    //   3: ifnonnull -> 39
    //   6: ldc com/luck/picture/lib/permissions/PermissionChecker
    //   8: monitorenter
    //   9: getstatic com/luck/picture/lib/permissions/PermissionChecker.mInstance : Lcom/luck/picture/lib/permissions/PermissionChecker;
    //   12: ifnonnull -> 27
    //   15: new com/luck/picture/lib/permissions/PermissionChecker
    //   18: astore_0
    //   19: aload_0
    //   20: invokespecial <init> : ()V
    //   23: aload_0
    //   24: putstatic com/luck/picture/lib/permissions/PermissionChecker.mInstance : Lcom/luck/picture/lib/permissions/PermissionChecker;
    //   27: ldc com/luck/picture/lib/permissions/PermissionChecker
    //   29: monitorexit
    //   30: goto -> 39
    //   33: astore_0
    //   34: ldc com/luck/picture/lib/permissions/PermissionChecker
    //   36: monitorexit
    //   37: aload_0
    //   38: athrow
    //   39: getstatic com/luck/picture/lib/permissions/PermissionChecker.mInstance : Lcom/luck/picture/lib/permissions/PermissionChecker;
    //   42: areturn
    // Exception table:
    //   from	to	target	type
    //   9	27	33	finally
    //   27	30	33	finally
    //   34	37	33	finally
  }
  
  public static boolean isCheckCamera(Context paramContext) {
    return checkSelfPermission(paramContext, new String[] { "android.permission.CAMERA" });
  }
  
  public static boolean isCheckReadAudio(Context paramContext) {
    return checkSelfPermission(paramContext, new String[] { "android.permission.READ_MEDIA_AUDIO" });
  }
  
  public static boolean isCheckReadExternalStorage(Context paramContext) {
    return checkSelfPermission(paramContext, new String[] { "android.permission.READ_EXTERNAL_STORAGE" });
  }
  
  public static boolean isCheckReadImages(Context paramContext) {
    return checkSelfPermission(paramContext, new String[] { "android.permission.READ_MEDIA_IMAGES" });
  }
  
  public static boolean isCheckReadStorage(int paramInt, Context paramContext) {
    if (SdkVersionUtils.isTIRAMISU()) {
      boolean bool;
      if (paramInt == SelectMimeType.ofImage())
        return isCheckReadImages(paramContext); 
      if (paramInt == SelectMimeType.ofVideo())
        return isCheckReadVideo(paramContext); 
      if (paramInt == SelectMimeType.ofAudio())
        return isCheckReadAudio(paramContext); 
      if (isCheckReadImages(paramContext) && isCheckReadVideo(paramContext)) {
        bool = true;
      } else {
        bool = false;
      } 
      return bool;
    } 
    return isCheckReadExternalStorage(paramContext);
  }
  
  public static boolean isCheckReadVideo(Context paramContext) {
    return checkSelfPermission(paramContext, new String[] { "android.permission.READ_MEDIA_VIDEO" });
  }
  
  public static boolean isCheckSelfPermission(Context paramContext, String[] paramArrayOfString) {
    return checkSelfPermission(paramContext, paramArrayOfString);
  }
  
  public static boolean isCheckWriteExternalStorage(Context paramContext) {
    return checkSelfPermission(paramContext, new String[] { "android.permission.WRITE_EXTERNAL_STORAGE" });
  }
  
  private void requestPermissions(Fragment paramFragment, List<String[]> paramList, int paramInt, PermissionResultCallback paramPermissionResultCallback) {
    if (ActivityCompatHelper.isDestroy((Activity)paramFragment.getActivity()))
      return; 
    if (paramFragment instanceof PictureCommonFragment) {
      FragmentActivity fragmentActivity = paramFragment.getActivity();
      ArrayList<String> arrayList = new ArrayList();
      Iterator<String> iterator = paramList.iterator();
      while (iterator.hasNext()) {
        for (String str : (String[])iterator.next()) {
          if (ContextCompat.checkSelfPermission((Context)fragmentActivity, str) != 0)
            arrayList.add(str); 
        } 
      } 
      if (arrayList.size() > 0) {
        ((PictureCommonFragment)paramFragment).setPermissionsResultAction(paramPermissionResultCallback);
        String[] arrayOfString = new String[arrayList.size()];
        arrayList.toArray(arrayOfString);
        paramFragment.requestPermissions(arrayOfString, paramInt);
        ActivityCompat.requestPermissions((Activity)fragmentActivity, arrayOfString, paramInt);
      } else if (paramPermissionResultCallback != null) {
        paramPermissionResultCallback.onGranted();
      } 
    } 
  }
  
  public void onRequestPermissionsResult(Context paramContext, String[] paramArrayOfString, int[] paramArrayOfint, PermissionResultCallback paramPermissionResultCallback) {
    Activity activity = (Activity)paramContext;
    int i = paramArrayOfString.length;
    for (byte b = 0; b < i; b++) {
      String str = paramArrayOfString[b];
      SpUtils.putBoolean(paramContext, str, ActivityCompat.shouldShowRequestPermissionRationale(activity, str));
    } 
    if (PermissionUtil.isAllGranted(paramContext, paramArrayOfString, paramArrayOfint)) {
      paramPermissionResultCallback.onGranted();
    } else {
      paramPermissionResultCallback.onDenied();
    } 
  }
  
  public void requestPermissions(Fragment paramFragment, List<String[]> paramList, PermissionResultCallback paramPermissionResultCallback) {
    requestPermissions(paramFragment, paramList, 10086, paramPermissionResultCallback);
  }
  
  public void requestPermissions(Fragment paramFragment, String[] paramArrayOfString, PermissionResultCallback paramPermissionResultCallback) {
    ArrayList<String[]> arrayList = new ArrayList();
    arrayList.add(paramArrayOfString);
    requestPermissions(paramFragment, (List<String[]>)arrayList, 10086, paramPermissionResultCallback);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\luck\picture\lib\permissions\PermissionChecker.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */