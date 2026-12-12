package com.blankj.utilcode.util;

import android.content.Context;
import android.os.Environment;
import android.os.storage.StorageManager;
import android.os.storage.StorageVolume;
import android.text.format.Formatter;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.List;

public final class SDCardUtils {
  private SDCardUtils() {
    throw new UnsupportedOperationException("u can't instantiate me...");
  }
  
  public static long getExternalAvailableSize() {
    return UtilsBridge.getFsAvailableSize(getSDCardPathByEnvironment());
  }
  
  public static long getExternalTotalSize() {
    return UtilsBridge.getFsTotalSize(getSDCardPathByEnvironment());
  }
  
  public static long getInternalAvailableSize() {
    return UtilsBridge.getFsAvailableSize(Environment.getDataDirectory().getAbsolutePath());
  }
  
  public static long getInternalTotalSize() {
    return UtilsBridge.getFsTotalSize(Environment.getDataDirectory().getAbsolutePath());
  }
  
  public static List<String> getMountedSDCardPath() {
    ArrayList<String> arrayList = new ArrayList();
    List<SDCardInfo> list = getSDCardInfo();
    if (list != null && !list.isEmpty())
      for (SDCardInfo sDCardInfo : list) {
        String str = sDCardInfo.state;
        if (str != null && "mounted".equals(str.toLowerCase()))
          arrayList.add(sDCardInfo.path); 
      }  
    return arrayList;
  }
  
  public static List<SDCardInfo> getSDCardInfo() {
    ArrayList<SDCardInfo> arrayList = new ArrayList();
    StorageManager storageManager = (StorageManager)Utils.getApp().getSystemService("storage");
    if (storageManager == null)
      return arrayList; 
    List list = storageManager.getStorageVolumes();
    try {
      Method method = StorageVolume.class.getMethod("getPath", new Class[0]);
      for (StorageVolume storageVolume : list) {
        boolean bool = storageVolume.isRemovable();
        String str1 = storageVolume.getState();
        String str2 = (String)method.invoke(storageVolume, new Object[0]);
        SDCardInfo sDCardInfo = new SDCardInfo();
        this(str2, str1, bool);
        arrayList.add(sDCardInfo);
      } 
    } catch (NoSuchMethodException noSuchMethodException) {
      noSuchMethodException.printStackTrace();
    } catch (IllegalAccessException illegalAccessException) {
      illegalAccessException.printStackTrace();
    } catch (InvocationTargetException invocationTargetException) {
      invocationTargetException.printStackTrace();
    } 
    return arrayList;
  }
  
  public static String getSDCardPathByEnvironment() {
    return isSDCardEnableByEnvironment() ? Environment.getExternalStorageDirectory().getAbsolutePath() : "";
  }
  
  public static boolean isSDCardEnableByEnvironment() {
    return "mounted".equals(Environment.getExternalStorageState());
  }
  
  public static class SDCardInfo {
    private long availableSize;
    
    private boolean isRemovable;
    
    private String path;
    
    private String state;
    
    private long totalSize;
    
    SDCardInfo(String param1String1, String param1String2, boolean param1Boolean) {
      this.path = param1String1;
      this.state = param1String2;
      this.isRemovable = param1Boolean;
      this.totalSize = UtilsBridge.getFsTotalSize(param1String1);
      this.availableSize = UtilsBridge.getFsAvailableSize(param1String1);
    }
    
    public long getAvailableSize() {
      return this.availableSize;
    }
    
    public String getPath() {
      return this.path;
    }
    
    public String getState() {
      return this.state;
    }
    
    public long getTotalSize() {
      return this.totalSize;
    }
    
    public boolean isRemovable() {
      return this.isRemovable;
    }
    
    public String toString() {
      return "SDCardInfo {path = " + this.path + ", state = " + this.state + ", isRemovable = " + this.isRemovable + ", totalSize = " + Formatter.formatFileSize((Context)Utils.getApp(), this.totalSize) + ", availableSize = " + Formatter.formatFileSize((Context)Utils.getApp(), this.availableSize) + '}';
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\blank\\utilcod\\util\SDCardUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */