package com.liulishuo.okdownload.core.download;

import com.liulishuo.okdownload.DownloadListener;
import com.liulishuo.okdownload.DownloadTask;
import com.liulishuo.okdownload.OkDownload;
import com.liulishuo.okdownload.core.Util;
import com.liulishuo.okdownload.core.breakpoint.BreakpointInfo;
import com.liulishuo.okdownload.core.connection.DownloadConnection;
import com.liulishuo.okdownload.core.exception.DownloadSecurityException;
import java.io.IOException;
import java.util.HashMap;
import java.util.Map;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

public class ConnectTrial {
  private static final Pattern CONTENT_DISPOSITION_NON_QUOTED_PATTERN;
  
  private static final Pattern CONTENT_DISPOSITION_QUOTED_PATTERN = Pattern.compile("attachment;\\s*filename\\s*=\\s*\"([^\"]*)\"");
  
  private static final String TAG = "ConnectTrial";
  
  private boolean acceptRange;
  
  private final BreakpointInfo info;
  
  private long instanceLength;
  
  private int responseCode;
  
  private String responseEtag;
  
  private String responseFilename;
  
  private final DownloadTask task;
  
  static {
    CONTENT_DISPOSITION_NON_QUOTED_PATTERN = Pattern.compile("attachment;\\s*filename\\s*=\\s*(.*)");
  }
  
  public ConnectTrial(DownloadTask paramDownloadTask, BreakpointInfo paramBreakpointInfo) {
    this.task = paramDownloadTask;
    this.info = paramBreakpointInfo;
  }
  
  private static String findEtag(DownloadConnection.Connected paramConnected) {
    return paramConnected.getResponseHeaderField("Etag");
  }
  
  private static String findFilename(DownloadConnection.Connected paramConnected) throws IOException {
    return parseContentDisposition(paramConnected.getResponseHeaderField("Content-Disposition"));
  }
  
  private static long findInstanceLength(DownloadConnection.Connected paramConnected) {
    long l = parseContentRangeFoInstanceLength(paramConnected.getResponseHeaderField("Content-Range"));
    if (l != -1L)
      return l; 
    if (!parseTransferEncoding(paramConnected.getResponseHeaderField("Transfer-Encoding")))
      Util.w("ConnectTrial", "Transfer-Encoding isn't chunked but there is no valid instance length found either!"); 
    return -1L;
  }
  
  private static boolean isAcceptRange(DownloadConnection.Connected paramConnected) throws IOException {
    return (paramConnected.getResponseCode() == 206) ? true : "bytes".equals(paramConnected.getResponseHeaderField("Accept-Ranges"));
  }
  
  private static String parseContentDisposition(String paramString) throws IOException {
    if (paramString == null)
      return null; 
    try {
      Matcher matcher1;
      Matcher matcher2 = CONTENT_DISPOSITION_QUOTED_PATTERN.matcher(paramString);
      if (matcher2.find()) {
        paramString = matcher2.group(1);
      } else {
        matcher1 = CONTENT_DISPOSITION_NON_QUOTED_PATTERN.matcher(paramString);
        if (matcher1.find()) {
          String str = matcher1.group(1);
        } else {
          matcher1 = null;
        } 
      } 
      if (matcher1 == null || !matcher1.contains("../"))
        return (String)matcher1; 
      DownloadSecurityException downloadSecurityException = new DownloadSecurityException();
      StringBuilder stringBuilder = new StringBuilder();
      this("The filename [");
      this(stringBuilder.append((String)matcher1).append("] from the response is not allowable, because it contains '../', which can raise the directory traversal vulnerability").toString());
      throw downloadSecurityException;
    } catch (IllegalStateException illegalStateException) {
      return null;
    } 
  }
  
  private static long parseContentRangeFoInstanceLength(String paramString) {
    if (paramString == null)
      return -1L; 
    String[] arrayOfString = paramString.split("/");
    if (arrayOfString.length >= 2)
      try {
        return Long.parseLong(arrayOfString[1]);
      } catch (NumberFormatException numberFormatException) {
        Util.w("ConnectTrial", "parse instance length failed with " + paramString);
      }  
    return -1L;
  }
  
  private static boolean parseTransferEncoding(String paramString) {
    boolean bool;
    if (paramString != null && paramString.equals("chunked")) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public void executeTrial() throws IOException {
    OkDownload.with().downloadStrategy().inspectNetworkOnWifi(this.task);
    OkDownload.with().downloadStrategy().inspectNetworkAvailable();
    DownloadConnection downloadConnection = OkDownload.with().connectionFactory().create(this.task.getUrl());
    try {
      if (!Util.isEmpty(this.info.getEtag()))
        downloadConnection.addHeader("If-Match", this.info.getEtag()); 
      downloadConnection.addHeader("Range", "bytes=0-0");
      Map map = this.task.getHeaderMapFields();
      if (map != null)
        Util.addUserRequestHeaderField(map, downloadConnection); 
      DownloadListener downloadListener = OkDownload.with().callbackDispatcher().dispatch();
      map = downloadConnection.getRequestProperties();
      downloadListener.connectTrialStart(this.task, map);
      DownloadConnection.Connected connected = downloadConnection.execute();
      this.task.setRedirectLocation(connected.getRedirectLocation());
      StringBuilder stringBuilder = new StringBuilder();
      this("task[");
      Util.d("ConnectTrial", stringBuilder.append(this.task.getId()).append("] redirect location: ").append(this.task.getRedirectLocation()).toString());
      this.responseCode = connected.getResponseCode();
      this.acceptRange = isAcceptRange(connected);
      this.instanceLength = findInstanceLength(connected);
      this.responseEtag = findEtag(connected);
      this.responseFilename = findFilename(connected);
      Map<Object, Object> map2 = connected.getResponseHeaderFields();
      Map<Object, Object> map1 = map2;
      if (map2 == null) {
        map1 = new HashMap<>();
        super();
      } 
      downloadListener.connectTrialEnd(this.task, this.responseCode, map1);
      boolean bool = isNeedTrialHeadMethodForInstanceLength(this.instanceLength, connected);
      downloadConnection.release();
      return;
    } finally {
      downloadConnection.release();
    } 
  }
  
  public long getInstanceLength() {
    return this.instanceLength;
  }
  
  public int getResponseCode() {
    return this.responseCode;
  }
  
  public String getResponseEtag() {
    return this.responseEtag;
  }
  
  public String getResponseFilename() {
    return this.responseFilename;
  }
  
  public boolean isAcceptRange() {
    return this.acceptRange;
  }
  
  public boolean isChunked() {
    boolean bool;
    if (this.instanceLength == -1L) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public boolean isEtagOverdue() {
    boolean bool;
    if (this.info.getEtag() != null && !this.info.getEtag().equals(this.responseEtag)) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  boolean isNeedTrialHeadMethodForInstanceLength(long paramLong, DownloadConnection.Connected paramConnected) {
    if (paramLong != -1L)
      return false; 
    String str2 = paramConnected.getResponseHeaderField("Content-Range");
    if (str2 != null && str2.length() > 0)
      return false; 
    if (parseTransferEncoding(paramConnected.getResponseHeaderField("Transfer-Encoding")))
      return false; 
    String str1 = paramConnected.getResponseHeaderField("Content-Length");
    return !(str1 == null || str1.length() <= 0);
  }
  
  void trialHeadMethodForInstanceLength() throws IOException {
    DownloadConnection downloadConnection = OkDownload.with().connectionFactory().create(this.task.getUrl());
    null = OkDownload.with().callbackDispatcher().dispatch();
    try {
      downloadConnection.setRequestMethod("HEAD");
      Map map = this.task.getHeaderMapFields();
      if (map != null)
        Util.addUserRequestHeaderField(map, downloadConnection); 
      null.connectTrialStart(this.task, downloadConnection.getRequestProperties());
      DownloadConnection.Connected connected = downloadConnection.execute();
      null.connectTrialEnd(this.task, connected.getResponseCode(), connected.getResponseHeaderFields());
      this.instanceLength = Util.parseContentLength(connected.getResponseHeaderField("Content-Length"));
      return;
    } finally {
      downloadConnection.release();
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\liulishuo\okdownload\core\download\ConnectTrial.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */