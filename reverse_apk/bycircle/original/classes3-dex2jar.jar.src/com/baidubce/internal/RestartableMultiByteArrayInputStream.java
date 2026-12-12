package com.baidubce.internal;

import com.baidubce.util.CheckUtils;
import java.io.IOException;
import java.util.Iterator;
import java.util.List;

public class RestartableMultiByteArrayInputStream extends RestartableInputStream {
  private int blockSize;
  
  private List<byte[]> byteArrayList;
  
  private long length;
  
  private long pos;
  
  public RestartableMultiByteArrayInputStream(List<byte[]> paramList, long paramLong) {
    long l = 0L;
    this.pos = 0L;
    CheckUtils.isNotNull(paramList, "byteArrayList should not be null.");
    CheckUtils.checkArgument(paramList.isEmpty() ^ true, "byteArrayList should not be empty.");
    Iterator<byte> iterator = paramList.iterator();
    while (true) {
      boolean bool1 = iterator.hasNext();
      boolean bool = false;
      if (bool1) {
        byte[] arrayOfByte = (byte[])iterator.next();
        CheckUtils.isNotNull(arrayOfByte, "byteArrayList should not contain null element.");
        if (arrayOfByte.length > 0)
          bool = true; 
        CheckUtils.checkArgument(bool, "byteArrayList should not contain empty byte array.");
        l += arrayOfByte.length;
        continue;
      } 
      if (l >= paramLong) {
        bool = true;
      } else {
        bool = false;
      } 
      CheckUtils.checkArgument(bool, "The specified length(%s) is greater than the total length(%s) of elements in byteArrayList.", new Object[] { Long.valueOf(paramLong), Long.valueOf(l) });
      this.blockSize = ((byte[])paramList.get(0)).length;
      for (byte b = 1; b < paramList.size() - 1; b++) {
        int i = ((byte[])paramList.get(b)).length;
        int j = this.blockSize;
        if (i == j) {
          bool = true;
        } else {
          bool = false;
        } 
        CheckUtils.checkArgument(bool, "All elements in byteArrayList except the last one should have the same length. The first element's length is %s but the %sth element's length is %s.", new Object[] { Integer.valueOf(j), Integer.valueOf(b), Integer.valueOf(i) });
      } 
      this.byteArrayList = paramList;
      this.length = paramLong;
      return;
    } 
  }
  
  public int read() {
    long l = this.pos;
    if (l == this.length)
      return -1; 
    int j = this.blockSize;
    int i = (int)(l / j);
    j = (int)(l % j);
    this.pos = l + 1L;
    return ((byte[])this.byteArrayList.get(i))[j] & 0xFF;
  }
  
  public int read(byte[] paramArrayOfbyte, int paramInt1, int paramInt2) throws IOException {
    CheckUtils.isNotNull(paramArrayOfbyte, "b should not be null.");
    if (paramInt1 >= 0 && paramInt2 >= 0 && paramInt2 <= paramArrayOfbyte.length - paramInt1) {
      if (this.pos == this.length)
        return -1; 
      int i = 0;
      while (paramInt2 > 0) {
        long l = this.pos;
        if (l < this.length) {
          int k = this.blockSize;
          int j = (int)(l / k);
          int m = (int)(l % k);
          byte[] arrayOfByte = this.byteArrayList.get(j);
          k = arrayOfByte.length - m;
          j = k;
          if (k > paramInt2)
            j = paramInt2; 
          System.arraycopy(arrayOfByte, m, paramArrayOfbyte, paramInt1, j);
          this.pos += j;
          paramInt1 += j;
          paramInt2 -= j;
          i += j;
        } 
      } 
      return i;
    } 
    throw new IndexOutOfBoundsException();
  }
  
  public void restart() {
    this.pos = 0L;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidubce\internal\RestartableMultiByteArrayInputStream.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */