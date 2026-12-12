package com.liulishuo.okdownload.core.interceptor;

import com.liulishuo.okdownload.OkDownload;
import com.liulishuo.okdownload.core.Util;
import com.liulishuo.okdownload.core.breakpoint.BlockInfo;
import com.liulishuo.okdownload.core.breakpoint.BreakpointInfo;
import com.liulishuo.okdownload.core.breakpoint.DownloadStore;
import com.liulishuo.okdownload.core.cause.ResumeFailedCause;
import com.liulishuo.okdownload.core.connection.DownloadConnection;
import com.liulishuo.okdownload.core.download.DownloadChain;
import com.liulishuo.okdownload.core.exception.InterruptException;
import com.liulishuo.okdownload.core.exception.RetryException;
import com.liulishuo.okdownload.core.file.MultiPointOutputStream;
import java.io.IOException;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

public class BreakpointInterceptor implements Interceptor.Connect, Interceptor.Fetch {
  private static final Pattern CONTENT_RANGE_RIGHT_VALUE = Pattern.compile(".*\\d+ *- *(\\d+) */ *\\d+");
  
  private static final String TAG = "BreakpointInterceptor";
  
  static long getRangeRightFromContentRange(String paramString) {
    Matcher matcher = CONTENT_RANGE_RIGHT_VALUE.matcher(paramString);
    return matcher.find() ? Long.parseLong(matcher.group(1)) : -1L;
  }
  
  long getExactContentLengthRangeFrom0(DownloadConnection.Connected paramConnected) {
    // Byte code:
    //   0: aload_1
    //   1: ldc 'Content-Range'
    //   3: invokeinterface getResponseHeaderField : (Ljava/lang/String;)Ljava/lang/String;
    //   8: astore #6
    //   10: aload #6
    //   12: invokestatic isEmpty : (Ljava/lang/CharSequence;)Z
    //   15: ifne -> 37
    //   18: aload #6
    //   20: invokestatic getRangeRightFromContentRange : (Ljava/lang/String;)J
    //   23: lstore_2
    //   24: lload_2
    //   25: lconst_0
    //   26: lcmp
    //   27: ifle -> 37
    //   30: lload_2
    //   31: lconst_1
    //   32: ladd
    //   33: lstore_2
    //   34: goto -> 41
    //   37: ldc2_w -1
    //   40: lstore_2
    //   41: lload_2
    //   42: lstore #4
    //   44: lload_2
    //   45: lconst_0
    //   46: lcmp
    //   47: ifge -> 75
    //   50: aload_1
    //   51: ldc 'Content-Length'
    //   53: invokeinterface getResponseHeaderField : (Ljava/lang/String;)Ljava/lang/String;
    //   58: astore_1
    //   59: lload_2
    //   60: lstore #4
    //   62: aload_1
    //   63: invokestatic isEmpty : (Ljava/lang/CharSequence;)Z
    //   66: ifne -> 75
    //   69: aload_1
    //   70: invokestatic parseLong : (Ljava/lang/String;)J
    //   73: lstore #4
    //   75: lload #4
    //   77: lreturn
  }
  
  public DownloadConnection.Connected interceptConnect(DownloadChain paramDownloadChain) throws IOException {
    DownloadConnection.Connected connected = paramDownloadChain.processConnect();
    BreakpointInfo breakpointInfo = paramDownloadChain.getInfo();
    if (!paramDownloadChain.getCache().isInterrupt()) {
      int i = breakpointInfo.getBlockCount();
      boolean bool = true;
      if (i == 1 && !breakpointInfo.isChunked()) {
        long l1 = getExactContentLengthRangeFrom0(connected);
        long l2 = breakpointInfo.getTotalLength();
        if (l1 > 0L && l1 != l2) {
          Util.d("BreakpointInterceptor", "SingleBlock special check: the response instance-length[" + l1 + "] isn't equal to the instance length from trial-connection[" + l2 + "]");
          if (breakpointInfo.getBlock(0).getRangeLeft() == 0L)
            bool = false; 
          BlockInfo blockInfo = new BlockInfo(0L, l1);
          breakpointInfo.resetBlockInfos();
          breakpointInfo.addBlock(blockInfo);
          if (!bool) {
            OkDownload.with().callbackDispatcher().dispatch().downloadFromBeginning(paramDownloadChain.getTask(), breakpointInfo, ResumeFailedCause.CONTENT_LENGTH_CHANGED);
          } else {
            Util.w("BreakpointInterceptor", "Discard breakpoint because of on this special case, we have to download from beginning");
            throw new RetryException("Discard breakpoint because of on this special case, we have to download from beginning");
          } 
        } 
      } 
      DownloadStore downloadStore = paramDownloadChain.getDownloadStore();
      try {
        if (downloadStore.update(breakpointInfo))
          return connected; 
        IOException iOException = new IOException();
        this("Update store failed!");
        throw iOException;
      } catch (Exception exception) {
        throw new IOException("Update store failed!", exception);
      } 
    } 
    throw InterruptException.SIGNAL;
  }
  
  public long interceptFetch(DownloadChain paramDownloadChain) throws IOException {
    boolean bool;
    long l2 = paramDownloadChain.getResponseContentLength();
    int i = paramDownloadChain.getBlockIndex();
    if (l2 != -1L) {
      bool = true;
    } else {
      bool = false;
    } 
    MultiPointOutputStream multiPointOutputStream = paramDownloadChain.getOutputStream();
    long l1 = 0L;
    try {
      while (true) {
        long l = paramDownloadChain.loopFetch();
        if (l == -1L) {
          paramDownloadChain.flushNoCallbackIncreaseBytes();
          return l1;
        } 
        l1 += l;
      } 
    } finally {
      paramDownloadChain.flushNoCallbackIncreaseBytes();
      if (!paramDownloadChain.getCache().isUserCanceled())
        multiPointOutputStream.done(i); 
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\liulishuo\okdownload\core\interceptor\BreakpointInterceptor.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */