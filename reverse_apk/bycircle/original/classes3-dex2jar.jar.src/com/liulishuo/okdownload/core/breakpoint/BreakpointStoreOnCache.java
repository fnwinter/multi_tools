package com.liulishuo.okdownload.core.breakpoint;

import android.util.SparseArray;
import com.liulishuo.okdownload.DownloadTask;
import com.liulishuo.okdownload.core.IdentifiedTask;
import com.liulishuo.okdownload.core.cause.EndCause;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.List;

public class BreakpointStoreOnCache implements DownloadStore {
  public static final int FIRST_ID = 1;
  
  private final List<Integer> fileDirtyList;
  
  private final KeyToIdMap keyToIdMap;
  
  private final HashMap<String, String> responseFilenameMap;
  
  private final List<Integer> sortedOccupiedIds;
  
  private final SparseArray<BreakpointInfo> storedInfos;
  
  private final SparseArray<IdentifiedTask> unStoredTasks = new SparseArray();
  
  public BreakpointStoreOnCache() {
    this(new SparseArray(), new ArrayList<>(), new HashMap<>());
  }
  
  public BreakpointStoreOnCache(SparseArray<BreakpointInfo> paramSparseArray, List<Integer> paramList, HashMap<String, String> paramHashMap) {
    this.storedInfos = paramSparseArray;
    this.fileDirtyList = paramList;
    this.responseFilenameMap = paramHashMap;
    this.keyToIdMap = new KeyToIdMap();
    int i = paramSparseArray.size();
    this.sortedOccupiedIds = new ArrayList<>(i);
    for (byte b = 0; b < i; b++)
      this.sortedOccupiedIds.add(Integer.valueOf(((BreakpointInfo)paramSparseArray.valueAt(b)).id)); 
    Collections.sort(this.sortedOccupiedIds);
  }
  
  BreakpointStoreOnCache(SparseArray<BreakpointInfo> paramSparseArray, List<Integer> paramList1, HashMap<String, String> paramHashMap, SparseArray<IdentifiedTask> paramSparseArray1, List<Integer> paramList2, KeyToIdMap paramKeyToIdMap) {
    this.fileDirtyList = paramList1;
    this.storedInfos = paramSparseArray;
    this.responseFilenameMap = paramHashMap;
    this.sortedOccupiedIds = paramList2;
    this.keyToIdMap = paramKeyToIdMap;
  }
  
  int allocateId() {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: iconst_0
    //   3: istore #4
    //   5: iconst_0
    //   6: istore_2
    //   7: iconst_0
    //   8: istore_1
    //   9: aload_0
    //   10: getfield sortedOccupiedIds : Ljava/util/List;
    //   13: invokeinterface size : ()I
    //   18: istore #5
    //   20: iconst_1
    //   21: istore_3
    //   22: iload_2
    //   23: iload #5
    //   25: if_icmpge -> 99
    //   28: aload_0
    //   29: getfield sortedOccupiedIds : Ljava/util/List;
    //   32: iload_2
    //   33: invokeinterface get : (I)Ljava/lang/Object;
    //   38: checkcast java/lang/Integer
    //   41: astore #6
    //   43: aload #6
    //   45: ifnonnull -> 54
    //   48: iinc #1, 1
    //   51: goto -> 104
    //   54: aload #6
    //   56: invokevirtual intValue : ()I
    //   59: istore #5
    //   61: iload_1
    //   62: ifne -> 78
    //   65: iload #5
    //   67: iconst_1
    //   68: if_icmpeq -> 90
    //   71: iconst_0
    //   72: istore_2
    //   73: iconst_1
    //   74: istore_1
    //   75: goto -> 104
    //   78: iinc #1, 1
    //   81: iload #5
    //   83: iload_1
    //   84: if_icmpeq -> 90
    //   87: goto -> 104
    //   90: iinc #2, 1
    //   93: iload #5
    //   95: istore_1
    //   96: goto -> 9
    //   99: iconst_0
    //   100: istore_2
    //   101: iload #4
    //   103: istore_1
    //   104: iload_1
    //   105: ifne -> 169
    //   108: aload_0
    //   109: getfield sortedOccupiedIds : Ljava/util/List;
    //   112: invokeinterface isEmpty : ()Z
    //   117: ifeq -> 125
    //   120: iload_3
    //   121: istore_1
    //   122: goto -> 169
    //   125: aload_0
    //   126: getfield sortedOccupiedIds : Ljava/util/List;
    //   129: astore #6
    //   131: iconst_1
    //   132: aload #6
    //   134: aload #6
    //   136: invokeinterface size : ()I
    //   141: iconst_1
    //   142: isub
    //   143: invokeinterface get : (I)Ljava/lang/Object;
    //   148: checkcast java/lang/Integer
    //   151: invokevirtual intValue : ()I
    //   154: iadd
    //   155: istore_1
    //   156: aload_0
    //   157: getfield sortedOccupiedIds : Ljava/util/List;
    //   160: invokeinterface size : ()I
    //   165: istore_2
    //   166: goto -> 169
    //   169: aload_0
    //   170: getfield sortedOccupiedIds : Ljava/util/List;
    //   173: iload_2
    //   174: iload_1
    //   175: invokestatic valueOf : (I)Ljava/lang/Integer;
    //   178: invokeinterface add : (ILjava/lang/Object;)V
    //   183: aload_0
    //   184: monitorexit
    //   185: iload_1
    //   186: ireturn
    //   187: astore #6
    //   189: aload_0
    //   190: monitorexit
    //   191: aload #6
    //   193: athrow
    // Exception table:
    //   from	to	target	type
    //   9	20	187	finally
    //   28	43	187	finally
    //   54	61	187	finally
    //   108	120	187	finally
    //   125	166	187	finally
    //   169	183	187	finally
    //   189	191	187	finally
  }
  
  public BreakpointInfo createAndInsert(DownloadTask paramDownloadTask) {
    // Byte code:
    //   0: aload_1
    //   1: invokevirtual getId : ()I
    //   4: istore_2
    //   5: new com/liulishuo/okdownload/core/breakpoint/BreakpointInfo
    //   8: dup
    //   9: iload_2
    //   10: aload_1
    //   11: invokevirtual getUrl : ()Ljava/lang/String;
    //   14: aload_1
    //   15: invokevirtual getParentFile : ()Ljava/io/File;
    //   18: aload_1
    //   19: invokevirtual getFilename : ()Ljava/lang/String;
    //   22: invokespecial <init> : (ILjava/lang/String;Ljava/io/File;Ljava/lang/String;)V
    //   25: astore_1
    //   26: aload_0
    //   27: monitorenter
    //   28: aload_0
    //   29: getfield storedInfos : Landroid/util/SparseArray;
    //   32: iload_2
    //   33: aload_1
    //   34: invokevirtual put : (ILjava/lang/Object;)V
    //   37: aload_0
    //   38: getfield unStoredTasks : Landroid/util/SparseArray;
    //   41: iload_2
    //   42: invokevirtual remove : (I)V
    //   45: aload_0
    //   46: monitorexit
    //   47: aload_1
    //   48: areturn
    //   49: astore_1
    //   50: aload_0
    //   51: monitorexit
    //   52: aload_1
    //   53: athrow
    // Exception table:
    //   from	to	target	type
    //   28	47	49	finally
    //   50	52	49	finally
  }
  
  public BreakpointInfo findAnotherInfoFromCompare(DownloadTask paramDownloadTask, BreakpointInfo paramBreakpointInfo) {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: getfield storedInfos : Landroid/util/SparseArray;
    //   6: invokevirtual clone : ()Landroid/util/SparseArray;
    //   9: astore #6
    //   11: aload_0
    //   12: monitorexit
    //   13: aload #6
    //   15: invokevirtual size : ()I
    //   18: istore #4
    //   20: iconst_0
    //   21: istore_3
    //   22: iload_3
    //   23: iload #4
    //   25: if_icmpge -> 66
    //   28: aload #6
    //   30: iload_3
    //   31: invokevirtual valueAt : (I)Ljava/lang/Object;
    //   34: checkcast com/liulishuo/okdownload/core/breakpoint/BreakpointInfo
    //   37: astore #5
    //   39: aload #5
    //   41: aload_2
    //   42: if_acmpne -> 48
    //   45: goto -> 60
    //   48: aload #5
    //   50: aload_1
    //   51: invokevirtual isSameFrom : (Lcom/liulishuo/okdownload/DownloadTask;)Z
    //   54: ifeq -> 60
    //   57: aload #5
    //   59: areturn
    //   60: iinc #3, 1
    //   63: goto -> 22
    //   66: aconst_null
    //   67: areturn
    //   68: astore_1
    //   69: aload_0
    //   70: monitorexit
    //   71: aload_1
    //   72: athrow
    // Exception table:
    //   from	to	target	type
    //   2	13	68	finally
    //   69	71	68	finally
  }
  
  public int findOrCreateId(DownloadTask paramDownloadTask) {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: getfield keyToIdMap : Lcom/liulishuo/okdownload/core/breakpoint/KeyToIdMap;
    //   6: aload_1
    //   7: invokevirtual get : (Lcom/liulishuo/okdownload/DownloadTask;)Ljava/lang/Integer;
    //   10: astore #5
    //   12: aload #5
    //   14: ifnull -> 27
    //   17: aload #5
    //   19: invokevirtual intValue : ()I
    //   22: istore_2
    //   23: aload_0
    //   24: monitorexit
    //   25: iload_2
    //   26: ireturn
    //   27: aload_0
    //   28: getfield storedInfos : Landroid/util/SparseArray;
    //   31: invokevirtual size : ()I
    //   34: istore #4
    //   36: iconst_0
    //   37: istore_3
    //   38: iconst_0
    //   39: istore_2
    //   40: iload_2
    //   41: iload #4
    //   43: if_icmpge -> 89
    //   46: aload_0
    //   47: getfield storedInfos : Landroid/util/SparseArray;
    //   50: iload_2
    //   51: invokevirtual valueAt : (I)Ljava/lang/Object;
    //   54: checkcast com/liulishuo/okdownload/core/breakpoint/BreakpointInfo
    //   57: astore #5
    //   59: aload #5
    //   61: ifnull -> 83
    //   64: aload #5
    //   66: aload_1
    //   67: invokevirtual isSameFrom : (Lcom/liulishuo/okdownload/DownloadTask;)Z
    //   70: ifeq -> 83
    //   73: aload #5
    //   75: getfield id : I
    //   78: istore_2
    //   79: aload_0
    //   80: monitorexit
    //   81: iload_2
    //   82: ireturn
    //   83: iinc #2, 1
    //   86: goto -> 40
    //   89: aload_0
    //   90: getfield unStoredTasks : Landroid/util/SparseArray;
    //   93: invokevirtual size : ()I
    //   96: istore #4
    //   98: iload_3
    //   99: istore_2
    //   100: iload_2
    //   101: iload #4
    //   103: if_icmpge -> 152
    //   106: aload_0
    //   107: getfield unStoredTasks : Landroid/util/SparseArray;
    //   110: iload_2
    //   111: invokevirtual valueAt : (I)Ljava/lang/Object;
    //   114: checkcast com/liulishuo/okdownload/core/IdentifiedTask
    //   117: astore #5
    //   119: aload #5
    //   121: ifnonnull -> 127
    //   124: goto -> 146
    //   127: aload #5
    //   129: aload_1
    //   130: invokevirtual compareIgnoreId : (Lcom/liulishuo/okdownload/core/IdentifiedTask;)Z
    //   133: ifeq -> 146
    //   136: aload #5
    //   138: invokevirtual getId : ()I
    //   141: istore_2
    //   142: aload_0
    //   143: monitorexit
    //   144: iload_2
    //   145: ireturn
    //   146: iinc #2, 1
    //   149: goto -> 100
    //   152: aload_0
    //   153: invokevirtual allocateId : ()I
    //   156: istore_2
    //   157: aload_0
    //   158: getfield unStoredTasks : Landroid/util/SparseArray;
    //   161: iload_2
    //   162: aload_1
    //   163: iload_2
    //   164: invokevirtual mock : (I)Lcom/liulishuo/okdownload/DownloadTask$MockTaskForCompare;
    //   167: invokevirtual put : (ILjava/lang/Object;)V
    //   170: aload_0
    //   171: getfield keyToIdMap : Lcom/liulishuo/okdownload/core/breakpoint/KeyToIdMap;
    //   174: aload_1
    //   175: iload_2
    //   176: invokevirtual add : (Lcom/liulishuo/okdownload/DownloadTask;I)V
    //   179: aload_0
    //   180: monitorexit
    //   181: iload_2
    //   182: ireturn
    //   183: astore_1
    //   184: aload_0
    //   185: monitorexit
    //   186: aload_1
    //   187: athrow
    // Exception table:
    //   from	to	target	type
    //   2	12	183	finally
    //   17	23	183	finally
    //   27	36	183	finally
    //   46	59	183	finally
    //   64	79	183	finally
    //   89	98	183	finally
    //   106	119	183	finally
    //   127	142	183	finally
    //   152	179	183	finally
    //   184	186	183	finally
  }
  
  public BreakpointInfo get(int paramInt) {
    return (BreakpointInfo)this.storedInfos.get(paramInt);
  }
  
  public BreakpointInfo getAfterCompleted(int paramInt) {
    return null;
  }
  
  public String getResponseFilename(String paramString) {
    return this.responseFilenameMap.get(paramString);
  }
  
  public boolean isFileDirty(int paramInt) {
    return this.fileDirtyList.contains(Integer.valueOf(paramInt));
  }
  
  public boolean isOnlyMemoryCache() {
    return true;
  }
  
  public boolean markFileClear(int paramInt) {
    synchronized (this.fileDirtyList) {
      return this.fileDirtyList.remove(Integer.valueOf(paramInt));
    } 
  }
  
  public boolean markFileDirty(int paramInt) {
    if (!this.fileDirtyList.contains(Integer.valueOf(paramInt)))
      synchronized (this.fileDirtyList) {
        if (!this.fileDirtyList.contains(Integer.valueOf(paramInt))) {
          this.fileDirtyList.add(Integer.valueOf(paramInt));
          return true;
        } 
      }  
    return false;
  }
  
  public void onSyncToFilesystemSuccess(BreakpointInfo paramBreakpointInfo, int paramInt, long paramLong) throws IOException {
    BreakpointInfo breakpointInfo = (BreakpointInfo)this.storedInfos.get(paramBreakpointInfo.id);
    if (paramBreakpointInfo == breakpointInfo) {
      breakpointInfo.getBlock(paramInt).increaseCurrentOffset(paramLong);
      return;
    } 
    throw new IOException("Info not on store!");
  }
  
  public void onTaskEnd(int paramInt, EndCause paramEndCause, Exception paramException) {
    if (paramEndCause == EndCause.COMPLETED)
      remove(paramInt); 
  }
  
  public void onTaskStart(int paramInt) {}
  
  public void remove(int paramInt) {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: getfield storedInfos : Landroid/util/SparseArray;
    //   6: iload_1
    //   7: invokevirtual remove : (I)V
    //   10: aload_0
    //   11: getfield unStoredTasks : Landroid/util/SparseArray;
    //   14: iload_1
    //   15: invokevirtual get : (I)Ljava/lang/Object;
    //   18: ifnonnull -> 35
    //   21: aload_0
    //   22: getfield sortedOccupiedIds : Ljava/util/List;
    //   25: iload_1
    //   26: invokestatic valueOf : (I)Ljava/lang/Integer;
    //   29: invokeinterface remove : (Ljava/lang/Object;)Z
    //   34: pop
    //   35: aload_0
    //   36: getfield keyToIdMap : Lcom/liulishuo/okdownload/core/breakpoint/KeyToIdMap;
    //   39: iload_1
    //   40: invokevirtual remove : (I)V
    //   43: aload_0
    //   44: monitorexit
    //   45: return
    //   46: astore_2
    //   47: aload_0
    //   48: monitorexit
    //   49: aload_2
    //   50: athrow
    // Exception table:
    //   from	to	target	type
    //   2	35	46	finally
    //   35	43	46	finally
    //   47	49	46	finally
  }
  
  public boolean update(BreakpointInfo paramBreakpointInfo) {
    // Byte code:
    //   0: aload_1
    //   1: invokevirtual getFilename : ()Ljava/lang/String;
    //   4: astore_2
    //   5: aload_1
    //   6: invokevirtual isTaskOnlyProvidedParentPath : ()Z
    //   9: ifeq -> 29
    //   12: aload_2
    //   13: ifnull -> 29
    //   16: aload_0
    //   17: getfield responseFilenameMap : Ljava/util/HashMap;
    //   20: aload_1
    //   21: invokevirtual getUrl : ()Ljava/lang/String;
    //   24: aload_2
    //   25: invokevirtual put : (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    //   28: pop
    //   29: aload_0
    //   30: getfield storedInfos : Landroid/util/SparseArray;
    //   33: aload_1
    //   34: getfield id : I
    //   37: invokevirtual get : (I)Ljava/lang/Object;
    //   40: checkcast com/liulishuo/okdownload/core/breakpoint/BreakpointInfo
    //   43: astore_2
    //   44: aload_2
    //   45: ifnull -> 81
    //   48: aload_2
    //   49: aload_1
    //   50: if_acmpne -> 55
    //   53: iconst_1
    //   54: ireturn
    //   55: aload_0
    //   56: monitorenter
    //   57: aload_0
    //   58: getfield storedInfos : Landroid/util/SparseArray;
    //   61: aload_1
    //   62: getfield id : I
    //   65: aload_1
    //   66: invokevirtual copy : ()Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;
    //   69: invokevirtual put : (ILjava/lang/Object;)V
    //   72: aload_0
    //   73: monitorexit
    //   74: iconst_1
    //   75: ireturn
    //   76: astore_1
    //   77: aload_0
    //   78: monitorexit
    //   79: aload_1
    //   80: athrow
    //   81: iconst_0
    //   82: ireturn
    // Exception table:
    //   from	to	target	type
    //   57	74	76	finally
    //   77	79	76	finally
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\liulishuo\okdownload\core\breakpoint\BreakpointStoreOnCache.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */