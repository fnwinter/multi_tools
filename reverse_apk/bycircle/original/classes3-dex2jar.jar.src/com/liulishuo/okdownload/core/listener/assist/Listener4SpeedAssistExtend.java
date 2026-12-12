package com.liulishuo.okdownload.core.listener.assist;

import android.util.SparseArray;
import com.liulishuo.okdownload.DownloadTask;
import com.liulishuo.okdownload.SpeedCalculator;
import com.liulishuo.okdownload.core.breakpoint.BlockInfo;
import com.liulishuo.okdownload.core.breakpoint.BreakpointInfo;
import com.liulishuo.okdownload.core.cause.EndCause;

public class Listener4SpeedAssistExtend implements Listener4Assist.AssistExtend, ListenerModelHandler.ModelCreator<Listener4SpeedAssistExtend.Listener4SpeedModel> {
  private Listener4SpeedCallback callback;
  
  public Listener4SpeedModel create(int paramInt) {
    return new Listener4SpeedModel(paramInt);
  }
  
  public boolean dispatchBlockEnd(DownloadTask paramDownloadTask, int paramInt, Listener4Assist.Listener4Model paramListener4Model) {
    Listener4SpeedModel listener4SpeedModel = (Listener4SpeedModel)paramListener4Model;
    ((SpeedCalculator)listener4SpeedModel.blockSpeeds.get(paramInt)).endTask();
    Listener4SpeedCallback listener4SpeedCallback = this.callback;
    if (listener4SpeedCallback != null)
      listener4SpeedCallback.blockEnd(paramDownloadTask, paramInt, paramListener4Model.info.getBlock(paramInt), listener4SpeedModel.getBlockSpeed(paramInt)); 
    return true;
  }
  
  public boolean dispatchFetchProgress(DownloadTask paramDownloadTask, int paramInt, long paramLong, Listener4Assist.Listener4Model paramListener4Model) {
    Listener4SpeedModel listener4SpeedModel = (Listener4SpeedModel)paramListener4Model;
    ((SpeedCalculator)listener4SpeedModel.blockSpeeds.get(paramInt)).downloading(paramLong);
    listener4SpeedModel.taskSpeed.downloading(paramLong);
    Listener4SpeedCallback listener4SpeedCallback = this.callback;
    if (listener4SpeedCallback != null) {
      listener4SpeedCallback.progressBlock(paramDownloadTask, paramInt, ((Long)paramListener4Model.blockCurrentOffsetMap.get(paramInt)).longValue(), listener4SpeedModel.getBlockSpeed(paramInt));
      this.callback.progress(paramDownloadTask, paramListener4Model.currentOffset, listener4SpeedModel.taskSpeed);
    } 
    return true;
  }
  
  public boolean dispatchInfoReady(DownloadTask paramDownloadTask, BreakpointInfo paramBreakpointInfo, boolean paramBoolean, Listener4Assist.Listener4Model paramListener4Model) {
    Listener4SpeedCallback listener4SpeedCallback = this.callback;
    if (listener4SpeedCallback != null)
      listener4SpeedCallback.infoReady(paramDownloadTask, paramBreakpointInfo, paramBoolean, (Listener4SpeedModel)paramListener4Model); 
    return true;
  }
  
  public boolean dispatchTaskEnd(DownloadTask paramDownloadTask, EndCause paramEndCause, Exception paramException, Listener4Assist.Listener4Model paramListener4Model) {
    SpeedCalculator speedCalculator;
    paramListener4Model = paramListener4Model;
    if (((Listener4SpeedModel)paramListener4Model).taskSpeed != null) {
      speedCalculator = ((Listener4SpeedModel)paramListener4Model).taskSpeed;
      speedCalculator.endTask();
    } else {
      speedCalculator = new SpeedCalculator();
    } 
    Listener4SpeedCallback listener4SpeedCallback = this.callback;
    if (listener4SpeedCallback != null)
      listener4SpeedCallback.taskEnd(paramDownloadTask, paramEndCause, paramException, speedCalculator); 
    return true;
  }
  
  public void setCallback(Listener4SpeedCallback paramListener4SpeedCallback) {
    this.callback = paramListener4SpeedCallback;
  }
  
  public static interface Listener4SpeedCallback {
    void blockEnd(DownloadTask param1DownloadTask, int param1Int, BlockInfo param1BlockInfo, SpeedCalculator param1SpeedCalculator);
    
    void infoReady(DownloadTask param1DownloadTask, BreakpointInfo param1BreakpointInfo, boolean param1Boolean, Listener4SpeedAssistExtend.Listener4SpeedModel param1Listener4SpeedModel);
    
    void progress(DownloadTask param1DownloadTask, long param1Long, SpeedCalculator param1SpeedCalculator);
    
    void progressBlock(DownloadTask param1DownloadTask, int param1Int, long param1Long, SpeedCalculator param1SpeedCalculator);
    
    void taskEnd(DownloadTask param1DownloadTask, EndCause param1EndCause, Exception param1Exception, SpeedCalculator param1SpeedCalculator);
  }
  
  public static class Listener4SpeedModel extends Listener4Assist.Listener4Model {
    SparseArray<SpeedCalculator> blockSpeeds;
    
    SpeedCalculator taskSpeed;
    
    public Listener4SpeedModel(int param1Int) {
      super(param1Int);
    }
    
    public SpeedCalculator getBlockSpeed(int param1Int) {
      return (SpeedCalculator)this.blockSpeeds.get(param1Int);
    }
    
    public SpeedCalculator getTaskSpeed() {
      return this.taskSpeed;
    }
    
    public void onInfoValid(BreakpointInfo param1BreakpointInfo) {
      super.onInfoValid(param1BreakpointInfo);
      this.taskSpeed = new SpeedCalculator();
      this.blockSpeeds = new SparseArray();
      int i = param1BreakpointInfo.getBlockCount();
      for (byte b = 0; b < i; b++)
        this.blockSpeeds.put(b, new SpeedCalculator()); 
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\liulishuo\okdownload\core\listener\assist\Listener4SpeedAssistExtend.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */