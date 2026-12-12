package com.liulishuo.okdownload.core.interceptor.connect;

import com.liulishuo.okdownload.OkDownload;
import com.liulishuo.okdownload.core.connection.DownloadConnection;
import com.liulishuo.okdownload.core.download.DownloadChain;
import com.liulishuo.okdownload.core.interceptor.Interceptor;
import java.io.IOException;

public class CallServerInterceptor implements Interceptor.Connect {
  public DownloadConnection.Connected interceptConnect(DownloadChain paramDownloadChain) throws IOException {
    OkDownload.with().downloadStrategy().inspectNetworkOnWifi(paramDownloadChain.getTask());
    OkDownload.with().downloadStrategy().inspectNetworkAvailable();
    return paramDownloadChain.getConnectionOrCreate().execute();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\liulishuo\okdownload\core\interceptor\connect\CallServerInterceptor.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */