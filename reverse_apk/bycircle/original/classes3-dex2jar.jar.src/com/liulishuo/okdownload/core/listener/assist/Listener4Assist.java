package com.liulishuo.okdownload.core.listener.assist;

import android.util.SparseArray;
import com.liulishuo.okdownload.DownloadTask;
import com.liulishuo.okdownload.core.breakpoint.BlockInfo;
import com.liulishuo.okdownload.core.breakpoint.BreakpointInfo;
import com.liulishuo.okdownload.core.cause.EndCause;

public class Listener4Assist<T extends Listener4Assist.Listener4Model> implements ListenerAssist {
  private AssistExtend assistExtend;
  
  Listener4Callback callback;
  
  private final ListenerModelHandler<T> modelHandler;
  
  public Listener4Assist(ListenerModelHandler.ModelCreator<T> paramModelCreator) {
    this.modelHandler = (ListenerModelHandler)new ListenerModelHandler<>((ListenerModelHandler.ModelCreator)paramModelCreator);
  }
  
  Listener4Assist(ListenerModelHandler<T> paramListenerModelHandler) {
    this.modelHandler = paramListenerModelHandler;
  }
  
  public void fetchEnd(DownloadTask paramDownloadTask, int paramInt) {
    Listener4Model listener4Model = (Listener4Model)this.modelHandler.getOrRecoverModel(paramDownloadTask, paramDownloadTask.getInfo());
    if (listener4Model == null)
      return; 
    AssistExtend assistExtend = this.assistExtend;
    if (assistExtend != null && assistExtend.dispatchBlockEnd(paramDownloadTask, paramInt, listener4Model))
      return; 
    Listener4Callback listener4Callback = this.callback;
    if (listener4Callback != null)
      listener4Callback.blockEnd(paramDownloadTask, paramInt, listener4Model.info.getBlock(paramInt)); 
  }
  
  public void fetchProgress(DownloadTask paramDownloadTask, int paramInt, long paramLong) {
    Listener4Model listener4Model = (Listener4Model)this.modelHandler.getOrRecoverModel(paramDownloadTask, paramDownloadTask.getInfo());
    if (listener4Model == null)
      return; 
    long l = ((Long)listener4Model.blockCurrentOffsetMap.get(paramInt)).longValue() + paramLong;
    listener4Model.blockCurrentOffsetMap.put(paramInt, Long.valueOf(l));
    listener4Model.currentOffset += paramLong;
    AssistExtend assistExtend = this.assistExtend;
    if (assistExtend != null && assistExtend.dispatchFetchProgress(paramDownloadTask, paramInt, paramLong, listener4Model))
      return; 
    Listener4Callback listener4Callback = this.callback;
    if (listener4Callback != null) {
      listener4Callback.progressBlock(paramDownloadTask, paramInt, l);
      this.callback.progress(paramDownloadTask, listener4Model.currentOffset);
    } 
  }
  
  public AssistExtend getAssistExtend() {
    return this.assistExtend;
  }
  
  public void infoReady(DownloadTask paramDownloadTask, BreakpointInfo paramBreakpointInfo, boolean paramBoolean) {
    Listener4Model listener4Model = (Listener4Model)this.modelHandler.addAndGetModel(paramDownloadTask, paramBreakpointInfo);
    AssistExtend assistExtend = this.assistExtend;
    if (assistExtend != null && assistExtend.dispatchInfoReady(paramDownloadTask, paramBreakpointInfo, paramBoolean, listener4Model))
      return; 
    Listener4Callback listener4Callback = this.callback;
    if (listener4Callback != null)
      listener4Callback.infoReady(paramDownloadTask, paramBreakpointInfo, paramBoolean, listener4Model); 
  }
  
  public boolean isAlwaysRecoverAssistModel() {
    return this.modelHandler.isAlwaysRecoverAssistModel();
  }
  
  public void setAlwaysRecoverAssistModel(boolean paramBoolean) {
    this.modelHandler.setAlwaysRecoverAssistModel(paramBoolean);
  }
  
  public void setAlwaysRecoverAssistModelIfNotSet(boolean paramBoolean) {
    this.modelHandler.setAlwaysRecoverAssistModelIfNotSet(paramBoolean);
  }
  
  public void setAssistExtend(AssistExtend paramAssistExtend) {
    this.assistExtend = paramAssistExtend;
  }
  
  public void setCallback(Listener4Callback paramListener4Callback) {
    this.callback = paramListener4Callback;
  }
  
  public void taskEnd(DownloadTask paramDownloadTask, EndCause paramEndCause, Exception paramException) {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: getfield modelHandler : Lcom/liulishuo/okdownload/core/listener/assist/ListenerModelHandler;
    //   6: aload_1
    //   7: aload_1
    //   8: invokevirtual getInfo : ()Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;
    //   11: invokevirtual removeOrCreate : (Lcom/liulishuo/okdownload/DownloadTask;Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;)Lcom/liulishuo/okdownload/core/listener/assist/ListenerModelHandler$ListenerModel;
    //   14: checkcast com/liulishuo/okdownload/core/listener/assist/Listener4Assist$Listener4Model
    //   17: astore #5
    //   19: aload_0
    //   20: getfield assistExtend : Lcom/liulishuo/okdownload/core/listener/assist/Listener4Assist$AssistExtend;
    //   23: astore #6
    //   25: aload #6
    //   27: ifnull -> 52
    //   30: aload #6
    //   32: aload_1
    //   33: aload_2
    //   34: aload_3
    //   35: aload #5
    //   37: invokeinterface dispatchTaskEnd : (Lcom/liulishuo/okdownload/DownloadTask;Lcom/liulishuo/okdownload/core/cause/EndCause;Ljava/lang/Exception;Lcom/liulishuo/okdownload/core/listener/assist/Listener4Assist$Listener4Model;)Z
    //   42: istore #4
    //   44: iload #4
    //   46: ifeq -> 52
    //   49: aload_0
    //   50: monitorexit
    //   51: return
    //   52: aload_0
    //   53: getfield callback : Lcom/liulishuo/okdownload/core/listener/assist/Listener4Assist$Listener4Callback;
    //   56: astore #6
    //   58: aload #6
    //   60: ifnull -> 75
    //   63: aload #6
    //   65: aload_1
    //   66: aload_2
    //   67: aload_3
    //   68: aload #5
    //   70: invokeinterface taskEnd : (Lcom/liulishuo/okdownload/DownloadTask;Lcom/liulishuo/okdownload/core/cause/EndCause;Ljava/lang/Exception;Lcom/liulishuo/okdownload/core/listener/assist/Listener4Assist$Listener4Model;)V
    //   75: aload_0
    //   76: monitorexit
    //   77: return
    //   78: astore_1
    //   79: aload_0
    //   80: monitorexit
    //   81: aload_1
    //   82: athrow
    // Exception table:
    //   from	to	target	type
    //   2	25	78	finally
    //   30	44	78	finally
    //   52	58	78	finally
    //   63	75	78	finally
    //   79	81	78	finally
  }
  
  public static interface AssistExtend {
    boolean dispatchBlockEnd(DownloadTask param1DownloadTask, int param1Int, Listener4Assist.Listener4Model param1Listener4Model);
    
    boolean dispatchFetchProgress(DownloadTask param1DownloadTask, int param1Int, long param1Long, Listener4Assist.Listener4Model param1Listener4Model);
    
    boolean dispatchInfoReady(DownloadTask param1DownloadTask, BreakpointInfo param1BreakpointInfo, boolean param1Boolean, Listener4Assist.Listener4Model param1Listener4Model);
    
    boolean dispatchTaskEnd(DownloadTask param1DownloadTask, EndCause param1EndCause, Exception param1Exception, Listener4Assist.Listener4Model param1Listener4Model);
  }
  
  public static interface Listener4Callback {
    void blockEnd(DownloadTask param1DownloadTask, int param1Int, BlockInfo param1BlockInfo);
    
    void infoReady(DownloadTask param1DownloadTask, BreakpointInfo param1BreakpointInfo, boolean param1Boolean, Listener4Assist.Listener4Model param1Listener4Model);
    
    void progress(DownloadTask param1DownloadTask, long param1Long);
    
    void progressBlock(DownloadTask param1DownloadTask, int param1Int, long param1Long);
    
    void taskEnd(DownloadTask param1DownloadTask, EndCause param1EndCause, Exception param1Exception, Listener4Assist.Listener4Model param1Listener4Model);
  }
  
  public static class Listener4Model implements ListenerModelHandler.ListenerModel {
    SparseArray<Long> blockCurrentOffsetMap;
    
    long currentOffset;
    
    private final int id;
    
    BreakpointInfo info;
    
    public Listener4Model(int param1Int) {
      this.id = param1Int;
    }
    
    public SparseArray<Long> cloneBlockCurrentOffsetMap() {
      return this.blockCurrentOffsetMap.clone();
    }
    
    public long getBlockCurrentOffset(int param1Int) {
      return ((Long)this.blockCurrentOffsetMap.get(param1Int)).longValue();
    }
    
    SparseArray<Long> getBlockCurrentOffsetMap() {
      return this.blockCurrentOffsetMap;
    }
    
    public long getCurrentOffset() {
      return this.currentOffset;
    }
    
    public int getId() {
      return this.id;
    }
    
    public BreakpointInfo getInfo() {
      return this.info;
    }
    
    public void onInfoValid(BreakpointInfo param1BreakpointInfo) {
      this.info = param1BreakpointInfo;
      this.currentOffset = param1BreakpointInfo.getTotalOffset();
      SparseArray<Long> sparseArray = new SparseArray();
      int i = param1BreakpointInfo.getBlockCount();
      for (byte b = 0; b < i; b++)
        sparseArray.put(b, Long.valueOf(param1BreakpointInfo.getBlock(b).getCurrentOffset())); 
      this.blockCurrentOffsetMap = sparseArray;
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\liulishuo\okdownload\core\listener\assist\Listener4Assist.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */