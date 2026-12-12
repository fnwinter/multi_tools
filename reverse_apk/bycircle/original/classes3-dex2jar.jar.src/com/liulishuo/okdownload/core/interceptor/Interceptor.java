package com.liulishuo.okdownload.core.interceptor;

import com.liulishuo.okdownload.core.connection.DownloadConnection;
import com.liulishuo.okdownload.core.download.DownloadChain;
import java.io.IOException;

public interface Interceptor {
  public static interface Connect {
    DownloadConnection.Connected interceptConnect(DownloadChain param1DownloadChain) throws IOException;
  }
  
  public static interface Fetch {
    long interceptFetch(DownloadChain param1DownloadChain) throws IOException;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\liulishuo\okdownload\core\interceptor\Interceptor.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */