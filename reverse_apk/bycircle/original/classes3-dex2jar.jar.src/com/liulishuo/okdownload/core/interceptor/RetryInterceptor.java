package com.liulishuo.okdownload.core.interceptor;

import com.liulishuo.okdownload.core.connection.DownloadConnection;
import com.liulishuo.okdownload.core.download.DownloadCache;
import com.liulishuo.okdownload.core.download.DownloadChain;
import com.liulishuo.okdownload.core.exception.InterruptException;
import java.io.IOException;

public class RetryInterceptor implements Interceptor.Connect, Interceptor.Fetch {
  public DownloadConnection.Connected interceptConnect(DownloadChain paramDownloadChain) throws IOException {
    DownloadCache downloadCache = paramDownloadChain.getCache();
    while (true) {
      try {
        if (!downloadCache.isInterrupt())
          return paramDownloadChain.processConnect(); 
        throw InterruptException.SIGNAL;
      } catch (IOException iOException) {
        if (iOException instanceof com.liulishuo.okdownload.core.exception.RetryException) {
          paramDownloadChain.resetConnectForRetry();
          continue;
        } 
        paramDownloadChain.getCache().catchException(iOException);
        paramDownloadChain.getOutputStream().catchBlockConnectException(paramDownloadChain.getBlockIndex());
        throw iOException;
      } 
    } 
  }
  
  public long interceptFetch(DownloadChain paramDownloadChain) throws IOException {
    try {
      return paramDownloadChain.processFetch();
    } catch (IOException iOException) {
      paramDownloadChain.getCache().catchException(iOException);
      throw iOException;
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\liulishuo\okdownload\core\interceptor\RetryInterceptor.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */