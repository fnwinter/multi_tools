package com.baidu.trace.api.fence;

public interface OnFenceListener {
  void onAddMonitoredPersonCallback(AddMonitoredPersonResponse paramAddMonitoredPersonResponse);
  
  void onCreateFenceCallback(CreateFenceResponse paramCreateFenceResponse);
  
  void onDeleteFenceCallback(DeleteFenceResponse paramDeleteFenceResponse);
  
  void onDeleteMonitoredPersonCallback(DeleteMonitoredPersonResponse paramDeleteMonitoredPersonResponse);
  
  void onFenceListCallback(FenceListResponse paramFenceListResponse);
  
  void onHistoryAlarmCallback(HistoryAlarmResponse paramHistoryAlarmResponse);
  
  void onListMonitoredPersonCallback(ListMonitoredPersonResponse paramListMonitoredPersonResponse);
  
  void onMonitoredStatusByLocationCallback(MonitoredStatusByLocationResponse paramMonitoredStatusByLocationResponse);
  
  void onMonitoredStatusCallback(MonitoredStatusResponse paramMonitoredStatusResponse);
  
  void onUpdateFenceCallback(UpdateFenceResponse paramUpdateFenceResponse);
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\api\fence\OnFenceListener.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */