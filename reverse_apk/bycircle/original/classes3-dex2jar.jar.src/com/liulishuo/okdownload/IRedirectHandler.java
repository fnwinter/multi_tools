package com.liulishuo.okdownload;

import com.liulishuo.okdownload.core.connection.DownloadConnection;
import java.io.IOException;
import java.util.List;
import java.util.Map;

public interface IRedirectHandler {
  String getRedirectLocation();
  
  void handleRedirect(DownloadConnection paramDownloadConnection, DownloadConnection.Connected paramConnected, Map<String, List<String>> paramMap) throws IOException;
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\liulishuo\okdownload\IRedirectHandler.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */