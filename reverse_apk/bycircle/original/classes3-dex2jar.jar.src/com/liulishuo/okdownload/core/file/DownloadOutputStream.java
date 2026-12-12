package com.liulishuo.okdownload.core.file;

import android.content.Context;
import android.net.Uri;
import java.io.File;
import java.io.FileNotFoundException;
import java.io.IOException;

public interface DownloadOutputStream {
  void close() throws IOException;
  
  void flushAndSync() throws IOException;
  
  void seek(long paramLong) throws IOException;
  
  void setLength(long paramLong) throws IOException;
  
  void write(byte[] paramArrayOfbyte, int paramInt1, int paramInt2) throws IOException;
  
  public static interface Factory {
    DownloadOutputStream create(Context param1Context, Uri param1Uri, int param1Int) throws FileNotFoundException;
    
    DownloadOutputStream create(Context param1Context, File param1File, int param1Int) throws FileNotFoundException;
    
    boolean supportSeek();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\liulishuo\okdownload\core\file\DownloadOutputStream.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */