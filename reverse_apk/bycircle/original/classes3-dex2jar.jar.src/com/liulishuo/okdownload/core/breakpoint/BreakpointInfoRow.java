package com.liulishuo.okdownload.core.breakpoint;

import android.database.Cursor;
import java.io.File;

public class BreakpointInfoRow {
  private final boolean chunked;
  
  private final String etag;
  
  private final String filename;
  
  private final int id;
  
  private final String parentPath;
  
  private final boolean taskOnlyProvidedParentPath;
  
  private final String url;
  
  public BreakpointInfoRow(Cursor paramCursor) {
    this.id = paramCursor.getInt(paramCursor.getColumnIndex("id"));
    this.url = paramCursor.getString(paramCursor.getColumnIndex("url"));
    this.etag = paramCursor.getString(paramCursor.getColumnIndex("etag"));
    this.parentPath = paramCursor.getString(paramCursor.getColumnIndex("parent_path"));
    this.filename = paramCursor.getString(paramCursor.getColumnIndex("filename"));
    int i = paramCursor.getInt(paramCursor.getColumnIndex("task_only_parent_path"));
    boolean bool2 = false;
    if (i == 1) {
      bool1 = true;
    } else {
      bool1 = false;
    } 
    this.taskOnlyProvidedParentPath = bool1;
    boolean bool1 = bool2;
    if (paramCursor.getInt(paramCursor.getColumnIndex("chunked")) == 1)
      bool1 = true; 
    this.chunked = bool1;
  }
  
  public String getEtag() {
    return this.etag;
  }
  
  public String getFilename() {
    return this.filename;
  }
  
  public int getId() {
    return this.id;
  }
  
  public String getParentPath() {
    return this.parentPath;
  }
  
  public String getUrl() {
    return this.url;
  }
  
  public boolean isChunked() {
    return this.chunked;
  }
  
  public boolean isTaskOnlyProvidedParentPath() {
    return this.taskOnlyProvidedParentPath;
  }
  
  public BreakpointInfo toInfo() {
    BreakpointInfo breakpointInfo = new BreakpointInfo(this.id, this.url, new File(this.parentPath), this.filename, this.taskOnlyProvidedParentPath);
    breakpointInfo.setEtag(this.etag);
    breakpointInfo.setChunked(this.chunked);
    return breakpointInfo;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\liulishuo\okdownload\core\breakpoint\BreakpointInfoRow.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */