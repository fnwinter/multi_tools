package com.orhanobut.logger;

import android.os.Environment;
import android.os.HandlerThread;
import java.io.File;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.Locale;

public class CsvFormatStrategy implements FormatStrategy {
  private static final String NEW_LINE = System.getProperty("line.separator");
  
  private static final String NEW_LINE_REPLACEMENT = " <br> ";
  
  private static final String SEPARATOR = ",";
  
  private final Date date;
  
  private final SimpleDateFormat dateFormat;
  
  private final LogStrategy logStrategy;
  
  private final String tag;
  
  private CsvFormatStrategy(Builder paramBuilder) {
    this.date = paramBuilder.date;
    this.dateFormat = paramBuilder.dateFormat;
    this.logStrategy = paramBuilder.logStrategy;
    this.tag = paramBuilder.tag;
  }
  
  private String formatTag(String paramString) {
    return (!Utils.isEmpty(paramString) && !Utils.equals(this.tag, paramString)) ? (this.tag + "-" + paramString) : this.tag;
  }
  
  public static Builder newBuilder() {
    return new Builder();
  }
  
  public void log(int paramInt, String paramString1, String paramString2) {
    String str2 = formatTag(paramString1);
    this.date.setTime(System.currentTimeMillis());
    StringBuilder stringBuilder = new StringBuilder();
    stringBuilder.append(Long.toString(this.date.getTime()));
    stringBuilder.append(",");
    stringBuilder.append(this.dateFormat.format(this.date));
    stringBuilder.append(",");
    stringBuilder.append(Utils.logLevel(paramInt));
    stringBuilder.append(",");
    stringBuilder.append(str2);
    String str1 = NEW_LINE;
    paramString1 = paramString2;
    if (paramString2.contains(str1))
      paramString1 = paramString2.replaceAll(str1, " <br> "); 
    stringBuilder.append(",");
    stringBuilder.append(paramString1);
    stringBuilder.append(str1);
    this.logStrategy.log(paramInt, str2, stringBuilder.toString());
  }
  
  public static final class Builder {
    private static final int MAX_BYTES = 512000;
    
    Date date;
    
    SimpleDateFormat dateFormat;
    
    LogStrategy logStrategy;
    
    String tag = "PRETTY_LOGGER";
    
    private Builder() {}
    
    public CsvFormatStrategy build() {
      if (this.date == null)
        this.date = new Date(); 
      if (this.dateFormat == null)
        this.dateFormat = new SimpleDateFormat("yyyy.MM.dd HH:mm:ss.SSS", Locale.UK); 
      if (this.logStrategy == null) {
        String str = Environment.getExternalStorageDirectory().getAbsolutePath();
        str = str + File.separatorChar + "logger";
        HandlerThread handlerThread = new HandlerThread("AndroidFileLogger." + str);
        handlerThread.start();
        this.logStrategy = new DiskLogStrategy(new DiskLogStrategy.WriteHandler(handlerThread.getLooper(), str, 512000));
      } 
      return new CsvFormatStrategy(this);
    }
    
    public Builder date(Date param1Date) {
      this.date = param1Date;
      return this;
    }
    
    public Builder dateFormat(SimpleDateFormat param1SimpleDateFormat) {
      this.dateFormat = param1SimpleDateFormat;
      return this;
    }
    
    public Builder logStrategy(LogStrategy param1LogStrategy) {
      this.logStrategy = param1LogStrategy;
      return this;
    }
    
    public Builder tag(String param1String) {
      this.tag = param1String;
      return this;
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\orhanobut\logger\CsvFormatStrategy.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */