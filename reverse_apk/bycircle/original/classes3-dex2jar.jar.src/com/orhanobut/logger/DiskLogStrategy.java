package com.orhanobut.logger;

import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import java.io.File;
import java.io.FileWriter;
import java.io.IOException;

public class DiskLogStrategy implements LogStrategy {
  private final Handler handler;
  
  public DiskLogStrategy(Handler paramHandler) {
    this.handler = paramHandler;
  }
  
  public void log(int paramInt, String paramString1, String paramString2) {
    Handler handler = this.handler;
    handler.sendMessage(handler.obtainMessage(paramInt, paramString2));
  }
  
  static class WriteHandler extends Handler {
    private final String folder;
    
    private final int maxFileSize;
    
    WriteHandler(Looper param1Looper, String param1String, int param1Int) {
      super(param1Looper);
      this.folder = param1String;
      this.maxFileSize = param1Int;
    }
    
    private File getLogFile(String param1String1, String param1String2) {
      File file3 = new File(param1String1);
      if (!file3.exists())
        file3.mkdirs(); 
      byte b = 0;
      File file1 = new File(file3, String.format("%s_%s.csv", new Object[] { param1String2, Integer.valueOf(0) }));
      File file2 = null;
      while (file1.exists()) {
        b++;
        File file = new File(file3, String.format("%s_%s.csv", new Object[] { param1String2, Integer.valueOf(b) }));
        file2 = file1;
        file1 = file;
      } 
      return (file2 != null) ? ((file2.length() >= this.maxFileSize) ? file1 : file2) : file1;
    }
    
    private void writeLog(FileWriter param1FileWriter, String param1String) throws IOException {
      param1FileWriter.append(param1String);
    }
    
    public void handleMessage(Message param1Message) {
      String str = (String)param1Message.obj;
      File file = getLogFile(this.folder, "logs");
      param1Message = null;
      try {
        FileWriter fileWriter = new FileWriter();
        this(file, true);
        try {
          writeLog(fileWriter, str);
          fileWriter.flush();
          fileWriter.close();
        } catch (IOException iOException1) {
          FileWriter fileWriter1 = fileWriter;
          if (fileWriter1 != null)
            try {
              fileWriter1.flush();
              fileWriter1.close();
            } catch (IOException iOException) {} 
        } 
      } catch (IOException iOException1) {}
      if (iOException != null)
        try {
          iOException.flush();
          iOException.close();
        } catch (IOException iOException1) {} 
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\orhanobut\logger\DiskLogStrategy.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */