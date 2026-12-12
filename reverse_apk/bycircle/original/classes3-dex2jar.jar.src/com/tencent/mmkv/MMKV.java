package com.tencent.mmkv;

import android.content.Context;
import android.content.SharedPreferences;
import android.net.Uri;
import android.os.Bundle;
import android.os.Parcel;
import android.os.Parcelable;
import android.os.Process;
import android.util.Log;
import dalvik.annotation.optimization.FastNative;
import java.util.Arrays;
import java.util.EnumMap;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Map;
import java.util.Set;

public class MMKV implements SharedPreferences, SharedPreferences.Editor {
  private static final int ASHMEM_MODE = 8;
  
  private static final int BACKUP_MODE = 16;
  
  private static final int CONTEXT_MODE_MULTI_PROCESS = 4;
  
  public static final int ExpireInDay = 86400;
  
  public static final int ExpireInHour = 3600;
  
  public static final int ExpireInMinute = 60;
  
  public static final int ExpireInMonth = 2592000;
  
  public static final int ExpireInYear = 946080000;
  
  public static final int ExpireNever = 0;
  
  public static final int MULTI_PROCESS_MODE = 2;
  
  public static final int READ_ONLY_MODE = 32;
  
  public static final int SINGLE_PROCESS_MODE = 1;
  
  private static final Set<Long> checkedHandleSet;
  
  private static MMKVHandler gCallbackHandler;
  
  private static MMKVContentChangeNotification gContentChangeNotify;
  
  private static boolean gWantLogReDirecting;
  
  private static final MMKVLogLevel[] index2LogLevel;
  
  private static boolean isNativeLibLoaded;
  
  private static boolean isProcessModeCheckerEnabled;
  
  private static final EnumMap<MMKVLogLevel, Integer> logLevel2Index;
  
  private static final HashMap<String, Parcelable.Creator<?>> mCreators;
  
  private static final EnumMap<MMKVRecoverStrategic, Integer> recoverIndex;
  
  private static String rootDir;
  
  private final long nativeHandle;
  
  static {
    EnumMap<MMKVRecoverStrategic, Object> enumMap = new EnumMap<>(MMKVRecoverStrategic.class);
    recoverIndex = (EnumMap)enumMap;
    MMKVRecoverStrategic mMKVRecoverStrategic1 = MMKVRecoverStrategic.OnErrorDiscard;
    Integer integer1 = Integer.valueOf(0);
    enumMap.put(mMKVRecoverStrategic1, integer1);
    MMKVRecoverStrategic mMKVRecoverStrategic2 = MMKVRecoverStrategic.OnErrorRecover;
    Integer integer2 = Integer.valueOf(1);
    enumMap.put(mMKVRecoverStrategic2, integer2);
    enumMap = (EnumMap)new EnumMap<>(MMKVLogLevel.class);
    logLevel2Index = (EnumMap)enumMap;
    enumMap.put(MMKVLogLevel.LevelDebug, integer1);
    enumMap.put(MMKVLogLevel.LevelInfo, integer2);
    enumMap.put(MMKVLogLevel.LevelWarning, Integer.valueOf(2));
    enumMap.put(MMKVLogLevel.LevelError, Integer.valueOf(3));
    enumMap.put(MMKVLogLevel.LevelNone, Integer.valueOf(4));
    index2LogLevel = new MMKVLogLevel[] { MMKVLogLevel.LevelDebug, MMKVLogLevel.LevelInfo, MMKVLogLevel.LevelWarning, MMKVLogLevel.LevelError, MMKVLogLevel.LevelNone };
    checkedHandleSet = new HashSet<>();
    isNativeLibLoaded = false;
    rootDir = null;
    isProcessModeCheckerEnabled = true;
    mCreators = new HashMap<>();
    gCallbackHandler = null;
    gWantLogReDirecting = false;
  }
  
  private MMKV(long paramLong) {
    this.nativeHandle = paramLong;
  }
  
  private native long actualSize(long paramLong);
  
  private native String[] allKeys(long paramLong, boolean paramBoolean);
  
  public static MMKV backedUpMMKVWithID(String paramString1, int paramInt, String paramString2, String paramString3) throws RuntimeException {
    if (rootDir != null) {
      paramInt |= 0x10;
      return checkProcessMode(getMMKVWithID(paramString1, paramInt, paramString2, paramString3, 0L), paramString1, paramInt);
    } 
    throw new IllegalStateException("You should Call MMKV.initialize() first.");
  }
  
  public static native long backupAllToDirectory(String paramString);
  
  public static native boolean backupOneToDirectory(String paramString1, String paramString2, String paramString3);
  
  public static boolean checkExist(String paramString) {
    return checkExist(paramString, null);
  }
  
  public static native boolean checkExist(String paramString1, String paramString2);
  
  static MMKV checkProcessMode(long paramLong, String paramString, int paramInt) throws RuntimeException {
    if (paramLong != 0L) {
      if (!isProcessModeCheckerEnabled)
        return new MMKV(paramLong); 
      synchronized (checkedHandleSet) {
        if (!null.contains(Long.valueOf(paramLong))) {
          if (!checkProcessMode(paramLong)) {
            String str;
            if (paramInt == 1) {
              StringBuilder stringBuilder = new StringBuilder();
              this("Opening a multi-process MMKV instance [");
              paramString = stringBuilder.append(paramString).append("] with SINGLE_PROCESS_MODE!").toString();
            } else {
              StringBuilder stringBuilder2 = new StringBuilder();
              this("Opening an MMKV instance [");
              String str1 = stringBuilder2.append(paramString).append("] with MULTI_PROCESS_MODE, ").toString();
              StringBuilder stringBuilder1 = new StringBuilder();
              this();
              str = stringBuilder1.append(str1).append("while it's already been opened with SINGLE_PROCESS_MODE by someone somewhere else!").toString();
            } 
            IllegalArgumentException illegalArgumentException = new IllegalArgumentException();
            this(str);
            throw illegalArgumentException;
          } 
          null.add(Long.valueOf(paramLong));
        } 
        return new MMKV(paramLong);
      } 
    } 
    throw new RuntimeException("Fail to create an MMKV instance [" + paramString + "] in JNI");
  }
  
  private static native boolean checkProcessMode(long paramLong);
  
  private native boolean containsKey(long paramLong, String paramString);
  
  private native long count(long paramLong, boolean paramBoolean);
  
  private static native long createNB(int paramInt);
  
  public static NativeBuffer createNativeBuffer(int paramInt) {
    long l = createNB(paramInt);
    return (l == 0L) ? null : new NativeBuffer(l, paramInt);
  }
  
  private native boolean decodeBool(long paramLong, String paramString, boolean paramBoolean);
  
  private native byte[] decodeBytes(long paramLong, String paramString);
  
  private native double decodeDouble(long paramLong, String paramString, double paramDouble);
  
  private native float decodeFloat(long paramLong, String paramString, float paramFloat);
  
  private native int decodeInt(long paramLong, String paramString, int paramInt);
  
  private native long decodeLong(long paramLong1, String paramString, long paramLong2);
  
  private native String decodeString(long paramLong, String paramString1, String paramString2);
  
  private native String[] decodeStringSet(long paramLong, String paramString);
  
  public static MMKV defaultMMKV() throws RuntimeException {
    if (rootDir != null)
      return checkProcessMode(getDefaultMMKV(1, null), "DefaultMMKV", 1); 
    throw new IllegalStateException("You should Call MMKV.initialize() first.");
  }
  
  public static MMKV defaultMMKV(int paramInt, String paramString) throws RuntimeException {
    if (rootDir != null)
      return checkProcessMode(getDefaultMMKV(paramInt, paramString), "DefaultMMKV", paramInt); 
    throw new IllegalStateException("You should Call MMKV.initialize() first.");
  }
  
  public static NameSpace defaultNameSpace() throws RuntimeException {
    if (rootDir != null)
      return new NameSpace(rootDir); 
    throw new IllegalStateException("You should Call MMKV.initialize() first.");
  }
  
  private static native void destroyNB(long paramLong, int paramInt);
  
  public static void destroyNativeBuffer(NativeBuffer paramNativeBuffer) {
    destroyNB(paramNativeBuffer.pointer, paramNativeBuffer.size);
  }
  
  public static void disableProcessModeChecker() {
    synchronized (checkedHandleSet) {
      isProcessModeCheckerEnabled = false;
      enableDisableProcessMode(false);
      Log.i("MMKV", "Disable checkProcessMode()");
      return;
    } 
  }
  
  private static String doInitialize(String paramString1, String paramString2, LibLoader paramLibLoader, MMKVLogLevel paramMMKVLogLevel, boolean paramBoolean1, boolean paramBoolean2, long paramLong) {
    tryLoadNativeLib(paramLibLoader);
    jniInitialize(paramString1, paramString2, logLevel2Int(paramMMKVLogLevel), paramBoolean1, paramBoolean2, paramLong);
    rootDir = paramString1;
    return paramString1;
  }
  
  private static native void enableDisableProcessMode(boolean paramBoolean);
  
  public static void enableProcessModeChecker() {
    synchronized (checkedHandleSet) {
      isProcessModeCheckerEnabled = true;
      enableDisableProcessMode(true);
      Log.i("MMKV", "Enable checkProcessMode()");
      return;
    } 
  }
  
  private native boolean encodeBool(long paramLong, String paramString, boolean paramBoolean);
  
  private native boolean encodeBool_2(long paramLong, String paramString, boolean paramBoolean, int paramInt);
  
  private native boolean encodeBytes(long paramLong, String paramString, byte[] paramArrayOfbyte);
  
  private native boolean encodeBytes_2(long paramLong, String paramString, byte[] paramArrayOfbyte, int paramInt);
  
  private native boolean encodeDouble(long paramLong, String paramString, double paramDouble);
  
  private native boolean encodeDouble_2(long paramLong, String paramString, double paramDouble, int paramInt);
  
  private native boolean encodeFloat(long paramLong, String paramString, float paramFloat);
  
  private native boolean encodeFloat_2(long paramLong, String paramString, float paramFloat, int paramInt);
  
  private native boolean encodeInt(long paramLong, String paramString, int paramInt);
  
  private native boolean encodeInt_2(long paramLong, String paramString, int paramInt1, int paramInt2);
  
  private native boolean encodeLong(long paramLong1, String paramString, long paramLong2);
  
  private native boolean encodeLong_2(long paramLong1, String paramString, long paramLong2, int paramInt);
  
  private native boolean encodeSet(long paramLong, String paramString, String[] paramArrayOfString);
  
  private native boolean encodeSet_2(long paramLong, String paramString, String[] paramArrayOfString, int paramInt);
  
  private native boolean encodeString(long paramLong, String paramString1, String paramString2);
  
  private native boolean encodeString_2(long paramLong, String paramString1, String paramString2, int paramInt);
  
  private static native long getDefaultMMKV(int paramInt, String paramString);
  
  private static native long getMMKVWithAshmemFD(String paramString1, int paramInt1, int paramInt2, String paramString2);
  
  static native long getMMKVWithID(String paramString1, int paramInt, String paramString2, String paramString3, long paramLong);
  
  private static native long getMMKVWithIDAndSize(String paramString1, int paramInt1, int paramInt2, String paramString2);
  
  private static native boolean getNameSpace(String paramString);
  
  private byte[] getParcelableByte(Parcelable paramParcelable) {
    Parcel parcel = Parcel.obtain();
    paramParcelable.writeToParcel(parcel, 0);
    byte[] arrayOfByte = parcel.marshall();
    parcel.recycle();
    return arrayOfByte;
  }
  
  public static String getRootDir() {
    return rootDir;
  }
  
  private native long importFrom(long paramLong1, long paramLong2);
  
  public static String initialize(Context paramContext) {
    return initialize(paramContext, paramContext.getFilesDir().getAbsolutePath() + "/mmkv", null, MMKVLogLevel.LevelInfo, null);
  }
  
  public static String initialize(Context paramContext, LibLoader paramLibLoader) {
    return initialize(paramContext, paramContext.getFilesDir().getAbsolutePath() + "/mmkv", paramLibLoader, MMKVLogLevel.LevelInfo, null);
  }
  
  public static String initialize(Context paramContext, LibLoader paramLibLoader, MMKVLogLevel paramMMKVLogLevel) {
    return initialize(paramContext, paramContext.getFilesDir().getAbsolutePath() + "/mmkv", paramLibLoader, paramMMKVLogLevel, null);
  }
  
  public static String initialize(Context paramContext, MMKVLogLevel paramMMKVLogLevel) {
    return initialize(paramContext, paramContext.getFilesDir().getAbsolutePath() + "/mmkv", null, paramMMKVLogLevel, null);
  }
  
  public static String initialize(Context paramContext, String paramString) {
    return initialize(paramContext, paramString, null, MMKVLogLevel.LevelInfo, null);
  }
  
  public static String initialize(Context paramContext, String paramString, LibLoader paramLibLoader) {
    return initialize(paramContext, paramString, paramLibLoader, MMKVLogLevel.LevelInfo, null);
  }
  
  public static String initialize(Context paramContext, String paramString, LibLoader paramLibLoader, MMKVLogLevel paramMMKVLogLevel) {
    return initialize(paramContext, paramString, paramLibLoader, paramMMKVLogLevel, null);
  }
  
  public static String initialize(Context paramContext, String paramString, LibLoader paramLibLoader, MMKVLogLevel paramMMKVLogLevel, MMKVHandler paramMMKVHandler) {
    if (Process.is64Bit()) {
      boolean bool;
      String str = paramContext.getCacheDir().getAbsolutePath();
      gCallbackHandler = paramMMKVHandler;
      long l = 0L;
      if (paramMMKVHandler != null) {
        if (paramMMKVHandler.wantLogRedirecting()) {
          gWantLogReDirecting = true;
          l = paramMMKVHandler.getNativeLogHandler();
        } 
        bool = true;
      } else {
        bool = false;
        l = 0L;
      } 
      paramString = doInitialize(paramString, str, paramLibLoader, paramMMKVLogLevel, gWantLogReDirecting, bool, l);
      if (((paramContext.getApplicationInfo()).flags & 0x2) == 0) {
        disableProcessModeChecker();
      } else {
        enableProcessModeChecker();
      } 
      return paramString;
    } 
    throw new UnsupportedArchitectureException("MMKV 2.0+ requires 64-bit App, use 1.3.x instead.");
  }
  
  public static String initialize(Context paramContext, String paramString, MMKVLogLevel paramMMKVLogLevel) {
    return initialize(paramContext, paramString, null, paramMMKVLogLevel, null);
  }
  
  @Deprecated
  public static String initialize(String paramString) {
    MMKVLogLevel mMKVLogLevel = MMKVLogLevel.LevelInfo;
    return doInitialize(paramString, paramString + "/.tmp", null, mMKVLogLevel, false, false, 0L);
  }
  
  @Deprecated
  public static String initialize(String paramString, LibLoader paramLibLoader) {
    MMKVLogLevel mMKVLogLevel = MMKVLogLevel.LevelInfo;
    return doInitialize(paramString, paramString + "/.tmp", paramLibLoader, mMKVLogLevel, false, false, 0L);
  }
  
  @Deprecated
  public static String initialize(String paramString, LibLoader paramLibLoader, MMKVLogLevel paramMMKVLogLevel) {
    return doInitialize(paramString, paramString + "/.tmp", paramLibLoader, paramMMKVLogLevel, false, false, 0L);
  }
  
  @Deprecated
  public static String initialize(String paramString, MMKVLogLevel paramMMKVLogLevel) {
    return doInitialize(paramString, paramString + "/.tmp", null, paramMMKVLogLevel, false, false, 0L);
  }
  
  private native boolean isCompareBeforeSetEnabled();
  
  @FastNative
  private native boolean isEncryptionEnabled();
  
  @FastNative
  private native boolean isExpirationEnabled();
  
  public static boolean isFileValid(String paramString) {
    return isFileValid(paramString, null);
  }
  
  public static native boolean isFileValid(String paramString1, String paramString2);
  
  private static native void jniInitialize(String paramString1, String paramString2, int paramInt, boolean paramBoolean1, boolean paramBoolean2, long paramLong);
  
  private static int logLevel2Int(MMKVLogLevel paramMMKVLogLevel) {
    boolean bool1;
    int i = null.$SwitchMap$com$tencent$mmkv$MMKVLogLevel[paramMMKVLogLevel.ordinal()];
    boolean bool2 = true;
    if (i != 1) {
      bool1 = true;
      if (i != 2) {
        bool1 = true;
        if (i != 3) {
          bool1 = true;
          if (i != 4)
            bool1 = bool2; 
        } 
      } 
    } else {
      bool1 = false;
    } 
    return bool1;
  }
  
  private static void mmkvLogImp(int paramInt1, String paramString1, int paramInt2, String paramString2, String paramString3) {
    MMKVHandler mMKVHandler = gCallbackHandler;
    if (mMKVHandler != null && gWantLogReDirecting) {
      mMKVHandler.mmkvLog(index2LogLevel[paramInt1], paramString1, paramInt2, paramString2, paramString3);
    } else {
      paramInt1 = null.$SwitchMap$com$tencent$mmkv$MMKVLogLevel[index2LogLevel[paramInt1].ordinal()];
      if (paramInt1 != 1) {
        if (paramInt1 != 2) {
          if (paramInt1 != 3) {
            if (paramInt1 == 5)
              Log.i("MMKV", paramString3); 
          } else {
            Log.e("MMKV", paramString3);
          } 
        } else {
          Log.w("MMKV", paramString3);
        } 
      } else {
        Log.d("MMKV", paramString3);
      } 
    } 
  }
  
  public static MMKV mmkvWithAshmemFD(String paramString1, int paramInt1, int paramInt2, String paramString2) throws RuntimeException {
    long l = getMMKVWithAshmemFD(paramString1, paramInt1, paramInt2, paramString2);
    if (l != 0L)
      return new MMKV(l); 
    throw new RuntimeException("Fail to create an ashmem MMKV instance [" + paramString1 + "] in JNI");
  }
  
  public static MMKV mmkvWithAshmemID(Context paramContext, String paramString1, int paramInt1, int paramInt2, String paramString2) throws RuntimeException {
    if (rootDir != null) {
      String str = MMKVContentProvider.getProcessNameByPID(paramContext, Process.myPid());
      if (str != null && !str.isEmpty()) {
        if (str.contains(":")) {
          Uri uri = MMKVContentProvider.contentUri(paramContext);
          if (uri != null) {
            simpleLog(MMKVLogLevel.LevelInfo, "getting parcelable mmkv in process, Uri = " + uri);
            Bundle bundle2 = new Bundle();
            bundle2.putInt("KEY_SIZE", paramInt1);
            bundle2.putInt("KEY_MODE", paramInt2);
            if (paramString2 != null)
              bundle2.putString("KEY_CRYPT", paramString2); 
            Bundle bundle1 = paramContext.getContentResolver().call(uri, "mmkvFromAshmemID", paramString1, bundle2);
            if (bundle1 != null) {
              bundle1.setClassLoader(ParcelableMMKV.class.getClassLoader());
              ParcelableMMKV parcelableMMKV = (ParcelableMMKV)bundle1.getParcelable("KEY");
              if (parcelableMMKV != null) {
                MMKV mMKV = parcelableMMKV.toMMKV();
                if (mMKV != null) {
                  simpleLog(MMKVLogLevel.LevelInfo, mMKV.mmapID() + " fd = " + mMKV.ashmemFD() + ", meta fd = " + mMKV.ashmemMetaFD());
                  return mMKV;
                } 
              } 
            } 
          } else {
            simpleLog(MMKVLogLevel.LevelError, "MMKVContentProvider has invalid authority");
            throw new IllegalStateException("MMKVContentProvider has invalid authority");
          } 
        } 
        simpleLog(MMKVLogLevel.LevelInfo, "getting mmkv in main process");
        long l = getMMKVWithIDAndSize(paramString1, paramInt1, paramInt2 | 0x8, paramString2);
        if (l != 0L)
          return new MMKV(l); 
        throw new IllegalStateException("Fail to create an Ashmem MMKV instance [" + paramString1 + "]");
      } 
      simpleLog(MMKVLogLevel.LevelError, "process name detect fail, try again later");
      throw new IllegalStateException("process name detect fail, try again later");
    } 
    throw new IllegalStateException("You should Call MMKV.initialize() first.");
  }
  
  public static MMKV mmkvWithID(String paramString) throws RuntimeException {
    if (rootDir != null)
      return checkProcessMode(getMMKVWithID(paramString, 1, null, null, 0L), paramString, 1); 
    throw new IllegalStateException("You should Call MMKV.initialize() first.");
  }
  
  public static MMKV mmkvWithID(String paramString, int paramInt) throws RuntimeException {
    if (rootDir != null)
      return checkProcessMode(getMMKVWithID(paramString, paramInt, null, null, 0L), paramString, paramInt); 
    throw new IllegalStateException("You should Call MMKV.initialize() first.");
  }
  
  public static MMKV mmkvWithID(String paramString, int paramInt, long paramLong) throws RuntimeException {
    if (rootDir != null)
      return checkProcessMode(getMMKVWithID(paramString, paramInt, null, null, paramLong), paramString, paramInt); 
    throw new IllegalStateException("You should Call MMKV.initialize() first.");
  }
  
  public static MMKV mmkvWithID(String paramString1, int paramInt, String paramString2) throws RuntimeException {
    if (rootDir != null)
      return checkProcessMode(getMMKVWithID(paramString1, paramInt, paramString2, null, 0L), paramString1, paramInt); 
    throw new IllegalStateException("You should Call MMKV.initialize() first.");
  }
  
  public static MMKV mmkvWithID(String paramString1, int paramInt, String paramString2, String paramString3) throws RuntimeException {
    if (rootDir != null)
      return checkProcessMode(getMMKVWithID(paramString1, paramInt, paramString2, paramString3, 0L), paramString1, paramInt); 
    throw new IllegalStateException("You should Call MMKV.initialize() first.");
  }
  
  public static MMKV mmkvWithID(String paramString1, int paramInt, String paramString2, String paramString3, long paramLong) throws RuntimeException {
    if (rootDir != null)
      return checkProcessMode(getMMKVWithID(paramString1, paramInt, paramString2, paramString3, paramLong), paramString1, paramInt); 
    throw new IllegalStateException("You should Call MMKV.initialize() first.");
  }
  
  public static MMKV mmkvWithID(String paramString1, String paramString2) throws RuntimeException {
    if (rootDir != null)
      return checkProcessMode(getMMKVWithID(paramString1, 1, null, paramString2, 0L), paramString1, 1); 
    throw new IllegalStateException("You should Call MMKV.initialize() first.");
  }
  
  public static MMKV mmkvWithID(String paramString1, String paramString2, long paramLong) throws RuntimeException {
    if (rootDir != null)
      return checkProcessMode(getMMKVWithID(paramString1, 1, null, paramString2, paramLong), paramString1, 1); 
    throw new IllegalStateException("You should Call MMKV.initialize() first.");
  }
  
  public static NameSpace nameSpace(String paramString) throws RuntimeException {
    tryLoadNativeLib(null);
    if (getNameSpace(paramString))
      return new NameSpace(paramString); 
    throw new RuntimeException("Fail to get NameSpace[" + paramString + "] in JNI.");
  }
  
  @FastNative
  private native void nativeEnableCompareBeforeSet();
  
  private static void onContentChangedByOuterProcess(String paramString) {
    MMKVContentChangeNotification mMKVContentChangeNotification = gContentChangeNotify;
    if (mMKVContentChangeNotification != null)
      mMKVContentChangeNotification.onContentChangedByOuterProcess(paramString); 
  }
  
  public static native void onExit();
  
  private static int onMMKVCRCCheckFail(String paramString) {
    int i;
    MMKVRecoverStrategic mMKVRecoverStrategic = MMKVRecoverStrategic.OnErrorDiscard;
    MMKVHandler mMKVHandler = gCallbackHandler;
    if (mMKVHandler != null)
      mMKVRecoverStrategic = mMKVHandler.onMMKVCRCCheckFail(paramString); 
    simpleLog(MMKVLogLevel.LevelInfo, "Recover strategic for " + paramString + " is " + mMKVRecoverStrategic);
    Integer integer = recoverIndex.get(mMKVRecoverStrategic);
    if (integer == null) {
      i = 0;
    } else {
      i = integer.intValue();
    } 
    return i;
  }
  
  private static int onMMKVFileLengthError(String paramString) {
    int i;
    MMKVRecoverStrategic mMKVRecoverStrategic = MMKVRecoverStrategic.OnErrorDiscard;
    MMKVHandler mMKVHandler = gCallbackHandler;
    if (mMKVHandler != null)
      mMKVRecoverStrategic = mMKVHandler.onMMKVFileLengthError(paramString); 
    simpleLog(MMKVLogLevel.LevelInfo, "Recover strategic for " + paramString + " is " + mMKVRecoverStrategic);
    Integer integer = recoverIndex.get(mMKVRecoverStrategic);
    if (integer == null) {
      i = 0;
    } else {
      i = integer.intValue();
    } 
    return i;
  }
  
  public static native int pageSize();
  
  public static void registerContentChangeNotify(MMKVContentChangeNotification paramMMKVContentChangeNotification) {
    boolean bool;
    gContentChangeNotify = paramMMKVContentChangeNotification;
    if (paramMMKVContentChangeNotification != null) {
      bool = true;
    } else {
      bool = false;
    } 
    setWantsContentChangeNotify(bool);
  }
  
  public static void registerHandler(MMKVHandler paramMMKVHandler) {
    gCallbackHandler = paramMMKVHandler;
    gWantLogReDirecting = paramMMKVHandler.wantLogRedirecting();
    long l = gCallbackHandler.getNativeLogHandler();
    setCallbackHandler(gWantLogReDirecting, true, l);
  }
  
  public static boolean removeStorage(String paramString) {
    return removeStorage(paramString, null);
  }
  
  public static native boolean removeStorage(String paramString1, String paramString2);
  
  private native void removeValueForKey(long paramLong, String paramString);
  
  public static native long restoreAllFromDirectory(String paramString);
  
  public static native boolean restoreOneMMKVFromDirectory(String paramString1, String paramString2, String paramString3);
  
  private static native void setCallbackHandler(boolean paramBoolean1, boolean paramBoolean2, long paramLong);
  
  private static native void setLogLevel(int paramInt);
  
  public static void setLogLevel(MMKVLogLevel paramMMKVLogLevel) {
    setLogLevel(logLevel2Int(paramMMKVLogLevel));
  }
  
  private static native void setWantsContentChangeNotify(boolean paramBoolean);
  
  private static void simpleLog(MMKVLogLevel paramMMKVLogLevel, String paramString) {
    int i;
    StackTraceElement[] arrayOfStackTraceElement = Thread.currentThread().getStackTrace();
    StackTraceElement stackTraceElement = arrayOfStackTraceElement[arrayOfStackTraceElement.length - 1];
    Integer integer = logLevel2Index.get(paramMMKVLogLevel);
    if (integer == null) {
      i = 0;
    } else {
      i = integer.intValue();
    } 
    mmkvLogImp(i, stackTraceElement.getFileName(), stackTraceElement.getLineNumber(), stackTraceElement.getMethodName(), paramString);
  }
  
  private native void sync(boolean paramBoolean);
  
  private native long totalSize(long paramLong);
  
  private static void tryLoadNativeLib(LibLoader paramLibLoader) {
    if (isNativeLibLoaded)
      return; 
    if (paramLibLoader != null) {
      if ("StaticCpp".equals("SharedCpp"))
        paramLibLoader.loadLibrary("c++_shared"); 
      paramLibLoader.loadLibrary("mmkv");
    } else {
      if ("StaticCpp".equals("SharedCpp"))
        System.loadLibrary("c++_shared"); 
      System.loadLibrary("mmkv");
    } 
    isNativeLibLoaded = true;
  }
  
  public static void unregisterContentChangeNotify() {
    gContentChangeNotify = null;
    setWantsContentChangeNotify(false);
  }
  
  public static void unregisterHandler() {
    gCallbackHandler = null;
    setCallbackHandler(false, false, 0L);
    gWantLogReDirecting = false;
  }
  
  private native int valueSize(long paramLong, String paramString, boolean paramBoolean);
  
  public static native String version();
  
  private native int writeValueToNB(long paramLong1, String paramString, long paramLong2, int paramInt);
  
  public long actualSize() {
    return actualSize(this.nativeHandle);
  }
  
  public String[] allKeys() {
    return allKeys(this.nativeHandle, false);
  }
  
  public String[] allNonExpireKeys() {
    return allKeys(this.nativeHandle, true);
  }
  
  @Deprecated
  public void apply() {
    sync(false);
  }
  
  public native int ashmemFD();
  
  public native int ashmemMetaFD();
  
  public void async() {
    sync(false);
  }
  
  public native void checkContentChangedByOuterProcess();
  
  public native void checkReSetCryptKey(String paramString);
  
  public SharedPreferences.Editor clear() {
    clearAll();
    return this;
  }
  
  public native void clearAll();
  
  public native void clearAllWithKeepingSpace();
  
  public native void clearMemoryCache();
  
  public native void close();
  
  @Deprecated
  public boolean commit() {
    sync(true);
    return true;
  }
  
  public boolean contains(String paramString) {
    return containsKey(paramString);
  }
  
  public boolean containsKey(String paramString) {
    return containsKey(this.nativeHandle, paramString);
  }
  
  public long count() {
    return count(this.nativeHandle, false);
  }
  
  public long countNonExpiredKeys() {
    return count(this.nativeHandle, true);
  }
  
  public native String cryptKey();
  
  public boolean decodeBool(String paramString) {
    return decodeBool(this.nativeHandle, paramString, false);
  }
  
  public boolean decodeBool(String paramString, boolean paramBoolean) {
    return decodeBool(this.nativeHandle, paramString, paramBoolean);
  }
  
  public byte[] decodeBytes(String paramString) {
    return decodeBytes(paramString, (byte[])null);
  }
  
  public byte[] decodeBytes(String paramString, byte[] paramArrayOfbyte) {
    byte[] arrayOfByte = decodeBytes(this.nativeHandle, paramString);
    if (arrayOfByte != null)
      paramArrayOfbyte = arrayOfByte; 
    return paramArrayOfbyte;
  }
  
  public double decodeDouble(String paramString) {
    return decodeDouble(this.nativeHandle, paramString, 0.0D);
  }
  
  public double decodeDouble(String paramString, double paramDouble) {
    return decodeDouble(this.nativeHandle, paramString, paramDouble);
  }
  
  public float decodeFloat(String paramString) {
    return decodeFloat(this.nativeHandle, paramString, 0.0F);
  }
  
  public float decodeFloat(String paramString, float paramFloat) {
    return decodeFloat(this.nativeHandle, paramString, paramFloat);
  }
  
  public int decodeInt(String paramString) {
    return decodeInt(this.nativeHandle, paramString, 0);
  }
  
  public int decodeInt(String paramString, int paramInt) {
    return decodeInt(this.nativeHandle, paramString, paramInt);
  }
  
  public long decodeLong(String paramString) {
    return decodeLong(this.nativeHandle, paramString, 0L);
  }
  
  public long decodeLong(String paramString, long paramLong) {
    return decodeLong(this.nativeHandle, paramString, paramLong);
  }
  
  public <T extends Parcelable> T decodeParcelable(String paramString, Class<T> paramClass) {
    return decodeParcelable(paramString, paramClass, null);
  }
  
  public <T extends Parcelable> T decodeParcelable(String paramString, Class<T> paramClass, T paramT) {
    if (paramClass == null)
      return paramT; 
    byte[] arrayOfByte = decodeBytes(this.nativeHandle, paramString);
    if (arrayOfByte == null)
      return paramT; 
    Parcel parcel = Parcel.obtain();
    parcel.unmarshall(arrayOfByte, 0, arrayOfByte.length);
    parcel.setDataPosition(0);
    try {
      String str = paramClass.toString();
      synchronized (mCreators) {
        Parcelable.Creator<?> creator2 = null.get(str);
        Parcelable.Creator<?> creator1 = creator2;
        if (creator2 == null) {
          Parcelable.Creator<?> creator = (Parcelable.Creator)paramClass.getField("CREATOR").get(null);
          creator1 = creator;
          if (creator != null) {
            null.put(str, creator);
            creator1 = creator;
          } 
        } 
        if (creator1 != null) {
          Parcelable parcelable = (Parcelable)creator1.createFromParcel(parcel);
          parcel.recycle();
          return (T)parcelable;
        } 
        Exception exception = new Exception();
        StringBuilder stringBuilder = new StringBuilder();
        this("Parcelable protocol requires a non-null static Parcelable.Creator object called CREATOR on class ");
        this(stringBuilder.append(str).toString());
        throw exception;
      } 
    } catch (Exception exception) {
      simpleLog(MMKVLogLevel.LevelError, exception.toString());
      parcel.recycle();
      return paramT;
    } finally {}
    parcel.recycle();
    throw arrayOfByte;
  }
  
  public String decodeString(String paramString) {
    return decodeString(this.nativeHandle, paramString, null);
  }
  
  public String decodeString(String paramString1, String paramString2) {
    return decodeString(this.nativeHandle, paramString1, paramString2);
  }
  
  public Set<String> decodeStringSet(String paramString) {
    return decodeStringSet(paramString, (Set<String>)null);
  }
  
  public Set<String> decodeStringSet(String paramString, Set<String> paramSet) {
    return decodeStringSet(paramString, paramSet, (Class)HashSet.class);
  }
  
  public Set<String> decodeStringSet(String paramString, Set<String> paramSet, Class<? extends Set> paramClass) {
    String[] arrayOfString = decodeStringSet(this.nativeHandle, paramString);
    if (arrayOfString == null)
      return paramSet; 
    try {
      Set<String> set = paramClass.newInstance();
      set.addAll(Arrays.asList(arrayOfString));
      return set;
    } catch (IllegalAccessException|InstantiationException illegalAccessException) {
      return paramSet;
    } 
  }
  
  public native boolean disableAutoKeyExpire();
  
  public native void disableCompareBeforeSet();
  
  public SharedPreferences.Editor edit() {
    return this;
  }
  
  public native boolean enableAutoKeyExpire(int paramInt);
  
  public void enableCompareBeforeSet() {
    if (isExpirationEnabled())
      Log.e("MMKV", "enableCompareBeforeSet is invalid when Expiration is on"); 
    if (isEncryptionEnabled())
      Log.e("MMKV", "enableCompareBeforeSet is invalid when key encryption is on"); 
    nativeEnableCompareBeforeSet();
  }
  
  public boolean encode(String paramString, double paramDouble) {
    return encodeDouble(this.nativeHandle, paramString, paramDouble);
  }
  
  public boolean encode(String paramString, double paramDouble, int paramInt) {
    return encodeDouble_2(this.nativeHandle, paramString, paramDouble, paramInt);
  }
  
  public boolean encode(String paramString, float paramFloat) {
    return encodeFloat(this.nativeHandle, paramString, paramFloat);
  }
  
  public boolean encode(String paramString, float paramFloat, int paramInt) {
    return encodeFloat_2(this.nativeHandle, paramString, paramFloat, paramInt);
  }
  
  public boolean encode(String paramString, int paramInt) {
    return encodeInt(this.nativeHandle, paramString, paramInt);
  }
  
  public boolean encode(String paramString, int paramInt1, int paramInt2) {
    return encodeInt_2(this.nativeHandle, paramString, paramInt1, paramInt2);
  }
  
  public boolean encode(String paramString, long paramLong) {
    return encodeLong(this.nativeHandle, paramString, paramLong);
  }
  
  public boolean encode(String paramString, long paramLong, int paramInt) {
    return encodeLong_2(this.nativeHandle, paramString, paramLong, paramInt);
  }
  
  public boolean encode(String paramString, Parcelable paramParcelable) {
    if (paramParcelable == null)
      return encodeBytes(this.nativeHandle, paramString, null); 
    byte[] arrayOfByte = getParcelableByte(paramParcelable);
    return encodeBytes(this.nativeHandle, paramString, arrayOfByte);
  }
  
  public boolean encode(String paramString, Parcelable paramParcelable, int paramInt) {
    if (paramParcelable == null)
      return encodeBytes_2(this.nativeHandle, paramString, null, paramInt); 
    byte[] arrayOfByte = getParcelableByte(paramParcelable);
    return encodeBytes_2(this.nativeHandle, paramString, arrayOfByte, paramInt);
  }
  
  public boolean encode(String paramString1, String paramString2) {
    return encodeString(this.nativeHandle, paramString1, paramString2);
  }
  
  public boolean encode(String paramString1, String paramString2, int paramInt) {
    return encodeString_2(this.nativeHandle, paramString1, paramString2, paramInt);
  }
  
  public boolean encode(String paramString, Set<String> paramSet) {
    String[] arrayOfString;
    long l = this.nativeHandle;
    if (paramSet == null) {
      paramSet = null;
    } else {
      arrayOfString = paramSet.<String>toArray(new String[0]);
    } 
    return encodeSet(l, paramString, arrayOfString);
  }
  
  public boolean encode(String paramString, Set<String> paramSet, int paramInt) {
    String[] arrayOfString;
    long l = this.nativeHandle;
    if (paramSet == null) {
      paramSet = null;
    } else {
      arrayOfString = paramSet.<String>toArray(new String[0]);
    } 
    return encodeSet_2(l, paramString, arrayOfString, paramInt);
  }
  
  public boolean encode(String paramString, boolean paramBoolean) {
    return encodeBool(this.nativeHandle, paramString, paramBoolean);
  }
  
  public boolean encode(String paramString, boolean paramBoolean, int paramInt) {
    return encodeBool_2(this.nativeHandle, paramString, paramBoolean, paramInt);
  }
  
  public boolean encode(String paramString, byte[] paramArrayOfbyte) {
    return encodeBytes(this.nativeHandle, paramString, paramArrayOfbyte);
  }
  
  public boolean encode(String paramString, byte[] paramArrayOfbyte, int paramInt) {
    return encodeBytes_2(this.nativeHandle, paramString, paramArrayOfbyte, paramInt);
  }
  
  public Map<String, ?> getAll() {
    throw new UnsupportedOperationException("Intentionally Not Supported. Use allKeys() instead, getAll() not implement because type-erasure inside mmkv");
  }
  
  public boolean getBoolean(String paramString, boolean paramBoolean) {
    return decodeBool(this.nativeHandle, paramString, paramBoolean);
  }
  
  public byte[] getBytes(String paramString, byte[] paramArrayOfbyte) {
    return decodeBytes(paramString, paramArrayOfbyte);
  }
  
  public float getFloat(String paramString, float paramFloat) {
    return decodeFloat(this.nativeHandle, paramString, paramFloat);
  }
  
  public int getInt(String paramString, int paramInt) {
    return decodeInt(this.nativeHandle, paramString, paramInt);
  }
  
  public long getLong(String paramString, long paramLong) {
    return decodeLong(this.nativeHandle, paramString, paramLong);
  }
  
  public String getString(String paramString1, String paramString2) {
    return decodeString(this.nativeHandle, paramString1, paramString2);
  }
  
  public Set<String> getStringSet(String paramString, Set<String> paramSet) {
    return decodeStringSet(paramString, paramSet);
  }
  
  public int getValueActualSize(String paramString) {
    return valueSize(this.nativeHandle, paramString, true);
  }
  
  public int getValueSize(String paramString) {
    return valueSize(this.nativeHandle, paramString, false);
  }
  
  public long importFrom(MMKV paramMMKV) {
    return importFrom(this.nativeHandle, paramMMKV.nativeHandle);
  }
  
  public int importFromSharedPreferences(SharedPreferences paramSharedPreferences) {
    Map map = paramSharedPreferences.getAll();
    if (map == null || map.size() <= 0)
      return 0; 
    for (Map.Entry entry : map.entrySet()) {
      String str = (String)entry.getKey();
      entry = (Map.Entry)entry.getValue();
      if (str == null || entry == null)
        continue; 
      if (entry instanceof Boolean) {
        encodeBool(this.nativeHandle, str, ((Boolean)entry).booleanValue());
        continue;
      } 
      if (entry instanceof Integer) {
        encodeInt(this.nativeHandle, str, ((Integer)entry).intValue());
        continue;
      } 
      if (entry instanceof Long) {
        encodeLong(this.nativeHandle, str, ((Long)entry).longValue());
        continue;
      } 
      if (entry instanceof Float) {
        encodeFloat(this.nativeHandle, str, ((Float)entry).floatValue());
        continue;
      } 
      if (entry instanceof Double) {
        encodeDouble(this.nativeHandle, str, ((Double)entry).doubleValue());
        continue;
      } 
      if (entry instanceof String) {
        encodeString(this.nativeHandle, str, (String)entry);
        continue;
      } 
      if (entry instanceof Set) {
        encode(str, (Set<String>)entry);
        continue;
      } 
      simpleLog(MMKVLogLevel.LevelError, "unknown type: " + entry.getClass());
    } 
    return map.size();
  }
  
  public native boolean isMultiProcess();
  
  public native boolean isReadOnly();
  
  public native void lock();
  
  public native String mmapID();
  
  public SharedPreferences.Editor putBoolean(String paramString, boolean paramBoolean) {
    encodeBool(this.nativeHandle, paramString, paramBoolean);
    return this;
  }
  
  public SharedPreferences.Editor putBoolean(String paramString, boolean paramBoolean, int paramInt) {
    encodeBool_2(this.nativeHandle, paramString, paramBoolean, paramInt);
    return this;
  }
  
  public SharedPreferences.Editor putBytes(String paramString, byte[] paramArrayOfbyte) {
    encode(paramString, paramArrayOfbyte);
    return this;
  }
  
  public SharedPreferences.Editor putBytes(String paramString, byte[] paramArrayOfbyte, int paramInt) {
    encode(paramString, paramArrayOfbyte, paramInt);
    return this;
  }
  
  public SharedPreferences.Editor putFloat(String paramString, float paramFloat) {
    encodeFloat(this.nativeHandle, paramString, paramFloat);
    return this;
  }
  
  public SharedPreferences.Editor putFloat(String paramString, float paramFloat, int paramInt) {
    encodeFloat_2(this.nativeHandle, paramString, paramFloat, paramInt);
    return this;
  }
  
  public SharedPreferences.Editor putInt(String paramString, int paramInt) {
    encodeInt(this.nativeHandle, paramString, paramInt);
    return this;
  }
  
  public SharedPreferences.Editor putInt(String paramString, int paramInt1, int paramInt2) {
    encodeInt_2(this.nativeHandle, paramString, paramInt1, paramInt2);
    return this;
  }
  
  public SharedPreferences.Editor putLong(String paramString, long paramLong) {
    encodeLong(this.nativeHandle, paramString, paramLong);
    return this;
  }
  
  public SharedPreferences.Editor putLong(String paramString, long paramLong, int paramInt) {
    encodeLong_2(this.nativeHandle, paramString, paramLong, paramInt);
    return this;
  }
  
  public SharedPreferences.Editor putString(String paramString1, String paramString2) {
    encodeString(this.nativeHandle, paramString1, paramString2);
    return this;
  }
  
  public SharedPreferences.Editor putString(String paramString1, String paramString2, int paramInt) {
    encodeString_2(this.nativeHandle, paramString1, paramString2, paramInt);
    return this;
  }
  
  public SharedPreferences.Editor putStringSet(String paramString, Set<String> paramSet) {
    encode(paramString, paramSet);
    return this;
  }
  
  public SharedPreferences.Editor putStringSet(String paramString, Set<String> paramSet, int paramInt) {
    encode(paramString, paramSet, paramInt);
    return this;
  }
  
  public native boolean reKey(String paramString);
  
  public void registerOnSharedPreferenceChangeListener(SharedPreferences.OnSharedPreferenceChangeListener paramOnSharedPreferenceChangeListener) {
    throw new UnsupportedOperationException("Intentionally Not implement in MMKV");
  }
  
  public SharedPreferences.Editor remove(String paramString) {
    removeValueForKey(paramString);
    return this;
  }
  
  public void removeValueForKey(String paramString) {
    removeValueForKey(this.nativeHandle, paramString);
  }
  
  public native void removeValuesForKeys(String[] paramArrayOfString);
  
  public void sync() {
    sync(true);
  }
  
  public long totalSize() {
    return totalSize(this.nativeHandle);
  }
  
  public native void trim();
  
  public native boolean tryLock();
  
  public native void unlock();
  
  public void unregisterOnSharedPreferenceChangeListener(SharedPreferences.OnSharedPreferenceChangeListener paramOnSharedPreferenceChangeListener) {
    throw new UnsupportedOperationException("Intentionally Not implement in MMKV");
  }
  
  public int writeValueToNativeBuffer(String paramString, NativeBuffer paramNativeBuffer) {
    return writeValueToNB(this.nativeHandle, paramString, paramNativeBuffer.pointer, paramNativeBuffer.size);
  }
  
  public static interface LibLoader {
    void loadLibrary(String param1String);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\tencent\mmkv\MMKV.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */