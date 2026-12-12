package com.liulishuo.okdownload.core.breakpoint;

import java.util.concurrent.atomic.AtomicLong;

public class BlockInfo {
  private final long contentLength;
  
  private final AtomicLong currentOffset;
  
  private final long startOffset;
  
  public BlockInfo(long paramLong1, long paramLong2) {
    this(paramLong1, paramLong2, 0L);
  }
  
  public BlockInfo(long paramLong1, long paramLong2, long paramLong3) {
    if (paramLong1 >= 0L && (paramLong2 >= 0L || paramLong2 == -1L) && paramLong3 >= 0L) {
      this.startOffset = paramLong1;
      this.contentLength = paramLong2;
      this.currentOffset = new AtomicLong(paramLong3);
      return;
    } 
    throw new IllegalArgumentException();
  }
  
  public BlockInfo copy() {
    return new BlockInfo(this.startOffset, this.contentLength, this.currentOffset.get());
  }
  
  public long getContentLength() {
    return this.contentLength;
  }
  
  public long getCurrentOffset() {
    return this.currentOffset.get();
  }
  
  public long getRangeLeft() {
    return this.startOffset + this.currentOffset.get();
  }
  
  public long getRangeRight() {
    return this.startOffset + this.contentLength - 1L;
  }
  
  public long getStartOffset() {
    return this.startOffset;
  }
  
  public void increaseCurrentOffset(long paramLong) {
    this.currentOffset.addAndGet(paramLong);
  }
  
  public void resetBlock() {
    this.currentOffset.set(0L);
  }
  
  public String toString() {
    return "[" + this.startOffset + ", " + getRangeRight() + ")-current:" + this.currentOffset;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\liulishuo\okdownload\core\breakpoint\BlockInfo.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */