package com.liulishuo.okdownload.core.download;

import android.net.ConnectivityManager;
import com.liulishuo.okdownload.DownloadTask;
import com.liulishuo.okdownload.OkDownload;
import com.liulishuo.okdownload.core.Util;
import com.liulishuo.okdownload.core.breakpoint.BlockInfo;
import com.liulishuo.okdownload.core.breakpoint.BreakpointInfo;
import com.liulishuo.okdownload.core.breakpoint.BreakpointStore;
import com.liulishuo.okdownload.core.breakpoint.DownloadStore;
import com.liulishuo.okdownload.core.cause.ResumeFailedCause;
import com.liulishuo.okdownload.core.connection.DownloadConnection;
import com.liulishuo.okdownload.core.exception.NetworkPolicyException;
import com.liulishuo.okdownload.core.exception.ResumeFailedException;
import com.liulishuo.okdownload.core.exception.ServerCanceledException;
import java.io.File;
import java.io.IOException;
import java.net.UnknownHostException;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

public class DownloadStrategy {
  private static final long FOUR_CONNECTION_UPPER_LIMIT = 104857600L;
  
  private static final long ONE_CONNECTION_UPPER_LIMIT = 1048576L;
  
  private static final String TAG = "DownloadStrategy";
  
  private static final long THREE_CONNECTION_UPPER_LIMIT = 52428800L;
  
  private static final Pattern TMP_FILE_NAME_PATTERN = Pattern.compile(".*\\\\|/([^\\\\|/|?]*)\\??");
  
  private static final long TWO_CONNECTION_UPPER_LIMIT = 5242880L;
  
  Boolean isHasAccessNetworkStatePermission = null;
  
  private ConnectivityManager manager = null;
  
  public int determineBlockCount(DownloadTask paramDownloadTask, long paramLong) {
    return (paramDownloadTask.getSetConnectionCount() != null) ? paramDownloadTask.getSetConnectionCount().intValue() : ((paramLong < 1048576L) ? 1 : ((paramLong < 5242880L) ? 2 : ((paramLong < 52428800L) ? 3 : ((paramLong < 104857600L) ? 4 : 5))));
  }
  
  protected String determineFilename(String paramString, DownloadTask paramDownloadTask) throws IOException {
    if (Util.isEmpty(paramString)) {
      String str2 = paramDownloadTask.getUrl();
      Matcher matcher = TMP_FILE_NAME_PATTERN.matcher(str2);
      for (paramString = null; matcher.find(); paramString = matcher.group(1));
      String str1 = paramString;
      if (Util.isEmpty(paramString))
        str1 = Util.md5(str2); 
      if (str1 != null)
        return str1; 
      throw new IOException("Can't find valid filename.");
    } 
    return paramString;
  }
  
  public ResumeFailedCause getPreconditionFailedCause(int paramInt, boolean paramBoolean, BreakpointInfo paramBreakpointInfo, String paramString) {
    String str = paramBreakpointInfo.getEtag();
    return (paramInt == 412) ? ResumeFailedCause.RESPONSE_PRECONDITION_FAILED : ((!Util.isEmpty(str) && !Util.isEmpty(paramString) && !paramString.equals(str)) ? ResumeFailedCause.RESPONSE_ETAG_CHANGED : ((paramInt == 201 && paramBoolean) ? ResumeFailedCause.RESPONSE_CREATED_RANGE_NOT_FROM_0 : ((paramInt == 205 && paramBoolean) ? ResumeFailedCause.RESPONSE_RESET_RANGE_NOT_FROM_0 : null)));
  }
  
  public boolean inspectAnotherSameInfo(DownloadTask paramDownloadTask, BreakpointInfo paramBreakpointInfo, long paramLong) {
    if (!paramDownloadTask.isFilenameFromResponse())
      return false; 
    BreakpointStore breakpointStore = OkDownload.with().breakpointStore();
    BreakpointInfo breakpointInfo = breakpointStore.findAnotherInfoFromCompare(paramDownloadTask, paramBreakpointInfo);
    if (breakpointInfo == null)
      return false; 
    breakpointStore.remove(breakpointInfo.getId());
    if (breakpointInfo.getTotalOffset() <= OkDownload.with().downloadStrategy().reuseIdledSameInfoThresholdBytes())
      return false; 
    if (breakpointInfo.getEtag() != null && !breakpointInfo.getEtag().equals(paramBreakpointInfo.getEtag()))
      return false; 
    if (breakpointInfo.getTotalLength() != paramLong)
      return false; 
    if (breakpointInfo.getFile() == null || !breakpointInfo.getFile().exists())
      return false; 
    paramBreakpointInfo.reuseBlocks(breakpointInfo);
    Util.d("DownloadStrategy", "Reuse another same info: " + paramBreakpointInfo);
    return true;
  }
  
  public void inspectFilenameFromResume(String paramString, DownloadTask paramDownloadTask) {
    if (Util.isEmpty(paramDownloadTask.getFilename()))
      paramDownloadTask.getFilenameHolder().set(paramString); 
  }
  
  public void inspectNetworkAvailable() throws UnknownHostException {
    if (this.isHasAccessNetworkStatePermission == null)
      this.isHasAccessNetworkStatePermission = Boolean.valueOf(Util.checkPermission("android.permission.ACCESS_NETWORK_STATE")); 
    if (!this.isHasAccessNetworkStatePermission.booleanValue())
      return; 
    if (this.manager == null)
      this.manager = (ConnectivityManager)OkDownload.with().context().getSystemService("connectivity"); 
    if (Util.isNetworkAvailable(this.manager))
      return; 
    throw new UnknownHostException("network is not available!");
  }
  
  public void inspectNetworkOnWifi(DownloadTask paramDownloadTask) throws IOException {
    if (this.isHasAccessNetworkStatePermission == null)
      this.isHasAccessNetworkStatePermission = Boolean.valueOf(Util.checkPermission("android.permission.ACCESS_NETWORK_STATE")); 
    if (!paramDownloadTask.isWifiRequired())
      return; 
    if (this.isHasAccessNetworkStatePermission.booleanValue()) {
      if (this.manager == null)
        this.manager = (ConnectivityManager)OkDownload.with().context().getSystemService("connectivity"); 
      if (!Util.isNetworkNotOnWifiType(this.manager))
        return; 
      throw new NetworkPolicyException();
    } 
    throw new IOException("required for access network state but don't have the permission of Manifest.permission.ACCESS_NETWORK_STATE, please declare this permission first on your AndroidManifest, so we can handle the case of downloading required wifi state.");
  }
  
  public boolean isServerCanceled(int paramInt, boolean paramBoolean) {
    return (paramInt != 206 && paramInt != 200) ? true : ((paramInt == 200 && paramBoolean));
  }
  
  public boolean isUseMultiBlock(boolean paramBoolean) {
    if (!OkDownload.with().outputStreamFactory().supportSeek())
      paramBoolean = false; 
    return paramBoolean;
  }
  
  public ResumeAvailableResponseCheck resumeAvailableResponseCheck(DownloadConnection.Connected paramConnected, int paramInt, BreakpointInfo paramBreakpointInfo) {
    return new ResumeAvailableResponseCheck(paramConnected, paramInt, paramBreakpointInfo);
  }
  
  public long reuseIdledSameInfoThresholdBytes() {
    return 10240L;
  }
  
  public void validFilenameFromResponse(String paramString, DownloadTask paramDownloadTask, BreakpointInfo paramBreakpointInfo) throws IOException {
    // Byte code:
    //   0: aload_2
    //   1: invokevirtual getFilename : ()Ljava/lang/String;
    //   4: invokestatic isEmpty : (Ljava/lang/CharSequence;)Z
    //   7: ifeq -> 65
    //   10: aload_0
    //   11: aload_1
    //   12: aload_2
    //   13: invokevirtual determineFilename : (Ljava/lang/String;Lcom/liulishuo/okdownload/DownloadTask;)Ljava/lang/String;
    //   16: astore_1
    //   17: aload_2
    //   18: invokevirtual getFilename : ()Ljava/lang/String;
    //   21: invokestatic isEmpty : (Ljava/lang/CharSequence;)Z
    //   24: ifeq -> 65
    //   27: aload_2
    //   28: monitorenter
    //   29: aload_2
    //   30: invokevirtual getFilename : ()Ljava/lang/String;
    //   33: invokestatic isEmpty : (Ljava/lang/CharSequence;)Z
    //   36: ifeq -> 55
    //   39: aload_2
    //   40: invokevirtual getFilenameHolder : ()Lcom/liulishuo/okdownload/core/download/DownloadStrategy$FilenameHolder;
    //   43: aload_1
    //   44: invokevirtual set : (Ljava/lang/String;)V
    //   47: aload_3
    //   48: invokevirtual getFilenameHolder : ()Lcom/liulishuo/okdownload/core/download/DownloadStrategy$FilenameHolder;
    //   51: aload_1
    //   52: invokevirtual set : (Ljava/lang/String;)V
    //   55: aload_2
    //   56: monitorexit
    //   57: goto -> 65
    //   60: astore_1
    //   61: aload_2
    //   62: monitorexit
    //   63: aload_1
    //   64: athrow
    //   65: return
    // Exception table:
    //   from	to	target	type
    //   29	55	60	finally
    //   55	57	60	finally
    //   61	63	60	finally
  }
  
  public boolean validFilenameFromStore(DownloadTask paramDownloadTask) {
    String str = OkDownload.with().breakpointStore().getResponseFilename(paramDownloadTask.getUrl());
    if (str == null)
      return false; 
    paramDownloadTask.getFilenameHolder().set(str);
    return true;
  }
  
  public void validInfoOnCompleted(DownloadTask paramDownloadTask, DownloadStore paramDownloadStore) {
    BreakpointInfo breakpointInfo2 = paramDownloadStore.getAfterCompleted(paramDownloadTask.getId());
    BreakpointInfo breakpointInfo1 = breakpointInfo2;
    if (breakpointInfo2 == null) {
      long l;
      breakpointInfo1 = new BreakpointInfo(paramDownloadTask.getId(), paramDownloadTask.getUrl(), paramDownloadTask.getParentFile(), paramDownloadTask.getFilename());
      if (Util.isUriContentScheme(paramDownloadTask.getUri())) {
        l = Util.getSizeFromContentUri(paramDownloadTask.getUri());
      } else {
        File file = paramDownloadTask.getFile();
        if (file == null) {
          Util.w("DownloadStrategy", "file is not ready on valid info for task on complete state " + paramDownloadTask);
          l = 0L;
        } else {
          l = file.length();
        } 
      } 
      breakpointInfo1.addBlock(new BlockInfo(0L, l, l));
    } 
    DownloadTask.TaskHideWrapper.setBreakpointInfo(paramDownloadTask, breakpointInfo1);
  }
  
  public static class FilenameHolder {
    private volatile String filename;
    
    private final boolean filenameProvidedByConstruct;
    
    public FilenameHolder() {
      this.filenameProvidedByConstruct = false;
    }
    
    public FilenameHolder(String param1String) {
      this.filename = param1String;
      this.filenameProvidedByConstruct = true;
    }
    
    public boolean equals(Object param1Object) {
      boolean bool1 = super.equals(param1Object);
      boolean bool = true;
      if (bool1)
        return true; 
      if (param1Object instanceof FilenameHolder) {
        if (this.filename == null) {
          if (((FilenameHolder)param1Object).filename != null)
            bool = false; 
          return bool;
        } 
        return this.filename.equals(((FilenameHolder)param1Object).filename);
      } 
      return false;
    }
    
    public String get() {
      return this.filename;
    }
    
    public int hashCode() {
      int i;
      if (this.filename == null) {
        i = 0;
      } else {
        i = this.filename.hashCode();
      } 
      return i;
    }
    
    public boolean isFilenameProvidedByConstruct() {
      return this.filenameProvidedByConstruct;
    }
    
    void set(String param1String) {
      this.filename = param1String;
    }
  }
  
  public static class ResumeAvailableResponseCheck {
    private int blockIndex;
    
    private DownloadConnection.Connected connected;
    
    private BreakpointInfo info;
    
    protected ResumeAvailableResponseCheck(DownloadConnection.Connected param1Connected, int param1Int, BreakpointInfo param1BreakpointInfo) {
      this.connected = param1Connected;
      this.info = param1BreakpointInfo;
      this.blockIndex = param1Int;
    }
    
    public void inspect() throws IOException {
      boolean bool1;
      DownloadStrategy downloadStrategy1;
      BlockInfo blockInfo = this.info.getBlock(this.blockIndex);
      int i = this.connected.getResponseCode();
      String str = this.connected.getResponseHeaderField("Etag");
      DownloadStrategy downloadStrategy2 = OkDownload.with().downloadStrategy();
      long l = blockInfo.getCurrentOffset();
      boolean bool2 = true;
      if (l != 0L) {
        bool1 = true;
      } else {
        bool1 = false;
      } 
      ResumeFailedCause resumeFailedCause = downloadStrategy2.getPreconditionFailedCause(i, bool1, this.info, str);
      if (resumeFailedCause == null) {
        downloadStrategy1 = OkDownload.with().downloadStrategy();
        if (blockInfo.getCurrentOffset() != 0L) {
          bool1 = bool2;
        } else {
          bool1 = false;
        } 
        if (!downloadStrategy1.isServerCanceled(i, bool1))
          return; 
        throw new ServerCanceledException(i, blockInfo.getCurrentOffset());
      } 
      throw new ResumeFailedException(downloadStrategy1);
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\liulishuo\okdownload\core\download\DownloadStrategy.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */