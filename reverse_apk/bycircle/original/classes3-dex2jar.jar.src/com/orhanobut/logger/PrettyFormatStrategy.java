package com.orhanobut.logger;

public class PrettyFormatStrategy implements FormatStrategy {
  private static final String BOTTOM_BORDER = "└────────────────────────────────────────────────────────────────────────────────────────────────────────────────";
  
  private static final char BOTTOM_LEFT_CORNER = '└';
  
  private static final int CHUNK_SIZE = 4000;
  
  private static final String DOUBLE_DIVIDER = "────────────────────────────────────────────────────────";
  
  private static final char HORIZONTAL_LINE = '│';
  
  private static final String MIDDLE_BORDER = "├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄";
  
  private static final char MIDDLE_CORNER = '├';
  
  private static final int MIN_STACK_OFFSET = 5;
  
  private static final String SINGLE_DIVIDER = "┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄";
  
  private static final String TOP_BORDER = "┌────────────────────────────────────────────────────────────────────────────────────────────────────────────────";
  
  private static final char TOP_LEFT_CORNER = '┌';
  
  private final LogStrategy logStrategy;
  
  private final int methodCount;
  
  private final int methodOffset;
  
  private final boolean showThreadInfo;
  
  private final String tag;
  
  private PrettyFormatStrategy(Builder paramBuilder) {
    this.methodCount = paramBuilder.methodCount;
    this.methodOffset = paramBuilder.methodOffset;
    this.showThreadInfo = paramBuilder.showThreadInfo;
    this.logStrategy = paramBuilder.logStrategy;
    this.tag = paramBuilder.tag;
  }
  
  private String formatTag(String paramString) {
    return (!Utils.isEmpty(paramString) && !Utils.equals(this.tag, paramString)) ? (this.tag + "-" + paramString) : this.tag;
  }
  
  private String getSimpleClassName(String paramString) {
    return paramString.substring(paramString.lastIndexOf(".") + 1);
  }
  
  private int getStackOffset(StackTraceElement[] paramArrayOfStackTraceElement) {
    for (byte b = 5; b < paramArrayOfStackTraceElement.length; b++) {
      String str = paramArrayOfStackTraceElement[b].getClassName();
      if (!str.equals(LoggerPrinter.class.getName()) && !str.equals(Logger.class.getName()))
        return b - 1; 
    } 
    return -1;
  }
  
  private void logBottomBorder(int paramInt, String paramString) {
    logChunk(paramInt, paramString, "└────────────────────────────────────────────────────────────────────────────────────────────────────────────────");
  }
  
  private void logChunk(int paramInt, String paramString1, String paramString2) {
    this.logStrategy.log(paramInt, paramString1, paramString2);
  }
  
  private void logContent(int paramInt, String paramString1, String paramString2) {
    for (String str : paramString2.split(System.getProperty("line.separator")))
      logChunk(paramInt, paramString1, "│ " + str); 
  }
  
  private void logDivider(int paramInt, String paramString) {
    logChunk(paramInt, paramString, "├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄");
  }
  
  private void logHeaderContent(int paramInt1, String paramString, int paramInt2) {
    StackTraceElement[] arrayOfStackTraceElement = Thread.currentThread().getStackTrace();
    if (this.showThreadInfo) {
      logChunk(paramInt1, paramString, "│ Thread: " + Thread.currentThread().getName());
      logDivider(paramInt1, paramString);
    } 
    int j = getStackOffset(arrayOfStackTraceElement) + this.methodOffset;
    int i = paramInt2;
    if (paramInt2 + j > arrayOfStackTraceElement.length)
      i = arrayOfStackTraceElement.length - j - 1; 
    String str = "";
    while (i > 0) {
      paramInt2 = i + j;
      if (paramInt2 < arrayOfStackTraceElement.length) {
        StringBuilder stringBuilder = new StringBuilder("│ ");
        stringBuilder.append(str).append(getSimpleClassName(arrayOfStackTraceElement[paramInt2].getClassName())).append(".").append(arrayOfStackTraceElement[paramInt2].getMethodName()).append("  (").append(arrayOfStackTraceElement[paramInt2].getFileName()).append(":").append(arrayOfStackTraceElement[paramInt2].getLineNumber()).append(")");
        str = str + "   ";
        logChunk(paramInt1, paramString, stringBuilder.toString());
      } 
      i--;
    } 
  }
  
  private void logTopBorder(int paramInt, String paramString) {
    logChunk(paramInt, paramString, "┌────────────────────────────────────────────────────────────────────────────────────────────────────────────────");
  }
  
  public static Builder newBuilder() {
    return new Builder();
  }
  
  public void log(int paramInt, String paramString1, String paramString2) {
    paramString1 = formatTag(paramString1);
    logTopBorder(paramInt, paramString1);
    logHeaderContent(paramInt, paramString1, this.methodCount);
    byte[] arrayOfByte = paramString2.getBytes();
    int i = arrayOfByte.length;
    if (i <= 4000) {
      if (this.methodCount > 0)
        logDivider(paramInt, paramString1); 
      logContent(paramInt, paramString1, paramString2);
      logBottomBorder(paramInt, paramString1);
      return;
    } 
    if (this.methodCount > 0)
      logDivider(paramInt, paramString1); 
    for (byte b = 0; b < i; b += 4000)
      logContent(paramInt, paramString1, new String(arrayOfByte, b, Math.min(i - b, 4000))); 
    logBottomBorder(paramInt, paramString1);
  }
  
  public static class Builder {
    LogStrategy logStrategy;
    
    int methodCount = 2;
    
    int methodOffset = 0;
    
    boolean showThreadInfo = true;
    
    String tag = "PRETTY_LOGGER";
    
    private Builder() {}
    
    public PrettyFormatStrategy build() {
      if (this.logStrategy == null)
        this.logStrategy = new LogcatLogStrategy(); 
      return new PrettyFormatStrategy(this);
    }
    
    public Builder logStrategy(LogStrategy param1LogStrategy) {
      this.logStrategy = param1LogStrategy;
      return this;
    }
    
    public Builder methodCount(int param1Int) {
      this.methodCount = param1Int;
      return this;
    }
    
    public Builder methodOffset(int param1Int) {
      this.methodOffset = param1Int;
      return this;
    }
    
    public Builder showThreadInfo(boolean param1Boolean) {
      this.showThreadInfo = param1Boolean;
      return this;
    }
    
    public Builder tag(String param1String) {
      this.tag = param1String;
      return this;
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\orhanobut\logger\PrettyFormatStrategy.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */