package com.liulishuo.okdownload.core.interceptor.connect;

import com.liulishuo.okdownload.DownloadTask;
import com.liulishuo.okdownload.OkDownload;
import com.liulishuo.okdownload.core.Util;
import com.liulishuo.okdownload.core.breakpoint.BlockInfo;
import com.liulishuo.okdownload.core.breakpoint.BreakpointInfo;
import com.liulishuo.okdownload.core.connection.DownloadConnection;
import com.liulishuo.okdownload.core.download.DownloadChain;
import com.liulishuo.okdownload.core.exception.InterruptException;
import com.liulishuo.okdownload.core.interceptor.Interceptor;
import java.io.IOException;
import java.util.HashMap;
import java.util.Map;

public class HeaderInterceptor implements Interceptor.Connect {
  private static final String TAG = "HeaderInterceptor";
  
  public DownloadConnection.Connected interceptConnect(DownloadChain paramDownloadChain) throws IOException {
    BreakpointInfo breakpointInfo = paramDownloadChain.getInfo();
    DownloadConnection downloadConnection = paramDownloadChain.getConnectionOrCreate();
    DownloadTask downloadTask = paramDownloadChain.getTask();
    Map map = downloadTask.getHeaderMapFields();
    if (map != null)
      Util.addUserRequestHeaderField(map, downloadConnection); 
    if (map == null || !map.containsKey("User-Agent"))
      Util.addDefaultUserAgent(downloadConnection); 
    int i = paramDownloadChain.getBlockIndex();
    BlockInfo blockInfo = breakpointInfo.getBlock(i);
    if (blockInfo != null) {
      String str = "bytes=" + blockInfo.getRangeLeft() + "-";
      downloadConnection.addHeader("Range", str + blockInfo.getRangeRight());
      Util.d("HeaderInterceptor", "AssembleHeaderRange (" + downloadTask.getId() + ") block(" + i + ") downloadFrom(" + blockInfo.getRangeLeft() + ") currentOffset(" + blockInfo.getCurrentOffset() + ")");
      str = breakpointInfo.getEtag();
      if (!Util.isEmpty(str))
        downloadConnection.addHeader("If-Match", str); 
      if (!paramDownloadChain.getCache().isInterrupt()) {
        OkDownload.with().callbackDispatcher().dispatch().connectStart(downloadTask, i, downloadConnection.getRequestProperties());
        DownloadConnection.Connected connected = paramDownloadChain.processConnect();
        if (!paramDownloadChain.getCache().isInterrupt()) {
          Map<Object, Object> map2 = connected.getResponseHeaderFields();
          Map<Object, Object> map1 = map2;
          if (map2 == null)
            map1 = new HashMap<>(); 
          OkDownload.with().callbackDispatcher().dispatch().connectEnd(downloadTask, i, connected.getResponseCode(), map1);
          OkDownload.with().downloadStrategy().resumeAvailableResponseCheck(connected, i, breakpointInfo).inspect();
          String str1 = connected.getResponseHeaderField("Content-Length");
          if (str1 == null || str1.length() == 0) {
            long l1 = Util.parseContentLengthFromContentRange(connected.getResponseHeaderField("Content-Range"));
            paramDownloadChain.setResponseContentLength(l1);
            return connected;
          } 
          long l = Util.parseContentLength(str1);
          paramDownloadChain.setResponseContentLength(l);
          return connected;
        } 
        throw InterruptException.SIGNAL;
      } 
      throw InterruptException.SIGNAL;
    } 
    throw new IOException("No block-info found on " + i);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\liulishuo\okdownload\core\interceptor\connect\HeaderInterceptor.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */