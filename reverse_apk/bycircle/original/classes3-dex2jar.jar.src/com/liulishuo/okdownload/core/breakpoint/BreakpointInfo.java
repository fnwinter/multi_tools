package com.liulishuo.okdownload.core.breakpoint;

import com.liulishuo.okdownload.DownloadTask;
import com.liulishuo.okdownload.core.Util;
import com.liulishuo.okdownload.core.download.DownloadStrategy;
import java.io.File;
import java.util.ArrayList;
import java.util.List;

public class BreakpointInfo {
  private final List<BlockInfo> blockInfoList;
  
  private boolean chunked;
  
  private String etag;
  
  private final DownloadStrategy.FilenameHolder filenameHolder;
  
  final int id;
  
  final File parentFile;
  
  private File targetFile;
  
  private final boolean taskOnlyProvidedParentPath;
  
  private final String url;
  
  public BreakpointInfo(int paramInt, String paramString1, File paramFile, String paramString2) {
    this.id = paramInt;
    this.url = paramString1;
    this.parentFile = paramFile;
    this.blockInfoList = new ArrayList<>();
    if (Util.isEmpty(paramString2)) {
      this.filenameHolder = new DownloadStrategy.FilenameHolder();
      this.taskOnlyProvidedParentPath = true;
    } else {
      this.filenameHolder = new DownloadStrategy.FilenameHolder(paramString2);
      this.taskOnlyProvidedParentPath = false;
      this.targetFile = new File(paramFile, paramString2);
    } 
  }
  
  BreakpointInfo(int paramInt, String paramString1, File paramFile, String paramString2, boolean paramBoolean) {
    this.id = paramInt;
    this.url = paramString1;
    this.parentFile = paramFile;
    this.blockInfoList = new ArrayList<>();
    if (Util.isEmpty(paramString2)) {
      this.filenameHolder = new DownloadStrategy.FilenameHolder();
    } else {
      this.filenameHolder = new DownloadStrategy.FilenameHolder(paramString2);
    } 
    this.taskOnlyProvidedParentPath = paramBoolean;
  }
  
  public void addBlock(BlockInfo paramBlockInfo) {
    this.blockInfoList.add(paramBlockInfo);
  }
  
  public BreakpointInfo copy() {
    BreakpointInfo breakpointInfo = new BreakpointInfo(this.id, this.url, this.parentFile, this.filenameHolder.get(), this.taskOnlyProvidedParentPath);
    breakpointInfo.chunked = this.chunked;
    for (BlockInfo blockInfo : this.blockInfoList)
      breakpointInfo.blockInfoList.add(blockInfo.copy()); 
    return breakpointInfo;
  }
  
  public BreakpointInfo copyWithReplaceId(int paramInt) {
    BreakpointInfo breakpointInfo = new BreakpointInfo(paramInt, this.url, this.parentFile, this.filenameHolder.get(), this.taskOnlyProvidedParentPath);
    breakpointInfo.chunked = this.chunked;
    for (BlockInfo blockInfo : this.blockInfoList)
      breakpointInfo.blockInfoList.add(blockInfo.copy()); 
    return breakpointInfo;
  }
  
  public BreakpointInfo copyWithReplaceIdAndUrl(int paramInt, String paramString) {
    BreakpointInfo breakpointInfo = new BreakpointInfo(paramInt, paramString, this.parentFile, this.filenameHolder.get(), this.taskOnlyProvidedParentPath);
    breakpointInfo.chunked = this.chunked;
    for (BlockInfo blockInfo : this.blockInfoList)
      breakpointInfo.blockInfoList.add(blockInfo.copy()); 
    return breakpointInfo;
  }
  
  public BlockInfo getBlock(int paramInt) {
    return this.blockInfoList.get(paramInt);
  }
  
  public int getBlockCount() {
    return this.blockInfoList.size();
  }
  
  public String getEtag() {
    return this.etag;
  }
  
  public File getFile() {
    String str = this.filenameHolder.get();
    if (str == null)
      return null; 
    if (this.targetFile == null)
      this.targetFile = new File(this.parentFile, str); 
    return this.targetFile;
  }
  
  public String getFilename() {
    return this.filenameHolder.get();
  }
  
  public DownloadStrategy.FilenameHolder getFilenameHolder() {
    return this.filenameHolder;
  }
  
  public int getId() {
    return this.id;
  }
  
  public long getTotalLength() {
    if (isChunked())
      return getTotalOffset(); 
    Object[] arrayOfObject = this.blockInfoList.toArray();
    long l1 = 0L;
    long l2 = l1;
    if (arrayOfObject != null) {
      int i = arrayOfObject.length;
      byte b = 0;
      while (true) {
        l2 = l1;
        if (b < i) {
          Object object = arrayOfObject[b];
          l2 = l1;
          if (object instanceof BlockInfo)
            l2 = l1 + ((BlockInfo)object).getContentLength(); 
          b++;
          l1 = l2;
          continue;
        } 
        break;
      } 
    } 
    return l2;
  }
  
  public long getTotalOffset() {
    Object[] arrayOfObject = this.blockInfoList.toArray();
    long l1 = 0L;
    long l2 = l1;
    if (arrayOfObject != null) {
      int i = arrayOfObject.length;
      byte b = 0;
      while (true) {
        l2 = l1;
        if (b < i) {
          Object object = arrayOfObject[b];
          l2 = l1;
          if (object instanceof BlockInfo)
            l2 = l1 + ((BlockInfo)object).getCurrentOffset(); 
          b++;
          l1 = l2;
          continue;
        } 
        break;
      } 
    } 
    return l2;
  }
  
  public String getUrl() {
    return this.url;
  }
  
  public boolean isChunked() {
    return this.chunked;
  }
  
  public boolean isLastBlock(int paramInt) {
    int i = this.blockInfoList.size();
    boolean bool = true;
    if (paramInt != i - 1)
      bool = false; 
    return bool;
  }
  
  public boolean isSameFrom(DownloadTask paramDownloadTask) {
    null = this.parentFile.equals(paramDownloadTask.getParentFile());
    boolean bool = false;
    if (!null)
      return false; 
    if (!this.url.equals(paramDownloadTask.getUrl()))
      return false; 
    String str = paramDownloadTask.getFilename();
    if (str != null && str.equals(this.filenameHolder.get()))
      return true; 
    null = bool;
    if (this.taskOnlyProvidedParentPath) {
      if (!paramDownloadTask.isFilenameFromResponse())
        return false; 
      if (str != null) {
        null = bool;
        return str.equals(this.filenameHolder.get()) ? true : null;
      } 
    } else {
      return null;
    } 
    return true;
  }
  
  public boolean isSingleBlock() {
    int i = this.blockInfoList.size();
    boolean bool = true;
    if (i != 1)
      bool = false; 
    return bool;
  }
  
  boolean isTaskOnlyProvidedParentPath() {
    return this.taskOnlyProvidedParentPath;
  }
  
  public void resetBlockInfos() {
    this.blockInfoList.clear();
  }
  
  public void resetInfo() {
    this.blockInfoList.clear();
    this.etag = null;
  }
  
  public void reuseBlocks(BreakpointInfo paramBreakpointInfo) {
    this.blockInfoList.clear();
    this.blockInfoList.addAll(paramBreakpointInfo.blockInfoList);
  }
  
  public void setChunked(boolean paramBoolean) {
    this.chunked = paramBoolean;
  }
  
  public void setEtag(String paramString) {
    this.etag = paramString;
  }
  
  public String toString() {
    return "id[" + this.id + "] url[" + this.url + "] etag[" + this.etag + "] taskOnlyProvidedParentPath[" + this.taskOnlyProvidedParentPath + "] parent path[" + this.parentFile + "] filename[" + this.filenameHolder.get() + "] block(s):" + this.blockInfoList.toString();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\liulishuo\okdownload\core\breakpoint\BreakpointInfo.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */