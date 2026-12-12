package com.tencent.mmkv;

public final class NativeBuffer {
  public long pointer;
  
  public int size;
  
  public NativeBuffer(long paramLong, int paramInt) {
    this.pointer = paramLong;
    this.size = paramInt;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\tencent\mmkv\NativeBuffer.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */