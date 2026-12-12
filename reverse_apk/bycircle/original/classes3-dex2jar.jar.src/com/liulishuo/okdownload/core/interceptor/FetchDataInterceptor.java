package com.liulishuo.okdownload.core.interceptor;

import com.liulishuo.okdownload.DownloadTask;
import com.liulishuo.okdownload.OkDownload;
import com.liulishuo.okdownload.core.dispatcher.CallbackDispatcher;
import com.liulishuo.okdownload.core.download.DownloadChain;
import com.liulishuo.okdownload.core.exception.InterruptException;
import com.liulishuo.okdownload.core.file.MultiPointOutputStream;
import java.io.IOException;
import java.io.InputStream;

public class FetchDataInterceptor implements Interceptor.Fetch {
  private final int blockIndex;
  
  private final CallbackDispatcher dispatcher;
  
  private final InputStream inputStream;
  
  private final MultiPointOutputStream outputStream;
  
  private final byte[] readBuffer;
  
  private final DownloadTask task;
  
  public FetchDataInterceptor(int paramInt, InputStream paramInputStream, MultiPointOutputStream paramMultiPointOutputStream, DownloadTask paramDownloadTask) {
    this.blockIndex = paramInt;
    this.inputStream = paramInputStream;
    this.readBuffer = new byte[paramDownloadTask.getReadBufferSize()];
    this.outputStream = paramMultiPointOutputStream;
    this.task = paramDownloadTask;
    this.dispatcher = OkDownload.with().callbackDispatcher();
  }
  
  public long interceptFetch(DownloadChain paramDownloadChain) throws IOException {
    if (!paramDownloadChain.getCache().isInterrupt()) {
      OkDownload.with().downloadStrategy().inspectNetworkOnWifi(paramDownloadChain.getTask());
      int i = this.inputStream.read(this.readBuffer);
      if (i == -1)
        return i; 
      this.outputStream.write(this.blockIndex, this.readBuffer, i);
      long l = i;
      paramDownloadChain.increaseCallbackBytes(l);
      if (this.dispatcher.isFetchProcessMoment(this.task))
        paramDownloadChain.flushNoCallbackIncreaseBytes(); 
      return l;
    } 
    throw InterruptException.SIGNAL;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\liulishuo\okdownload\core\interceptor\FetchDataInterceptor.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */