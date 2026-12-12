package com.blankj.utilcode.util;

import android.graphics.Bitmap;
import android.graphics.drawable.Drawable;
import android.os.Parcelable;
import android.util.Log;
import com.blankj.utilcode.constant.CacheConstants;
import java.io.File;
import java.io.FilenameFilter;
import java.io.Serializable;
import java.util.Collections;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.atomic.AtomicInteger;
import java.util.concurrent.atomic.AtomicLong;
import org.json.JSONArray;
import org.json.JSONObject;

public final class CacheDiskUtils implements CacheConstants {
  private static final Map<String, CacheDiskUtils> CACHE_MAP = new HashMap<>();
  
  private static final String CACHE_PREFIX = "cdu_";
  
  private static final int DEFAULT_MAX_COUNT = 2147483647;
  
  private static final long DEFAULT_MAX_SIZE = 9223372036854775807L;
  
  private static final String TYPE_BITMAP = "bi_";
  
  private static final String TYPE_BYTE = "by_";
  
  private static final String TYPE_DRAWABLE = "dr_";
  
  private static final String TYPE_JSON_ARRAY = "ja_";
  
  private static final String TYPE_JSON_OBJECT = "jo_";
  
  private static final String TYPE_PARCELABLE = "pa_";
  
  private static final String TYPE_SERIALIZABLE = "se_";
  
  private static final String TYPE_STRING = "st_";
  
  private final File mCacheDir;
  
  private final String mCacheKey;
  
  private DiskCacheManager mDiskCacheManager;
  
  private final int mMaxCount;
  
  private final long mMaxSize;
  
  private CacheDiskUtils(String paramString, File paramFile, long paramLong, int paramInt) {
    this.mCacheKey = paramString;
    this.mCacheDir = paramFile;
    this.mMaxSize = paramLong;
    this.mMaxCount = paramInt;
  }
  
  private DiskCacheManager getDiskCacheManager() {
    if (this.mCacheDir.exists()) {
      if (this.mDiskCacheManager == null)
        this.mDiskCacheManager = new DiskCacheManager(this.mCacheDir, this.mMaxSize, this.mMaxCount); 
    } else if (this.mCacheDir.mkdirs()) {
      this.mDiskCacheManager = new DiskCacheManager(this.mCacheDir, this.mMaxSize, this.mMaxCount);
    } else {
      Log.e("CacheDiskUtils", "can't make dirs in " + this.mCacheDir.getAbsolutePath());
    } 
    return this.mDiskCacheManager;
  }
  
  public static CacheDiskUtils getInstance() {
    return getInstance("", Long.MAX_VALUE, 2147483647);
  }
  
  public static CacheDiskUtils getInstance(long paramLong, int paramInt) {
    return getInstance("", paramLong, paramInt);
  }
  
  public static CacheDiskUtils getInstance(File paramFile) {
    return getInstance(paramFile, Long.MAX_VALUE, 2147483647);
  }
  
  public static CacheDiskUtils getInstance(File paramFile, long paramLong, int paramInt) {
    // Byte code:
    //   0: new java/lang/StringBuilder
    //   3: dup
    //   4: invokespecial <init> : ()V
    //   7: aload_0
    //   8: invokevirtual getAbsoluteFile : ()Ljava/io/File;
    //   11: invokevirtual append : (Ljava/lang/Object;)Ljava/lang/StringBuilder;
    //   14: ldc '_'
    //   16: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   19: lload_1
    //   20: invokevirtual append : (J)Ljava/lang/StringBuilder;
    //   23: ldc '_'
    //   25: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   28: iload_3
    //   29: invokevirtual append : (I)Ljava/lang/StringBuilder;
    //   32: invokevirtual toString : ()Ljava/lang/String;
    //   35: astore #6
    //   37: getstatic com/blankj/utilcode/util/CacheDiskUtils.CACHE_MAP : Ljava/util/Map;
    //   40: astore #7
    //   42: aload #7
    //   44: aload #6
    //   46: invokeinterface get : (Ljava/lang/Object;)Ljava/lang/Object;
    //   51: checkcast com/blankj/utilcode/util/CacheDiskUtils
    //   54: astore #5
    //   56: aload #5
    //   58: astore #4
    //   60: aload #5
    //   62: ifnonnull -> 130
    //   65: ldc com/blankj/utilcode/util/CacheDiskUtils
    //   67: monitorenter
    //   68: aload #7
    //   70: aload #6
    //   72: invokeinterface get : (Ljava/lang/Object;)Ljava/lang/Object;
    //   77: checkcast com/blankj/utilcode/util/CacheDiskUtils
    //   80: astore #5
    //   82: aload #5
    //   84: astore #4
    //   86: aload #5
    //   88: ifnonnull -> 118
    //   91: new com/blankj/utilcode/util/CacheDiskUtils
    //   94: astore #4
    //   96: aload #4
    //   98: aload #6
    //   100: aload_0
    //   101: lload_1
    //   102: iload_3
    //   103: invokespecial <init> : (Ljava/lang/String;Ljava/io/File;JI)V
    //   106: aload #7
    //   108: aload #6
    //   110: aload #4
    //   112: invokeinterface put : (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    //   117: pop
    //   118: ldc com/blankj/utilcode/util/CacheDiskUtils
    //   120: monitorexit
    //   121: goto -> 130
    //   124: astore_0
    //   125: ldc com/blankj/utilcode/util/CacheDiskUtils
    //   127: monitorexit
    //   128: aload_0
    //   129: athrow
    //   130: aload #4
    //   132: areturn
    // Exception table:
    //   from	to	target	type
    //   68	82	124	finally
    //   91	118	124	finally
    //   118	121	124	finally
    //   125	128	124	finally
  }
  
  public static CacheDiskUtils getInstance(String paramString) {
    return getInstance(paramString, Long.MAX_VALUE, 2147483647);
  }
  
  public static CacheDiskUtils getInstance(String paramString, long paramLong, int paramInt) {
    String str = paramString;
    if (UtilsBridge.isSpace(paramString))
      str = "cacheUtils"; 
    return getInstance(new File(Utils.getApp().getCacheDir(), str), paramLong, paramInt);
  }
  
  private byte[] realGetBytes(String paramString) {
    return realGetBytes(paramString, null);
  }
  
  private byte[] realGetBytes(String paramString, byte[] paramArrayOfbyte) {
    DiskCacheManager diskCacheManager = getDiskCacheManager();
    if (diskCacheManager == null)
      return paramArrayOfbyte; 
    File file = diskCacheManager.getFileIfExists(paramString);
    if (file == null)
      return paramArrayOfbyte; 
    byte[] arrayOfByte = UtilsBridge.readFile2Bytes(file);
    if (DiskCacheHelper.isDue(arrayOfByte)) {
      diskCacheManager.removeByKey(paramString);
      return paramArrayOfbyte;
    } 
    diskCacheManager.updateModify(file);
    return DiskCacheHelper.getDataWithoutDueTime(arrayOfByte);
  }
  
  private void realPutBytes(String paramString, byte[] paramArrayOfbyte, int paramInt) {
    if (paramArrayOfbyte == null)
      return; 
    DiskCacheManager diskCacheManager = getDiskCacheManager();
    if (diskCacheManager == null)
      return; 
    byte[] arrayOfByte = paramArrayOfbyte;
    if (paramInt >= 0)
      arrayOfByte = DiskCacheHelper.newByteArrayWithTime(paramInt, paramArrayOfbyte); 
    File file = diskCacheManager.getFileBeforePut(paramString);
    UtilsBridge.writeFileFromBytes(file, arrayOfByte);
    diskCacheManager.updateModify(file);
    diskCacheManager.put(file);
  }
  
  public boolean clear() {
    DiskCacheManager diskCacheManager = getDiskCacheManager();
    return (diskCacheManager == null) ? true : diskCacheManager.clear();
  }
  
  public Bitmap getBitmap(String paramString) {
    return getBitmap(paramString, null);
  }
  
  public Bitmap getBitmap(String paramString, Bitmap paramBitmap) {
    byte[] arrayOfByte = realGetBytes("bi_" + paramString);
    return (arrayOfByte == null) ? paramBitmap : UtilsBridge.bytes2Bitmap(arrayOfByte);
  }
  
  public byte[] getBytes(String paramString) {
    return getBytes(paramString, null);
  }
  
  public byte[] getBytes(String paramString, byte[] paramArrayOfbyte) {
    return realGetBytes("by_" + paramString, paramArrayOfbyte);
  }
  
  public int getCacheCount() {
    DiskCacheManager diskCacheManager = getDiskCacheManager();
    return (diskCacheManager == null) ? 0 : diskCacheManager.getCacheCount();
  }
  
  public long getCacheSize() {
    DiskCacheManager diskCacheManager = getDiskCacheManager();
    return (diskCacheManager == null) ? 0L : diskCacheManager.getCacheSize();
  }
  
  public Drawable getDrawable(String paramString) {
    return getDrawable(paramString, null);
  }
  
  public Drawable getDrawable(String paramString, Drawable paramDrawable) {
    byte[] arrayOfByte = realGetBytes("dr_" + paramString);
    return (arrayOfByte == null) ? paramDrawable : UtilsBridge.bytes2Drawable(arrayOfByte);
  }
  
  public JSONArray getJSONArray(String paramString) {
    return getJSONArray(paramString, null);
  }
  
  public JSONArray getJSONArray(String paramString, JSONArray paramJSONArray) {
    byte[] arrayOfByte = realGetBytes("ja_" + paramString);
    return (arrayOfByte == null) ? paramJSONArray : UtilsBridge.bytes2JSONArray(arrayOfByte);
  }
  
  public JSONObject getJSONObject(String paramString) {
    return getJSONObject(paramString, null);
  }
  
  public JSONObject getJSONObject(String paramString, JSONObject paramJSONObject) {
    byte[] arrayOfByte = realGetBytes("jo_" + paramString);
    return (arrayOfByte == null) ? paramJSONObject : UtilsBridge.bytes2JSONObject(arrayOfByte);
  }
  
  public <T> T getParcelable(String paramString, Parcelable.Creator<T> paramCreator) {
    return getParcelable(paramString, paramCreator, null);
  }
  
  public <T> T getParcelable(String paramString, Parcelable.Creator<T> paramCreator, T paramT) {
    byte[] arrayOfByte = realGetBytes("pa_" + paramString);
    return (arrayOfByte == null) ? paramT : UtilsBridge.bytes2Parcelable(arrayOfByte, paramCreator);
  }
  
  public Object getSerializable(String paramString) {
    return getSerializable(paramString, null);
  }
  
  public Object getSerializable(String paramString, Object paramObject) {
    byte[] arrayOfByte = realGetBytes("se_" + paramString);
    return (arrayOfByte == null) ? paramObject : UtilsBridge.bytes2Object(arrayOfByte);
  }
  
  public String getString(String paramString) {
    return getString(paramString, null);
  }
  
  public String getString(String paramString1, String paramString2) {
    byte[] arrayOfByte = realGetBytes("st_" + paramString1);
    return (arrayOfByte == null) ? paramString2 : UtilsBridge.bytes2String(arrayOfByte);
  }
  
  public void put(String paramString, Bitmap paramBitmap) {
    put(paramString, paramBitmap, -1);
  }
  
  public void put(String paramString, Bitmap paramBitmap, int paramInt) {
    realPutBytes("bi_" + paramString, UtilsBridge.bitmap2Bytes(paramBitmap), paramInt);
  }
  
  public void put(String paramString, Drawable paramDrawable) {
    put(paramString, paramDrawable, -1);
  }
  
  public void put(String paramString, Drawable paramDrawable, int paramInt) {
    realPutBytes("dr_" + paramString, UtilsBridge.drawable2Bytes(paramDrawable), paramInt);
  }
  
  public void put(String paramString, Parcelable paramParcelable) {
    put(paramString, paramParcelable, -1);
  }
  
  public void put(String paramString, Parcelable paramParcelable, int paramInt) {
    realPutBytes("pa_" + paramString, UtilsBridge.parcelable2Bytes(paramParcelable), paramInt);
  }
  
  public void put(String paramString, Serializable paramSerializable) {
    put(paramString, paramSerializable, -1);
  }
  
  public void put(String paramString, Serializable paramSerializable, int paramInt) {
    realPutBytes("se_" + paramString, UtilsBridge.serializable2Bytes(paramSerializable), paramInt);
  }
  
  public void put(String paramString1, String paramString2) {
    put(paramString1, paramString2, -1);
  }
  
  public void put(String paramString1, String paramString2, int paramInt) {
    realPutBytes("st_" + paramString1, UtilsBridge.string2Bytes(paramString2), paramInt);
  }
  
  public void put(String paramString, JSONArray paramJSONArray) {
    put(paramString, paramJSONArray, -1);
  }
  
  public void put(String paramString, JSONArray paramJSONArray, int paramInt) {
    realPutBytes("ja_" + paramString, UtilsBridge.jsonArray2Bytes(paramJSONArray), paramInt);
  }
  
  public void put(String paramString, JSONObject paramJSONObject) {
    put(paramString, paramJSONObject, -1);
  }
  
  public void put(String paramString, JSONObject paramJSONObject, int paramInt) {
    realPutBytes("jo_" + paramString, UtilsBridge.jsonObject2Bytes(paramJSONObject), paramInt);
  }
  
  public void put(String paramString, byte[] paramArrayOfbyte) {
    put(paramString, paramArrayOfbyte, -1);
  }
  
  public void put(String paramString, byte[] paramArrayOfbyte, int paramInt) {
    realPutBytes("by_" + paramString, paramArrayOfbyte, paramInt);
  }
  
  public boolean remove(String paramString) {
    DiskCacheManager diskCacheManager = getDiskCacheManager();
    boolean bool = true;
    if (diskCacheManager == null)
      return true; 
    if (!diskCacheManager.removeByKey("by_" + paramString) || !diskCacheManager.removeByKey("st_" + paramString) || !diskCacheManager.removeByKey("jo_" + paramString) || !diskCacheManager.removeByKey("ja_" + paramString) || !diskCacheManager.removeByKey("bi_" + paramString) || !diskCacheManager.removeByKey("dr_" + paramString) || !diskCacheManager.removeByKey("pa_" + paramString) || !diskCacheManager.removeByKey("se_" + paramString))
      bool = false; 
    return bool;
  }
  
  public String toString() {
    return this.mCacheKey + "@" + Integer.toHexString(hashCode());
  }
  
  private static final class DiskCacheHelper {
    static final int TIME_INFO_LEN = 14;
    
    private static byte[] copyOfRange(byte[] param1ArrayOfbyte, int param1Int1, int param1Int2) {
      int i = param1Int2 - param1Int1;
      if (i >= 0) {
        byte[] arrayOfByte = new byte[i];
        System.arraycopy(param1ArrayOfbyte, param1Int1, arrayOfByte, 0, Math.min(param1ArrayOfbyte.length - param1Int1, i));
        return arrayOfByte;
      } 
      throw new IllegalArgumentException(param1Int1 + " > " + param1Int2);
    }
    
    private static String createDueTime(int param1Int) {
      return String.format(Locale.getDefault(), "_$%010d$_", new Object[] { Long.valueOf(System.currentTimeMillis() / 1000L + param1Int) });
    }
    
    private static byte[] getDataWithoutDueTime(byte[] param1ArrayOfbyte) {
      byte[] arrayOfByte = param1ArrayOfbyte;
      if (hasTimeInfo(param1ArrayOfbyte))
        arrayOfByte = copyOfRange(param1ArrayOfbyte, 14, param1ArrayOfbyte.length); 
      return arrayOfByte;
    }
    
    private static long getDueTime(byte[] param1ArrayOfbyte) {
      if (hasTimeInfo(param1ArrayOfbyte)) {
        String str = new String(copyOfRange(param1ArrayOfbyte, 2, 12));
        try {
          long l = Long.parseLong(str);
          return l * 1000L;
        } catch (NumberFormatException numberFormatException) {}
      } 
      return -1L;
    }
    
    private static boolean hasTimeInfo(byte[] param1ArrayOfbyte) {
      boolean bool2 = false;
      boolean bool1 = bool2;
      if (param1ArrayOfbyte != null) {
        bool1 = bool2;
        if (param1ArrayOfbyte.length >= 14) {
          bool1 = bool2;
          if (param1ArrayOfbyte[0] == 95) {
            bool1 = bool2;
            if (param1ArrayOfbyte[1] == 36) {
              bool1 = bool2;
              if (param1ArrayOfbyte[12] == 36) {
                bool1 = bool2;
                if (param1ArrayOfbyte[13] == 95)
                  bool1 = true; 
              } 
            } 
          } 
        } 
      } 
      return bool1;
    }
    
    private static boolean isDue(byte[] param1ArrayOfbyte) {
      boolean bool;
      long l = getDueTime(param1ArrayOfbyte);
      if (l != -1L && System.currentTimeMillis() > l) {
        bool = true;
      } else {
        bool = false;
      } 
      return bool;
    }
    
    private static byte[] newByteArrayWithTime(int param1Int, byte[] param1ArrayOfbyte) {
      byte[] arrayOfByte1 = createDueTime(param1Int).getBytes();
      byte[] arrayOfByte2 = new byte[arrayOfByte1.length + param1ArrayOfbyte.length];
      System.arraycopy(arrayOfByte1, 0, arrayOfByte2, 0, arrayOfByte1.length);
      System.arraycopy(param1ArrayOfbyte, 0, arrayOfByte2, arrayOfByte1.length, param1ArrayOfbyte.length);
      return arrayOfByte2;
    }
  }
  
  private static final class DiskCacheManager {
    private final AtomicInteger cacheCount;
    
    private final File cacheDir;
    
    private final AtomicLong cacheSize;
    
    private final int countLimit;
    
    private final Map<File, Long> lastUsageDates = Collections.synchronizedMap(new HashMap<>());
    
    private final Thread mThread;
    
    private final long sizeLimit;
    
    private DiskCacheManager(final File cacheDir, long param1Long, int param1Int) {
      this.cacheDir = cacheDir;
      this.sizeLimit = param1Long;
      this.countLimit = param1Int;
      this.cacheSize = new AtomicLong();
      this.cacheCount = new AtomicInteger();
      Thread thread = new Thread(new Runnable() {
            final CacheDiskUtils.DiskCacheManager this$0;
            
            final File val$cacheDir;
            
            public void run() {
              File[] arrayOfFile = cacheDir.listFiles(new FilenameFilter() {
                    final CacheDiskUtils.DiskCacheManager.null this$1;
                    
                    public boolean accept(File param3File, String param3String) {
                      return param3String.startsWith("cdu_");
                    }
                  });
              if (arrayOfFile != null) {
                int j = arrayOfFile.length;
                byte b2 = 0;
                int i = 0;
                byte b1 = 0;
                while (b2 < j) {
                  File file = arrayOfFile[b2];
                  i = (int)(i + file.length());
                  b1++;
                  CacheDiskUtils.DiskCacheManager.this.lastUsageDates.put(file, Long.valueOf(file.lastModified()));
                  b2++;
                } 
                CacheDiskUtils.DiskCacheManager.this.cacheSize.getAndAdd(i);
                CacheDiskUtils.DiskCacheManager.this.cacheCount.getAndAdd(b1);
              } 
            }
          });
      this.mThread = thread;
      thread.start();
    }
    
    private boolean clear() {
      File[] arrayOfFile = this.cacheDir.listFiles(new FilenameFilter() {
            final CacheDiskUtils.DiskCacheManager this$0;
            
            public boolean accept(File param2File, String param2String) {
              return param2String.startsWith("cdu_");
            }
          });
      boolean bool1 = true;
      boolean bool3 = true;
      boolean bool2 = bool1;
      if (arrayOfFile != null)
        if (arrayOfFile.length <= 0) {
          bool2 = bool1;
        } else {
          int i = arrayOfFile.length;
          byte b = 0;
          bool1 = bool3;
          while (b < i) {
            File file = arrayOfFile[b];
            if (!file.delete()) {
              bool1 = false;
            } else {
              this.cacheSize.addAndGet(-file.length());
              this.cacheCount.addAndGet(-1);
              this.lastUsageDates.remove(file);
            } 
            b++;
          } 
          bool2 = bool1;
          if (bool1) {
            this.lastUsageDates.clear();
            this.cacheSize.set(0L);
            this.cacheCount.set(0);
            bool2 = bool1;
          } 
        }  
      return bool2;
    }
    
    private int getCacheCount() {
      wait2InitOk();
      return this.cacheCount.get();
    }
    
    private String getCacheNameByKey(String param1String) {
      return "cdu_" + param1String.substring(0, 3) + param1String.substring(3).hashCode();
    }
    
    private long getCacheSize() {
      wait2InitOk();
      return this.cacheSize.get();
    }
    
    private File getFileBeforePut(String param1String) {
      wait2InitOk();
      File file = new File(this.cacheDir, getCacheNameByKey(param1String));
      if (file.exists()) {
        this.cacheCount.addAndGet(-1);
        this.cacheSize.addAndGet(-file.length());
      } 
      return file;
    }
    
    private File getFileIfExists(String param1String) {
      File file = new File(this.cacheDir, getCacheNameByKey(param1String));
      return !file.exists() ? null : file;
    }
    
    private void put(File param1File) {
      this.cacheCount.addAndGet(1);
      this.cacheSize.addAndGet(param1File.length());
      while (true) {
        if (this.cacheCount.get() > this.countLimit || this.cacheSize.get() > this.sizeLimit) {
          this.cacheSize.addAndGet(-removeOldest());
          this.cacheCount.addAndGet(-1);
          continue;
        } 
        return;
      } 
    }
    
    private boolean removeByKey(String param1String) {
      File file = getFileIfExists(param1String);
      if (file == null)
        return true; 
      if (!file.delete())
        return false; 
      this.cacheSize.addAndGet(-file.length());
      this.cacheCount.addAndGet(-1);
      this.lastUsageDates.remove(file);
      return true;
    }
    
    private long removeOldest() {
      if (this.lastUsageDates.isEmpty())
        return 0L; 
      null = Long.valueOf(Long.MAX_VALUE);
      Set<Map.Entry<File, Long>> set = this.lastUsageDates.entrySet();
      synchronized (this.lastUsageDates) {
        File file;
        Iterator<Map.Entry<File, Long>> iterator = set.iterator();
        set = null;
        while (iterator.hasNext()) {
          Map.Entry entry = iterator.next();
          Long long_ = (Long)entry.getValue();
          if (long_.longValue() < null.longValue()) {
            file = (File)entry.getKey();
            null = long_;
          } 
        } 
        if (file == null)
          return 0L; 
        long l = file.length();
        if (file.delete()) {
          this.lastUsageDates.remove(file);
          return l;
        } 
        return 0L;
      } 
    }
    
    private void updateModify(File param1File) {
      Long long_ = Long.valueOf(System.currentTimeMillis());
      param1File.setLastModified(long_.longValue());
      this.lastUsageDates.put(param1File, long_);
    }
    
    private void wait2InitOk() {
      try {
        this.mThread.join();
      } catch (InterruptedException interruptedException) {
        interruptedException.printStackTrace();
      } 
    }
  }
  
  class null implements Runnable {
    final CacheDiskUtils.DiskCacheManager this$0;
    
    final File val$cacheDir;
    
    public void run() {
      File[] arrayOfFile = cacheDir.listFiles(new FilenameFilter() {
            final CacheDiskUtils.DiskCacheManager.null this$1;
            
            public boolean accept(File param3File, String param3String) {
              return param3String.startsWith("cdu_");
            }
          });
      if (arrayOfFile != null) {
        int j = arrayOfFile.length;
        byte b2 = 0;
        int i = 0;
        byte b1 = 0;
        while (b2 < j) {
          File file = arrayOfFile[b2];
          i = (int)(i + file.length());
          b1++;
          this.this$0.lastUsageDates.put(file, Long.valueOf(file.lastModified()));
          b2++;
        } 
        this.this$0.cacheSize.getAndAdd(i);
        this.this$0.cacheCount.getAndAdd(b1);
      } 
    }
  }
  
  class null implements FilenameFilter {
    final CacheDiskUtils.DiskCacheManager.null this$1;
    
    public boolean accept(File param1File, String param1String) {
      return param1String.startsWith("cdu_");
    }
  }
  
  class null implements FilenameFilter {
    final CacheDiskUtils.DiskCacheManager this$0;
    
    public boolean accept(File param1File, String param1String) {
      return param1String.startsWith("cdu_");
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\blank\\utilcod\\util\CacheDiskUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */