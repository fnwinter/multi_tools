package com.liulishuo.okdownload;

import android.util.SparseArray;
import com.liulishuo.okdownload.core.breakpoint.BreakpointInfo;
import com.liulishuo.okdownload.core.cause.EndCause;
import com.liulishuo.okdownload.core.cause.ResumeFailedCause;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;

public class UnifiedListenerManager {
  final List<Integer> autoRemoveListenerIdList = new ArrayList<>();
  
  final DownloadListener hostListener = new DownloadListener() {
      final UnifiedListenerManager this$0;
      
      public void connectEnd(DownloadTask param1DownloadTask, int param1Int1, int param1Int2, Map<String, List<String>> param1Map) {
        DownloadListener[] arrayOfDownloadListener = UnifiedListenerManager.getThreadSafeArray(param1DownloadTask, UnifiedListenerManager.this.realListenerMap);
        if (arrayOfDownloadListener == null)
          return; 
        int i = arrayOfDownloadListener.length;
        for (byte b = 0; b < i; b++) {
          DownloadListener downloadListener = arrayOfDownloadListener[b];
          if (downloadListener != null)
            downloadListener.connectEnd(param1DownloadTask, param1Int1, param1Int2, param1Map); 
        } 
      }
      
      public void connectStart(DownloadTask param1DownloadTask, int param1Int, Map<String, List<String>> param1Map) {
        DownloadListener[] arrayOfDownloadListener = UnifiedListenerManager.getThreadSafeArray(param1DownloadTask, UnifiedListenerManager.this.realListenerMap);
        if (arrayOfDownloadListener == null)
          return; 
        int i = arrayOfDownloadListener.length;
        for (byte b = 0; b < i; b++) {
          DownloadListener downloadListener = arrayOfDownloadListener[b];
          if (downloadListener != null)
            downloadListener.connectStart(param1DownloadTask, param1Int, param1Map); 
        } 
      }
      
      public void connectTrialEnd(DownloadTask param1DownloadTask, int param1Int, Map<String, List<String>> param1Map) {
        DownloadListener[] arrayOfDownloadListener = UnifiedListenerManager.getThreadSafeArray(param1DownloadTask, UnifiedListenerManager.this.realListenerMap);
        if (arrayOfDownloadListener == null)
          return; 
        int i = arrayOfDownloadListener.length;
        for (byte b = 0; b < i; b++) {
          DownloadListener downloadListener = arrayOfDownloadListener[b];
          if (downloadListener != null)
            downloadListener.connectTrialEnd(param1DownloadTask, param1Int, param1Map); 
        } 
      }
      
      public void connectTrialStart(DownloadTask param1DownloadTask, Map<String, List<String>> param1Map) {
        DownloadListener[] arrayOfDownloadListener = UnifiedListenerManager.getThreadSafeArray(param1DownloadTask, UnifiedListenerManager.this.realListenerMap);
        if (arrayOfDownloadListener == null)
          return; 
        int i = arrayOfDownloadListener.length;
        for (byte b = 0; b < i; b++) {
          DownloadListener downloadListener = arrayOfDownloadListener[b];
          if (downloadListener != null)
            downloadListener.connectTrialStart(param1DownloadTask, param1Map); 
        } 
      }
      
      public void downloadFromBeginning(DownloadTask param1DownloadTask, BreakpointInfo param1BreakpointInfo, ResumeFailedCause param1ResumeFailedCause) {
        DownloadListener[] arrayOfDownloadListener = UnifiedListenerManager.getThreadSafeArray(param1DownloadTask, UnifiedListenerManager.this.realListenerMap);
        if (arrayOfDownloadListener == null)
          return; 
        int i = arrayOfDownloadListener.length;
        for (byte b = 0; b < i; b++) {
          DownloadListener downloadListener = arrayOfDownloadListener[b];
          if (downloadListener != null)
            downloadListener.downloadFromBeginning(param1DownloadTask, param1BreakpointInfo, param1ResumeFailedCause); 
        } 
      }
      
      public void downloadFromBreakpoint(DownloadTask param1DownloadTask, BreakpointInfo param1BreakpointInfo) {
        DownloadListener[] arrayOfDownloadListener = UnifiedListenerManager.getThreadSafeArray(param1DownloadTask, UnifiedListenerManager.this.realListenerMap);
        if (arrayOfDownloadListener == null)
          return; 
        int i = arrayOfDownloadListener.length;
        for (byte b = 0; b < i; b++) {
          DownloadListener downloadListener = arrayOfDownloadListener[b];
          if (downloadListener != null)
            downloadListener.downloadFromBreakpoint(param1DownloadTask, param1BreakpointInfo); 
        } 
      }
      
      public void fetchEnd(DownloadTask param1DownloadTask, int param1Int, long param1Long) {
        DownloadListener[] arrayOfDownloadListener = UnifiedListenerManager.getThreadSafeArray(param1DownloadTask, UnifiedListenerManager.this.realListenerMap);
        if (arrayOfDownloadListener == null)
          return; 
        int i = arrayOfDownloadListener.length;
        for (byte b = 0; b < i; b++) {
          DownloadListener downloadListener = arrayOfDownloadListener[b];
          if (downloadListener != null)
            downloadListener.fetchEnd(param1DownloadTask, param1Int, param1Long); 
        } 
      }
      
      public void fetchProgress(DownloadTask param1DownloadTask, int param1Int, long param1Long) {
        DownloadListener[] arrayOfDownloadListener = UnifiedListenerManager.getThreadSafeArray(param1DownloadTask, UnifiedListenerManager.this.realListenerMap);
        if (arrayOfDownloadListener == null)
          return; 
        int i = arrayOfDownloadListener.length;
        for (byte b = 0; b < i; b++) {
          DownloadListener downloadListener = arrayOfDownloadListener[b];
          if (downloadListener != null)
            downloadListener.fetchProgress(param1DownloadTask, param1Int, param1Long); 
        } 
      }
      
      public void fetchStart(DownloadTask param1DownloadTask, int param1Int, long param1Long) {
        DownloadListener[] arrayOfDownloadListener = UnifiedListenerManager.getThreadSafeArray(param1DownloadTask, UnifiedListenerManager.this.realListenerMap);
        if (arrayOfDownloadListener == null)
          return; 
        int i = arrayOfDownloadListener.length;
        for (byte b = 0; b < i; b++) {
          DownloadListener downloadListener = arrayOfDownloadListener[b];
          if (downloadListener != null)
            downloadListener.fetchStart(param1DownloadTask, param1Int, param1Long); 
        } 
      }
      
      public void taskEnd(DownloadTask param1DownloadTask, EndCause param1EndCause, Exception param1Exception) {
        DownloadListener[] arrayOfDownloadListener = UnifiedListenerManager.getThreadSafeArray(param1DownloadTask, UnifiedListenerManager.this.realListenerMap);
        if (arrayOfDownloadListener == null)
          return; 
        int i = arrayOfDownloadListener.length;
        for (byte b = 0; b < i; b++) {
          DownloadListener downloadListener = arrayOfDownloadListener[b];
          if (downloadListener != null)
            downloadListener.taskEnd(param1DownloadTask, param1EndCause, param1Exception); 
        } 
        if (UnifiedListenerManager.this.autoRemoveListenerIdList.contains(Integer.valueOf(param1DownloadTask.getId())))
          UnifiedListenerManager.this.detachListener(param1DownloadTask.getId()); 
      }
      
      public void taskStart(DownloadTask param1DownloadTask) {
        DownloadListener[] arrayOfDownloadListener = UnifiedListenerManager.getThreadSafeArray(param1DownloadTask, UnifiedListenerManager.this.realListenerMap);
        if (arrayOfDownloadListener == null)
          return; 
        int i = arrayOfDownloadListener.length;
        for (byte b = 0; b < i; b++) {
          DownloadListener downloadListener = arrayOfDownloadListener[b];
          if (downloadListener != null)
            downloadListener.taskStart(param1DownloadTask); 
        } 
      }
    };
  
  final SparseArray<ArrayList<DownloadListener>> realListenerMap = new SparseArray();
  
  private static DownloadListener[] getThreadSafeArray(DownloadTask paramDownloadTask, SparseArray<ArrayList<DownloadListener>> paramSparseArray) {
    ArrayList arrayList = (ArrayList)paramSparseArray.get(paramDownloadTask.getId());
    if (arrayList == null || arrayList.size() <= 0)
      return null; 
    DownloadListener[] arrayOfDownloadListener = new DownloadListener[arrayList.size()];
    arrayList.toArray((Object[])arrayOfDownloadListener);
    return arrayOfDownloadListener;
  }
  
  public void addAutoRemoveListenersWhenTaskEnd(int paramInt) {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: getfield autoRemoveListenerIdList : Ljava/util/List;
    //   6: iload_1
    //   7: invokestatic valueOf : (I)Ljava/lang/Integer;
    //   10: invokeinterface contains : (Ljava/lang/Object;)Z
    //   15: istore_2
    //   16: iload_2
    //   17: ifeq -> 23
    //   20: aload_0
    //   21: monitorexit
    //   22: return
    //   23: aload_0
    //   24: getfield autoRemoveListenerIdList : Ljava/util/List;
    //   27: iload_1
    //   28: invokestatic valueOf : (I)Ljava/lang/Integer;
    //   31: invokeinterface add : (Ljava/lang/Object;)Z
    //   36: pop
    //   37: aload_0
    //   38: monitorexit
    //   39: return
    //   40: astore_3
    //   41: aload_0
    //   42: monitorexit
    //   43: aload_3
    //   44: athrow
    // Exception table:
    //   from	to	target	type
    //   2	16	40	finally
    //   23	37	40	finally
    //   41	43	40	finally
  }
  
  public void attachAndEnqueueIfNotRun(DownloadTask paramDownloadTask, DownloadListener paramDownloadListener) {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: aload_1
    //   4: aload_2
    //   5: invokevirtual attachListener : (Lcom/liulishuo/okdownload/DownloadTask;Lcom/liulishuo/okdownload/DownloadListener;)V
    //   8: aload_0
    //   9: aload_1
    //   10: invokevirtual isTaskPendingOrRunning : (Lcom/liulishuo/okdownload/DownloadTask;)Z
    //   13: ifne -> 24
    //   16: aload_1
    //   17: aload_0
    //   18: getfield hostListener : Lcom/liulishuo/okdownload/DownloadListener;
    //   21: invokevirtual enqueue : (Lcom/liulishuo/okdownload/DownloadListener;)V
    //   24: aload_0
    //   25: monitorexit
    //   26: return
    //   27: astore_1
    //   28: aload_0
    //   29: monitorexit
    //   30: aload_1
    //   31: athrow
    // Exception table:
    //   from	to	target	type
    //   2	24	27	finally
    //   28	30	27	finally
  }
  
  public void attachListener(DownloadTask paramDownloadTask, DownloadListener paramDownloadListener) {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_1
    //   3: invokevirtual getId : ()I
    //   6: istore_3
    //   7: aload_0
    //   8: getfield realListenerMap : Landroid/util/SparseArray;
    //   11: iload_3
    //   12: invokevirtual get : (I)Ljava/lang/Object;
    //   15: checkcast java/util/ArrayList
    //   18: astore #4
    //   20: aload #4
    //   22: astore_1
    //   23: aload #4
    //   25: ifnonnull -> 45
    //   28: new java/util/ArrayList
    //   31: astore_1
    //   32: aload_1
    //   33: invokespecial <init> : ()V
    //   36: aload_0
    //   37: getfield realListenerMap : Landroid/util/SparseArray;
    //   40: iload_3
    //   41: aload_1
    //   42: invokevirtual put : (ILjava/lang/Object;)V
    //   45: aload_1
    //   46: aload_2
    //   47: invokevirtual contains : (Ljava/lang/Object;)Z
    //   50: ifne -> 76
    //   53: aload_1
    //   54: aload_2
    //   55: invokevirtual add : (Ljava/lang/Object;)Z
    //   58: pop
    //   59: aload_2
    //   60: instanceof com/liulishuo/okdownload/core/listener/assist/ListenerAssist
    //   63: ifeq -> 76
    //   66: aload_2
    //   67: checkcast com/liulishuo/okdownload/core/listener/assist/ListenerAssist
    //   70: iconst_1
    //   71: invokeinterface setAlwaysRecoverAssistModelIfNotSet : (Z)V
    //   76: aload_0
    //   77: monitorexit
    //   78: return
    //   79: astore_1
    //   80: aload_0
    //   81: monitorexit
    //   82: aload_1
    //   83: athrow
    // Exception table:
    //   from	to	target	type
    //   2	20	79	finally
    //   28	45	79	finally
    //   45	76	79	finally
    //   80	82	79	finally
  }
  
  public void detachListener(int paramInt) {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: getfield realListenerMap : Landroid/util/SparseArray;
    //   6: iload_1
    //   7: invokevirtual remove : (I)V
    //   10: aload_0
    //   11: monitorexit
    //   12: return
    //   13: astore_2
    //   14: aload_0
    //   15: monitorexit
    //   16: aload_2
    //   17: athrow
    // Exception table:
    //   from	to	target	type
    //   2	10	13	finally
    //   14	16	13	finally
  }
  
  public void detachListener(DownloadListener paramDownloadListener) {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: getfield realListenerMap : Landroid/util/SparseArray;
    //   6: invokevirtual size : ()I
    //   9: istore_3
    //   10: new java/util/ArrayList
    //   13: astore #5
    //   15: aload #5
    //   17: invokespecial <init> : ()V
    //   20: iconst_0
    //   21: istore_2
    //   22: iload_2
    //   23: iload_3
    //   24: if_icmpge -> 92
    //   27: aload_0
    //   28: getfield realListenerMap : Landroid/util/SparseArray;
    //   31: iload_2
    //   32: invokevirtual valueAt : (I)Ljava/lang/Object;
    //   35: checkcast java/util/List
    //   38: astore #4
    //   40: aload #4
    //   42: ifnonnull -> 48
    //   45: goto -> 86
    //   48: aload #4
    //   50: aload_1
    //   51: invokeinterface remove : (Ljava/lang/Object;)Z
    //   56: pop
    //   57: aload #4
    //   59: invokeinterface isEmpty : ()Z
    //   64: ifeq -> 86
    //   67: aload #5
    //   69: aload_0
    //   70: getfield realListenerMap : Landroid/util/SparseArray;
    //   73: iload_2
    //   74: invokevirtual keyAt : (I)I
    //   77: invokestatic valueOf : (I)Ljava/lang/Integer;
    //   80: invokeinterface add : (Ljava/lang/Object;)Z
    //   85: pop
    //   86: iinc #2, 1
    //   89: goto -> 22
    //   92: aload #5
    //   94: invokeinterface iterator : ()Ljava/util/Iterator;
    //   99: astore_1
    //   100: aload_1
    //   101: invokeinterface hasNext : ()Z
    //   106: ifeq -> 133
    //   109: aload_1
    //   110: invokeinterface next : ()Ljava/lang/Object;
    //   115: checkcast java/lang/Integer
    //   118: invokevirtual intValue : ()I
    //   121: istore_2
    //   122: aload_0
    //   123: getfield realListenerMap : Landroid/util/SparseArray;
    //   126: iload_2
    //   127: invokevirtual remove : (I)V
    //   130: goto -> 100
    //   133: aload_0
    //   134: monitorexit
    //   135: return
    //   136: astore_1
    //   137: aload_0
    //   138: monitorexit
    //   139: aload_1
    //   140: athrow
    // Exception table:
    //   from	to	target	type
    //   2	20	136	finally
    //   27	40	136	finally
    //   48	86	136	finally
    //   92	100	136	finally
    //   100	130	136	finally
    //   137	139	136	finally
  }
  
  public boolean detachListener(DownloadTask paramDownloadTask, DownloadListener paramDownloadListener) {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_1
    //   3: invokevirtual getId : ()I
    //   6: istore_3
    //   7: aload_0
    //   8: getfield realListenerMap : Landroid/util/SparseArray;
    //   11: iload_3
    //   12: invokevirtual get : (I)Ljava/lang/Object;
    //   15: checkcast java/util/List
    //   18: astore_1
    //   19: aload_1
    //   20: ifnonnull -> 27
    //   23: aload_0
    //   24: monitorexit
    //   25: iconst_0
    //   26: ireturn
    //   27: aload_1
    //   28: aload_2
    //   29: invokeinterface remove : (Ljava/lang/Object;)Z
    //   34: istore #4
    //   36: aload_1
    //   37: invokeinterface isEmpty : ()Z
    //   42: ifeq -> 53
    //   45: aload_0
    //   46: getfield realListenerMap : Landroid/util/SparseArray;
    //   49: iload_3
    //   50: invokevirtual remove : (I)V
    //   53: aload_0
    //   54: monitorexit
    //   55: iload #4
    //   57: ireturn
    //   58: astore_1
    //   59: aload_0
    //   60: monitorexit
    //   61: aload_1
    //   62: athrow
    // Exception table:
    //   from	to	target	type
    //   2	19	58	finally
    //   27	53	58	finally
    //   59	61	58	finally
  }
  
  public void enqueueTaskWithUnifiedListener(DownloadTask paramDownloadTask, DownloadListener paramDownloadListener) {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: aload_1
    //   4: aload_2
    //   5: invokevirtual attachListener : (Lcom/liulishuo/okdownload/DownloadTask;Lcom/liulishuo/okdownload/DownloadListener;)V
    //   8: aload_1
    //   9: aload_0
    //   10: getfield hostListener : Lcom/liulishuo/okdownload/DownloadListener;
    //   13: invokevirtual enqueue : (Lcom/liulishuo/okdownload/DownloadListener;)V
    //   16: aload_0
    //   17: monitorexit
    //   18: return
    //   19: astore_1
    //   20: aload_0
    //   21: monitorexit
    //   22: aload_1
    //   23: athrow
    // Exception table:
    //   from	to	target	type
    //   2	16	19	finally
    //   20	22	19	finally
  }
  
  public void executeTaskWithUnifiedListener(DownloadTask paramDownloadTask, DownloadListener paramDownloadListener) {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: aload_1
    //   4: aload_2
    //   5: invokevirtual attachListener : (Lcom/liulishuo/okdownload/DownloadTask;Lcom/liulishuo/okdownload/DownloadListener;)V
    //   8: aload_1
    //   9: aload_0
    //   10: getfield hostListener : Lcom/liulishuo/okdownload/DownloadListener;
    //   13: invokevirtual execute : (Lcom/liulishuo/okdownload/DownloadListener;)V
    //   16: aload_0
    //   17: monitorexit
    //   18: return
    //   19: astore_1
    //   20: aload_0
    //   21: monitorexit
    //   22: aload_1
    //   23: athrow
    // Exception table:
    //   from	to	target	type
    //   2	16	19	finally
    //   20	22	19	finally
  }
  
  public DownloadListener getHostListener() {
    return this.hostListener;
  }
  
  boolean isTaskPendingOrRunning(DownloadTask paramDownloadTask) {
    return StatusUtil.isSameTaskPendingOrRunning(paramDownloadTask);
  }
  
  public void removeAutoRemoveListenersWhenTaskEnd(int paramInt) {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: getfield autoRemoveListenerIdList : Ljava/util/List;
    //   6: iload_1
    //   7: invokestatic valueOf : (I)Ljava/lang/Integer;
    //   10: invokeinterface remove : (Ljava/lang/Object;)Z
    //   15: pop
    //   16: aload_0
    //   17: monitorexit
    //   18: return
    //   19: astore_2
    //   20: aload_0
    //   21: monitorexit
    //   22: aload_2
    //   23: athrow
    // Exception table:
    //   from	to	target	type
    //   2	16	19	finally
    //   20	22	19	finally
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\liulishuo\okdownload\UnifiedListenerManager.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */