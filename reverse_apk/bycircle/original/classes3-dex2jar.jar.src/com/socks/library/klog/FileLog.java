package com.socks.library.klog;

import android.util.Log;
import java.io.File;
import java.io.FileNotFoundException;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.OutputStreamWriter;
import java.io.UnsupportedEncodingException;
import java.util.Random;

public class FileLog {
  private static final String FILE_FORMAT = ".log";
  
  private static final String FILE_PREFIX = "KLog_";
  
  private static String getFileName() {
    Random random = new Random();
    return "KLog_" + Long.toString(System.currentTimeMillis() + random.nextInt(10000)).substring(4) + ".log";
  }
  
  public static void printFile(String paramString1, File paramFile, String paramString2, String paramString3, String paramString4) {
    String str = paramString2;
    if (paramString2 == null)
      str = getFileName(); 
    if (save(paramFile, str, paramString4)) {
      Log.d(paramString1, paramString3 + " save log success ! location is >>>" + paramFile.getAbsolutePath() + "/" + str);
    } else {
      Log.e(paramString1, paramString3 + "save log fails !");
    } 
  }
  
  private static boolean save(File paramFile, String paramString1, String paramString2) {
    File file = new File(paramFile, paramString1);
    try {
      FileOutputStream fileOutputStream = new FileOutputStream();
      this(file);
      OutputStreamWriter outputStreamWriter = new OutputStreamWriter();
      this(fileOutputStream, "UTF-8");
      outputStreamWriter.write(paramString2);
      outputStreamWriter.flush();
      fileOutputStream.close();
      return true;
    } catch (FileNotFoundException fileNotFoundException) {
      fileNotFoundException.printStackTrace();
      return false;
    } catch (UnsupportedEncodingException unsupportedEncodingException) {
      unsupportedEncodingException.printStackTrace();
      return false;
    } catch (IOException iOException) {
      iOException.printStackTrace();
      return false;
    } catch (Exception exception) {
      exception.printStackTrace();
      return false;
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\socks\library\klog\FileLog.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */