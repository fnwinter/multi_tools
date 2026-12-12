package com.liulishuo.okdownload.core.breakpoint;

import android.os.Handler;
import android.os.HandlerThread;
import android.os.Message;
import com.liulishuo.okdownload.core.Util;
import java.io.IOException;
import java.util.HashSet;
import java.util.List;
import java.util.Set;

public class RemitSyncExecutor implements Handler.Callback {
  private static final String TAG = "RemitSyncExecutor";
  
  static final int WHAT_REMOVE_FREE_BUNCH_ID = -1;
  
  static final int WHAT_REMOVE_FREE_ID = -2;
  
  static final int WHAT_REMOVE_INFO = -3;
  
  static final int WHAT_SYNC_BUNCH_ID = 0;
  
  private final RemitAgent agent;
  
  private final Set<Integer> freeToDBIdList;
  
  private final Handler handler;
  
  RemitSyncExecutor(RemitAgent paramRemitAgent) {
    this.agent = paramRemitAgent;
    this.freeToDBIdList = new HashSet<>();
    HandlerThread handlerThread = new HandlerThread("OkDownload RemitHandoverToDB");
    handlerThread.start();
    this.handler = new Handler(handlerThread.getLooper(), this);
  }
  
  RemitSyncExecutor(RemitAgent paramRemitAgent, Handler paramHandler, Set<Integer> paramSet) {
    this.agent = paramRemitAgent;
    this.handler = paramHandler;
    this.freeToDBIdList = paramSet;
  }
  
  public boolean handleMessage(Message paramMessage) {
    List<Integer> list;
    int i = paramMessage.what;
    if (i != -3) {
      if (i != -2) {
        if (i != -1) {
          if (i != 0) {
            i = paramMessage.what;
            try {
              this.agent.syncCacheToDB(i);
              this.freeToDBIdList.add(Integer.valueOf(i));
              StringBuilder stringBuilder = new StringBuilder();
              this("sync info with id: ");
              Util.d("RemitSyncExecutor", stringBuilder.append(i).toString());
            } catch (IOException iOException) {
              Util.w("RemitSyncExecutor", "sync cache to db failed for id: " + i);
            } 
          } else {
            list = (List)((Message)iOException).obj;
            try {
              this.agent.syncCacheToDB(list);
              this.freeToDBIdList.addAll(list);
              StringBuilder stringBuilder = new StringBuilder();
              this("sync bunch info with ids: ");
              Util.d("RemitSyncExecutor", stringBuilder.append(list).toString());
            } catch (IOException iOException1) {
              Util.w("RemitSyncExecutor", "sync info to db failed for ids: " + list);
            } 
          } 
        } else {
          list = (List<Integer>)((Message)list).obj;
          this.freeToDBIdList.removeAll(list);
          Util.d("RemitSyncExecutor", "remove free bunch ids " + list);
        } 
      } else {
        i = ((Message)list).arg1;
        this.freeToDBIdList.remove(Integer.valueOf(i));
        Util.d("RemitSyncExecutor", "remove free bunch id " + i);
      } 
    } else {
      i = ((Message)list).arg1;
      this.freeToDBIdList.remove(Integer.valueOf(i));
      this.agent.removeInfo(i);
      Util.d("RemitSyncExecutor", "remove info " + i);
    } 
    return true;
  }
  
  boolean isFreeToDatabase(int paramInt) {
    return this.freeToDBIdList.contains(Integer.valueOf(paramInt));
  }
  
  public void postRemoveFreeId(int paramInt) {
    Message message = this.handler.obtainMessage(-2);
    message.arg1 = paramInt;
    this.handler.sendMessage(message);
  }
  
  public void postRemoveFreeIds(List<Integer> paramList) {
    Message message = this.handler.obtainMessage(-1);
    message.obj = paramList;
    this.handler.sendMessage(message);
  }
  
  public void postRemoveInfo(int paramInt) {
    Message message = this.handler.obtainMessage(-3);
    message.arg1 = paramInt;
    this.handler.sendMessage(message);
  }
  
  public void postSync(int paramInt) {
    this.handler.sendEmptyMessage(paramInt);
  }
  
  public void postSync(List<Integer> paramList) {
    Message message = this.handler.obtainMessage(0);
    message.obj = paramList;
    this.handler.sendMessage(message);
  }
  
  public void postSyncInfoDelay(int paramInt, long paramLong) {
    this.handler.sendEmptyMessageDelayed(paramInt, paramLong);
  }
  
  void removePostWithId(int paramInt) {
    this.handler.removeMessages(paramInt);
  }
  
  void removePostWithIds(int[] paramArrayOfint) {
    int i = paramArrayOfint.length;
    for (byte b = 0; b < i; b++) {
      int j = paramArrayOfint[b];
      this.handler.removeMessages(j);
    } 
  }
  
  void shutdown() {
    this.handler.getLooper().quit();
  }
  
  static interface RemitAgent {
    void removeInfo(int param1Int);
    
    void syncCacheToDB(int param1Int) throws IOException;
    
    void syncCacheToDB(List<Integer> param1List) throws IOException;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\liulishuo\okdownload\core\breakpoint\RemitSyncExecutor.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */