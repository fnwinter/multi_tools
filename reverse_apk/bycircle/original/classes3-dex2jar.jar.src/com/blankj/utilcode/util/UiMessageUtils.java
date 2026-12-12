package com.blankj.utilcode.util;

import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import android.util.Log;
import android.util.SparseArray;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

public final class UiMessageUtils implements Handler.Callback {
  private static final boolean DEBUG = UtilsBridge.isAppDebug();
  
  private static final String TAG = "UiMessageUtils";
  
  private final List<UiMessageCallback> mDefensiveCopyList = new ArrayList<>();
  
  private final Handler mHandler = new Handler(Looper.getMainLooper(), this);
  
  private final SparseArray<List<UiMessageCallback>> mListenersSpecific = new SparseArray();
  
  private final List<UiMessageCallback> mListenersUniversal = new ArrayList<>();
  
  private final UiMessage mMessage = new UiMessage(null);
  
  private UiMessageUtils() {}
  
  public static UiMessageUtils getInstance() {
    return LazyHolder.INSTANCE;
  }
  
  private void logMessageHandling(UiMessage paramUiMessage) {
    List<UiMessageCallback> list = (List)this.mListenersSpecific.get(paramUiMessage.getId());
    if ((list == null || list.size() == 0) && this.mListenersUniversal.size() == 0) {
      Log.w("UiMessageUtils", "Delivering FAILED for message ID " + paramUiMessage.getId() + ". No listeners. " + paramUiMessage.toString());
    } else {
      StringBuilder stringBuilder = new StringBuilder("Delivering message ID ");
      stringBuilder.append(paramUiMessage.getId());
      stringBuilder.append(", Specific listeners: ");
      byte b = 0;
      if (list == null || list.size() == 0) {
        stringBuilder.append(0);
      } else {
        stringBuilder.append(list.size());
        stringBuilder.append(" [");
        for (byte b1 = 0; b1 < list.size(); b1++) {
          stringBuilder.append(((UiMessageCallback)list.get(b1)).getClass().getSimpleName());
          if (b1 < list.size() - 1)
            stringBuilder.append(","); 
        } 
        stringBuilder.append("]");
      } 
      stringBuilder.append(", Universal listeners: ");
      synchronized (this.mListenersUniversal) {
        if (this.mListenersUniversal.size() == 0) {
          stringBuilder.append(0);
        } else {
          stringBuilder.append(this.mListenersUniversal.size());
          stringBuilder.append(" [");
          for (byte b1 = b; b1 < this.mListenersUniversal.size(); b1++) {
            stringBuilder.append(((UiMessageCallback)this.mListenersUniversal.get(b1)).getClass().getSimpleName());
            if (b1 < this.mListenersUniversal.size() - 1)
              stringBuilder.append(","); 
          } 
          stringBuilder.append("], Message: ");
        } 
        stringBuilder.append(paramUiMessage.toString());
        Log.v("UiMessageUtils", stringBuilder.toString());
        return;
      } 
    } 
  }
  
  public void addListener(int paramInt, UiMessageCallback paramUiMessageCallback) {
    synchronized (this.mListenersSpecific) {
      List<UiMessageCallback> list2 = (List)this.mListenersSpecific.get(paramInt);
      List<UiMessageCallback> list1 = list2;
      if (list2 == null) {
        list1 = new ArrayList();
        super();
        this.mListenersSpecific.put(paramInt, list1);
      } 
      if (!list1.contains(paramUiMessageCallback))
        list1.add(paramUiMessageCallback); 
      return;
    } 
  }
  
  public void addListener(UiMessageCallback paramUiMessageCallback) {
    synchronized (this.mListenersUniversal) {
      if (!this.mListenersUniversal.contains(paramUiMessageCallback)) {
        this.mListenersUniversal.add(paramUiMessageCallback);
      } else if (DEBUG) {
        StringBuilder stringBuilder = new StringBuilder();
        this("Listener is already added. ");
        Log.w("UiMessageUtils", stringBuilder.append(paramUiMessageCallback.toString()).toString());
      } 
      return;
    } 
  }
  
  public boolean handleMessage(Message paramMessage) {
    this.mMessage.setMessage(paramMessage);
    if (DEBUG)
      logMessageHandling(this.mMessage); 
    synchronized (this.mListenersSpecific) {
      List<? extends UiMessageCallback> list = (List)this.mListenersSpecific.get(paramMessage.what);
      if (list != null)
        if (list.size() == 0) {
          this.mListenersSpecific.remove(paramMessage.what);
        } else {
          this.mDefensiveCopyList.addAll(list);
          Iterator<UiMessageCallback> iterator = this.mDefensiveCopyList.iterator();
          while (iterator.hasNext())
            ((UiMessageCallback)iterator.next()).handleMessage(this.mMessage); 
          this.mDefensiveCopyList.clear();
        }  
      synchronized (this.mListenersUniversal) {
        if (this.mListenersUniversal.size() > 0) {
          this.mDefensiveCopyList.addAll(this.mListenersUniversal);
          Iterator<UiMessageCallback> iterator = this.mDefensiveCopyList.iterator();
          while (iterator.hasNext())
            ((UiMessageCallback)iterator.next()).handleMessage(this.mMessage); 
          this.mDefensiveCopyList.clear();
        } 
        this.mMessage.setMessage(null);
        return true;
      } 
    } 
  }
  
  public void removeListener(int paramInt, UiMessageCallback paramUiMessageCallback) {
    synchronized (this.mListenersSpecific) {
      List list = (List)this.mListenersSpecific.get(paramInt);
      if (list != null && !list.isEmpty()) {
        StringBuilder stringBuilder;
        if (DEBUG && !list.contains(paramUiMessageCallback)) {
          stringBuilder = new StringBuilder();
          this("Trying to remove specific listener that is not registered. ID ");
          Log.w("UiMessageUtils", stringBuilder.append(paramInt).append(", ").append(paramUiMessageCallback).toString());
          return;
        } 
        stringBuilder.remove(paramUiMessageCallback);
      } else if (DEBUG) {
        StringBuilder stringBuilder = new StringBuilder();
        this("Trying to remove specific listener that is not registered. ID ");
        Log.w("UiMessageUtils", stringBuilder.append(paramInt).append(", ").append(paramUiMessageCallback).toString());
      } 
      return;
    } 
  }
  
  public void removeListener(UiMessageCallback paramUiMessageCallback) {
    synchronized (this.mListenersUniversal) {
      if (DEBUG && !this.mListenersUniversal.contains(paramUiMessageCallback)) {
        StringBuilder stringBuilder = new StringBuilder();
        this("Trying to remove a listener that is not registered. ");
        Log.w("UiMessageUtils", stringBuilder.append(paramUiMessageCallback.toString()).toString());
      } 
      this.mListenersUniversal.remove(paramUiMessageCallback);
      return;
    } 
  }
  
  public void removeListeners(int paramInt) {
    if (DEBUG) {
      List list = (List)this.mListenersSpecific.get(paramInt);
      if (list == null || list.size() == 0)
        Log.w("UiMessageUtils", "Trying to remove specific listeners that are not registered. ID " + paramInt); 
    } 
    synchronized (this.mListenersSpecific) {
      this.mListenersSpecific.delete(paramInt);
      return;
    } 
  }
  
  public final void send(int paramInt) {
    this.mHandler.sendEmptyMessage(paramInt);
  }
  
  public final void send(int paramInt, Object paramObject) {
    Handler handler = this.mHandler;
    handler.sendMessage(handler.obtainMessage(paramInt, paramObject));
  }
  
  private static final class LazyHolder {
    private static final UiMessageUtils INSTANCE = new UiMessageUtils();
  }
  
  public static final class UiMessage {
    private Message mMessage;
    
    private UiMessage(Message param1Message) {
      this.mMessage = param1Message;
    }
    
    private void setMessage(Message param1Message) {
      this.mMessage = param1Message;
    }
    
    public int getId() {
      return this.mMessage.what;
    }
    
    public Object getObject() {
      return this.mMessage.obj;
    }
    
    public String toString() {
      return "{ id=" + getId() + ", obj=" + getObject() + " }";
    }
  }
  
  public static interface UiMessageCallback {
    void handleMessage(UiMessageUtils.UiMessage param1UiMessage);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\blank\\utilcod\\util\UiMessageUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */