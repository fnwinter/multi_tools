package com.baidu.trace.model;

public interface OnTraceListener {
  void onBindServiceCallback(int paramInt, String paramString);
  
  void onInitBOSCallback(int paramInt, String paramString);
  
  void onPushCallback(byte paramByte, PushMessage paramPushMessage);
  
  void onStartGatherCallback(int paramInt, String paramString);
  
  void onStartTraceCallback(int paramInt, String paramString);
  
  void onStopGatherCallback(int paramInt, String paramString);
  
  void onStopTraceCallback(int paramInt, String paramString);
  
  void onTraceDataUploadCallBack(int paramInt1, String paramString, int paramInt2, int paramInt3);
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\model\OnTraceListener.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */