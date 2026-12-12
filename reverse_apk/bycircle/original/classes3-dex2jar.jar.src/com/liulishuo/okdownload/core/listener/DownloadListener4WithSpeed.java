package com.liulishuo.okdownload.core.listener;

import com.liulishuo.okdownload.DownloadTask;
import com.liulishuo.okdownload.core.breakpoint.BlockInfo;
import com.liulishuo.okdownload.core.breakpoint.BreakpointInfo;
import com.liulishuo.okdownload.core.cause.EndCause;
import com.liulishuo.okdownload.core.listener.assist.Listener4Assist;
import com.liulishuo.okdownload.core.listener.assist.Listener4SpeedAssistExtend;
import com.liulishuo.okdownload.core.listener.assist.ListenerModelHandler;

public abstract class DownloadListener4WithSpeed extends DownloadListener4 implements Listener4SpeedAssistExtend.Listener4SpeedCallback {
  public DownloadListener4WithSpeed() {
    this(new Listener4SpeedAssistExtend());
  }
  
  private DownloadListener4WithSpeed(Listener4SpeedAssistExtend paramListener4SpeedAssistExtend) {
    super(new Listener4Assist(new Listener4WithSpeedModelCreator(null)));
    paramListener4SpeedAssistExtend.setCallback(this);
    setAssistExtend((Listener4Assist.AssistExtend)paramListener4SpeedAssistExtend);
  }
  
  public final void blockEnd(DownloadTask paramDownloadTask, int paramInt, BlockInfo paramBlockInfo) {}
  
  public final void infoReady(DownloadTask paramDownloadTask, BreakpointInfo paramBreakpointInfo, boolean paramBoolean, Listener4Assist.Listener4Model paramListener4Model) {}
  
  public final void progress(DownloadTask paramDownloadTask, long paramLong) {}
  
  public final void progressBlock(DownloadTask paramDownloadTask, int paramInt, long paramLong) {}
  
  public final void taskEnd(DownloadTask paramDownloadTask, EndCause paramEndCause, Exception paramException, Listener4Assist.Listener4Model paramListener4Model) {}
  
  private static class Listener4WithSpeedModelCreator implements ListenerModelHandler.ModelCreator<Listener4SpeedAssistExtend.Listener4SpeedModel> {
    private Listener4WithSpeedModelCreator() {}
    
    public Listener4SpeedAssistExtend.Listener4SpeedModel create(int param1Int) {
      return new Listener4SpeedAssistExtend.Listener4SpeedModel(param1Int);
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\liulishuo\okdownload\core\listener\DownloadListener4WithSpeed.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */