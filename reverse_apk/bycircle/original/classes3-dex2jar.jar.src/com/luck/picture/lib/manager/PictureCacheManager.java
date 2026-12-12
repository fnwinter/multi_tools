package com.luck.picture.lib.manager;

import android.content.Context;
import android.os.Environment;
import com.luck.picture.lib.basic.PictureMediaScannerConnection;
import com.luck.picture.lib.config.SelectMimeType;
import com.luck.picture.lib.interfaces.OnCallbackListener;
import com.luck.picture.lib.thread.PictureThreadUtils;
import java.io.File;

public class PictureCacheManager {
  public static void deleteAllCacheDirFile(Context paramContext) {
    deleteAllCacheDirFile(paramContext, false, null);
  }
  
  public static void deleteAllCacheDirFile(Context paramContext, OnCallbackListener<String> paramOnCallbackListener) {
    deleteAllCacheDirFile(paramContext, false, paramOnCallbackListener);
  }
  
  private static void deleteAllCacheDirFile(final Context context, boolean paramBoolean, OnCallbackListener<String> paramOnCallbackListener) {
    final File file = context.getExternalFilesDir(Environment.DIRECTORY_PICTURES);
    byte b = 0;
    if (file != null) {
      File[] arrayOfFile = file.listFiles();
      if (arrayOfFile != null) {
        int i = arrayOfFile.length;
        for (byte b1 = 0; b1 < i; b1++) {
          file = arrayOfFile[b1];
          if (file.isFile() && file.delete())
            if (paramBoolean) {
              PictureThreadUtils.runOnUiThread(new Runnable() {
                    final Context val$context;
                    
                    final File val$file;
                    
                    public void run() {
                      new PictureMediaScannerConnection(context, file.getAbsolutePath());
                    }
                  });
            } else if (paramOnCallbackListener != null) {
              paramOnCallbackListener.onCall(file.getAbsolutePath());
            }  
        } 
      } 
    } 
    file = context.getExternalFilesDir(Environment.DIRECTORY_MOVIES);
    if (file != null) {
      File[] arrayOfFile = file.listFiles();
      if (arrayOfFile != null) {
        int i = arrayOfFile.length;
        for (byte b1 = 0; b1 < i; b1++) {
          file = arrayOfFile[b1];
          if (file.isFile() && file.delete())
            if (paramBoolean) {
              PictureThreadUtils.runOnUiThread(new Runnable() {
                    final Context val$context;
                    
                    final File val$file;
                    
                    public void run() {
                      new PictureMediaScannerConnection(context, file.getAbsolutePath());
                    }
                  });
            } else if (paramOnCallbackListener != null) {
              paramOnCallbackListener.onCall(file.getAbsolutePath());
            }  
        } 
      } 
    } 
    file = context.getExternalFilesDir(Environment.DIRECTORY_MUSIC);
    if (file != null) {
      File[] arrayOfFile = file.listFiles();
      if (arrayOfFile != null) {
        int i = arrayOfFile.length;
        for (byte b1 = b; b1 < i; b1++) {
          final File file = arrayOfFile[b1];
          if (file1.isFile() && file1.delete())
            if (paramBoolean) {
              PictureThreadUtils.runOnUiThread(new Runnable() {
                    final Context val$context;
                    
                    final File val$file;
                    
                    public void run() {
                      new PictureMediaScannerConnection(context, file.getAbsolutePath());
                    }
                  });
            } else if (paramOnCallbackListener != null) {
              paramOnCallbackListener.onCall(file1.getAbsolutePath());
            }  
        } 
      } 
    } 
  }
  
  public static void deleteAllCacheDirRefreshFile(Context paramContext) {
    deleteAllCacheDirFile(paramContext, true, null);
  }
  
  public static void deleteCacheDirFile(Context paramContext, int paramInt) {
    deleteCacheDirFile(paramContext, paramInt, false, null);
  }
  
  public static void deleteCacheDirFile(Context paramContext, int paramInt, OnCallbackListener<String> paramOnCallbackListener) {
    deleteCacheDirFile(paramContext, paramInt, false, paramOnCallbackListener);
  }
  
  private static void deleteCacheDirFile(final Context context, int paramInt, boolean paramBoolean, OnCallbackListener<String> paramOnCallbackListener) {
    String str;
    if (paramInt == SelectMimeType.ofImage()) {
      str = Environment.DIRECTORY_PICTURES;
    } else {
      str = Environment.DIRECTORY_MOVIES;
    } 
    File file = context.getExternalFilesDir(str);
    if (file != null) {
      File[] arrayOfFile = file.listFiles();
      if (arrayOfFile != null) {
        int i = arrayOfFile.length;
        for (paramInt = 0; paramInt < i; paramInt++) {
          final File file = arrayOfFile[paramInt];
          if (file1.isFile() && file1.delete())
            if (paramBoolean) {
              PictureThreadUtils.runOnUiThread(new Runnable() {
                    final Context val$context;
                    
                    final File val$file;
                    
                    public void run() {
                      new PictureMediaScannerConnection(context, file.getAbsolutePath());
                    }
                  });
            } else if (paramOnCallbackListener != null) {
              paramOnCallbackListener.onCall(file1.getAbsolutePath());
            }  
        } 
      } 
    } 
  }
  
  public static void deleteCacheDirFile(String paramString) {
    deleteCacheDirFile(paramString, (OnCallbackListener<String>)null);
  }
  
  public static void deleteCacheDirFile(String paramString, OnCallbackListener<String> paramOnCallbackListener) {
    File[] arrayOfFile = (new File(paramString)).listFiles();
    if (arrayOfFile != null) {
      int i = arrayOfFile.length;
      for (byte b = 0; b < i; b++) {
        File file = arrayOfFile[b];
        if (file.isFile() && file.delete() && paramOnCallbackListener != null)
          paramOnCallbackListener.onCall(file.getAbsolutePath()); 
      } 
    } 
  }
  
  public static void deleteCacheRefreshDirFile(Context paramContext, int paramInt) {
    deleteCacheDirFile(paramContext, paramInt, true, null);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\luck\picture\lib\manager\PictureCacheManager.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */