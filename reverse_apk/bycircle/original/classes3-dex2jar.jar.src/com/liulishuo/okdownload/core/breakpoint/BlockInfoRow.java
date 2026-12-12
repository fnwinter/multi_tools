package com.liulishuo.okdownload.core.breakpoint;

import android.database.Cursor;

public class BlockInfoRow {
  private final int breakpointId;
  
  private final long contentLength;
  
  private final long currentOffset;
  
  private final long startOffset;
  
  public BlockInfoRow(Cursor paramCursor) {
    this.breakpointId = paramCursor.getInt(paramCursor.getColumnIndex("breakpoint_id"));
    this.startOffset = paramCursor.getInt(paramCursor.getColumnIndex("start_offset"));
    this.contentLength = paramCursor.getInt(paramCursor.getColumnIndex("content_length"));
    this.currentOffset = paramCursor.getInt(paramCursor.getColumnIndex("current_offset"));
  }
  
  public int getBreakpointId() {
    return this.breakpointId;
  }
  
  public long getContentLength() {
    return this.contentLength;
  }
  
  public long getCurrentOffset() {
    return this.currentOffset;
  }
  
  public long getStartOffset() {
    return this.startOffset;
  }
  
  public BlockInfo toInfo() {
    return new BlockInfo(this.startOffset, this.contentLength, this.currentOffset);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\liulishuo\okdownload\core\breakpoint\BlockInfoRow.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */