package com.luck.picture.lib.utils;

import android.content.Context;
import android.os.Environment;
import java.io.File;
import java.util.HashMap;

public final class FileDirMap {
  private static final HashMap<Integer, String> dirMap = new HashMap<>();
  
  public static void clear() {
    dirMap.clear();
  }
  
  public static String getFileDirPath(Context paramContext, int paramInt) {
    HashMap<Integer, String> hashMap = dirMap;
    String str2 = hashMap.get(Integer.valueOf(paramInt));
    String str1 = str2;
    if (str2 == null) {
      init(paramContext);
      str1 = hashMap.get(Integer.valueOf(paramInt));
    } 
    return str1;
  }
  
  public static void init(Context paramContext) {
    if (!ActivityCompatHelper.assertValidRequest(paramContext))
      return; 
    HashMap<Integer, String> hashMap = dirMap;
    if (hashMap.get(Integer.valueOf(1)) == null) {
      String str;
      File file = paramContext.getExternalFilesDir(Environment.DIRECTORY_PICTURES);
      if (file != null && file.exists()) {
        str = file.getPath();
      } else {
        str = paramContext.getCacheDir().getPath();
      } 
      hashMap.put(Integer.valueOf(1), str);
    } 
    if (hashMap.get(Integer.valueOf(2)) == null) {
      String str;
      File file = paramContext.getExternalFilesDir(Environment.DIRECTORY_MOVIES);
      if (file != null && file.exists()) {
        str = file.getPath();
      } else {
        str = paramContext.getCacheDir().getPath();
      } 
      hashMap.put(Integer.valueOf(2), str);
    } 
    if (hashMap.get(Integer.valueOf(3)) == null) {
      String str;
      File file = paramContext.getExternalFilesDir(Environment.DIRECTORY_MUSIC);
      if (file != null && file.exists()) {
        str = file.getPath();
      } else {
        str = str.getCacheDir().getPath();
      } 
      hashMap.put(Integer.valueOf(3), str);
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\luck\picture\li\\utils\FileDirMap.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */