package com.tencent.mmkv;

public interface MMKVHandler {
  long getNativeLogHandler();
  
  void mmkvLog(MMKVLogLevel paramMMKVLogLevel, String paramString1, int paramInt, String paramString2, String paramString3);
  
  MMKVRecoverStrategic onMMKVCRCCheckFail(String paramString);
  
  MMKVRecoverStrategic onMMKVFileLengthError(String paramString);
  
  boolean wantLogRedirecting();
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\tencent\mmkv\MMKVHandler.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */