package com.baidu.bbalbscesium.k.b;

import java.nio.ByteBuffer;

final class a {
  static void a(ByteBuffer paramByteBuffer1, ByteBuffer paramByteBuffer2, ByteBuffer paramByteBuffer3, int paramInt) {
    if (paramInt >= 0 && paramByteBuffer2.remaining() >= paramInt && paramByteBuffer3.remaining() >= paramInt && paramByteBuffer1.remaining() >= paramInt) {
      for (byte b = 0; b < paramInt; b++)
        paramByteBuffer1.put((byte)(paramByteBuffer2.get() ^ paramByteBuffer3.get())); 
      return;
    } 
    throw new IllegalArgumentException("That combination of buffers, offsets and length to xor result in out-of-bond accesses.");
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\bbalbscesium\k\b\a.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */