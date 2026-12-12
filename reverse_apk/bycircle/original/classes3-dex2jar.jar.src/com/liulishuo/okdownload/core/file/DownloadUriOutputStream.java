package com.liulishuo.okdownload.core.file;

import android.content.Context;
import android.net.Uri;
import android.os.ParcelFileDescriptor;
import android.system.ErrnoException;
import android.system.Os;
import java.io.BufferedOutputStream;
import java.io.File;
import java.io.FileNotFoundException;
import java.io.FileOutputStream;
import java.io.IOException;
import java.nio.channels.FileChannel;

public class DownloadUriOutputStream implements DownloadOutputStream {
  private final FileChannel channel;
  
  final FileOutputStream fos;
  
  final BufferedOutputStream out;
  
  final ParcelFileDescriptor pdf;
  
  public DownloadUriOutputStream(Context paramContext, Uri paramUri, int paramInt) throws FileNotFoundException {
    ParcelFileDescriptor parcelFileDescriptor = paramContext.getContentResolver().openFileDescriptor(paramUri, "rw");
    if (parcelFileDescriptor != null) {
      this.pdf = parcelFileDescriptor;
      FileOutputStream fileOutputStream = new FileOutputStream(parcelFileDescriptor.getFileDescriptor());
      this.fos = fileOutputStream;
      this.channel = fileOutputStream.getChannel();
      this.out = new BufferedOutputStream(fileOutputStream, paramInt);
      return;
    } 
    throw new FileNotFoundException("result of " + paramUri + " is null!");
  }
  
  DownloadUriOutputStream(FileChannel paramFileChannel, ParcelFileDescriptor paramParcelFileDescriptor, FileOutputStream paramFileOutputStream, BufferedOutputStream paramBufferedOutputStream) {
    this.channel = paramFileChannel;
    this.pdf = paramParcelFileDescriptor;
    this.fos = paramFileOutputStream;
    this.out = paramBufferedOutputStream;
  }
  
  public void close() throws IOException {
    this.out.close();
    this.fos.close();
    this.pdf.close();
  }
  
  public void flushAndSync() throws IOException {
    this.out.flush();
    this.pdf.getFileDescriptor().sync();
  }
  
  public void seek(long paramLong) throws IOException {
    this.channel.position(paramLong);
  }
  
  public void setLength(long paramLong) {
    try {
      Os.posix_fallocate(this.pdf.getFileDescriptor(), 0L, paramLong);
    } finally {
      ErrnoException errnoException;
      Exception exception = null;
    } 
  }
  
  public void write(byte[] paramArrayOfbyte, int paramInt1, int paramInt2) throws IOException {
    this.out.write(paramArrayOfbyte, paramInt1, paramInt2);
  }
  
  public static class Factory implements DownloadOutputStream.Factory {
    public DownloadOutputStream create(Context param1Context, Uri param1Uri, int param1Int) throws FileNotFoundException {
      return new DownloadUriOutputStream(param1Context, param1Uri, param1Int);
    }
    
    public DownloadOutputStream create(Context param1Context, File param1File, int param1Int) throws FileNotFoundException {
      return new DownloadUriOutputStream(param1Context, Uri.fromFile(param1File), param1Int);
    }
    
    public boolean supportSeek() {
      return true;
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\liulishuo\okdownload\core\file\DownloadUriOutputStream.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */