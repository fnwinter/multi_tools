package com.blankj.utilcode.util;

import android.app.Service;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.ServiceConnection;
import android.os.Bundle;
import android.os.Handler;
import android.os.IBinder;
import android.os.Message;
import android.os.Messenger;
import android.os.RemoteException;
import android.text.TextUtils;
import android.util.Log;
import java.util.HashMap;
import java.util.Iterator;
import java.util.LinkedList;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;

public class MessengerUtils {
  private static final String KEY_STRING = "MESSENGER_UTILS";
  
  private static final int WHAT_SEND = 2;
  
  private static final int WHAT_SUBSCRIBE = 0;
  
  private static final int WHAT_UNSUBSCRIBE = 1;
  
  private static Map<String, Client> sClientMap;
  
  private static Client sLocalClient;
  
  private static ConcurrentHashMap<String, MessageCallback> subscribers = new ConcurrentHashMap<>();
  
  static {
    sClientMap = new HashMap<>();
  }
  
  public static void post(String paramString, Bundle paramBundle) {
    paramBundle.putString("MESSENGER_UTILS", paramString);
    Client client = sLocalClient;
    if (client != null) {
      client.sendMsg2Server(paramBundle);
    } else {
      Intent intent = new Intent((Context)Utils.getApp(), ServerService.class);
      intent.putExtras(paramBundle);
      startServiceCompat(intent);
    } 
    Iterator<Client> iterator = sClientMap.values().iterator();
    while (iterator.hasNext())
      ((Client)iterator.next()).sendMsg2Server(paramBundle); 
  }
  
  public static void register() {
    if (UtilsBridge.isMainProcess()) {
      if (UtilsBridge.isServiceRunning(ServerService.class.getName())) {
        Log.i("MessengerUtils", "Server service is running.");
        return;
      } 
      startServiceCompat(new Intent((Context)Utils.getApp(), ServerService.class));
      return;
    } 
    if (sLocalClient == null) {
      Client client = new Client(null);
      if (client.bind()) {
        sLocalClient = client;
      } else {
        Log.e("MessengerUtils", "Bind service failed.");
      } 
    } else {
      Log.i("MessengerUtils", "The client have been bind.");
    } 
  }
  
  public static void register(String paramString) {
    if (sClientMap.containsKey(paramString)) {
      Log.i("MessengerUtils", "register: client registered: " + paramString);
      return;
    } 
    Client client = new Client(paramString);
    if (client.bind()) {
      sClientMap.put(paramString, client);
    } else {
      Log.e("MessengerUtils", "register: client bind failed: " + paramString);
    } 
  }
  
  private static void startServiceCompat(Intent paramIntent) {
    try {
      paramIntent.setFlags(32);
      Utils.getApp().startForegroundService(paramIntent);
    } catch (Exception exception) {
      exception.printStackTrace();
    } 
  }
  
  public static void subscribe(String paramString, MessageCallback paramMessageCallback) {
    subscribers.put(paramString, paramMessageCallback);
  }
  
  public static void unregister() {
    if (UtilsBridge.isMainProcess()) {
      if (!UtilsBridge.isServiceRunning(ServerService.class.getName())) {
        Log.i("MessengerUtils", "Server service isn't running.");
        return;
      } 
      Intent intent = new Intent((Context)Utils.getApp(), ServerService.class);
      Utils.getApp().stopService(intent);
    } 
    Client client = sLocalClient;
    if (client != null)
      client.unbind(); 
  }
  
  public static void unregister(String paramString) {
    if (!sClientMap.containsKey(paramString)) {
      Log.i("MessengerUtils", "unregister: client didn't register: " + paramString);
      return;
    } 
    Client client = sClientMap.get(paramString);
    sClientMap.remove(paramString);
    if (client != null)
      client.unbind(); 
  }
  
  public static void unsubscribe(String paramString) {
    subscribers.remove(paramString);
  }
  
  static class Client {
    LinkedList<Bundle> mCached = new LinkedList<>();
    
    Messenger mClient = new Messenger(this.mReceiveServeMsgHandler);
    
    ServiceConnection mConn = new ServiceConnection() {
        final MessengerUtils.Client this$0;
        
        public void onServiceConnected(ComponentName param2ComponentName, IBinder param2IBinder) {
          Log.d("MessengerUtils", "client service connected " + param2ComponentName);
          MessengerUtils.Client.this.mServer = new Messenger(param2IBinder);
          int i = UtilsBridge.getCurrentProcessName().hashCode();
          Message message = Message.obtain(MessengerUtils.Client.this.mReceiveServeMsgHandler, 0, i, 0);
          message.getData().setClassLoader(MessengerUtils.class.getClassLoader());
          message.replyTo = MessengerUtils.Client.this.mClient;
          try {
            MessengerUtils.Client.this.mServer.send(message);
          } catch (RemoteException remoteException) {
            remoteException.printStackTrace();
          } 
          MessengerUtils.Client.this.sendCachedMsg2Server();
        }
        
        public void onServiceDisconnected(ComponentName param2ComponentName) {
          Log.w("MessengerUtils", "client service disconnected:" + param2ComponentName);
          MessengerUtils.Client.this.mServer = null;
          if (!MessengerUtils.Client.this.bind())
            Log.e("MessengerUtils", "client service rebind failed: " + param2ComponentName); 
        }
      };
    
    String mPkgName;
    
    Handler mReceiveServeMsgHandler = new Handler() {
        final MessengerUtils.Client this$0;
        
        public void handleMessage(Message param2Message) {
          Bundle bundle = param2Message.getData();
          bundle.setClassLoader(MessengerUtils.class.getClassLoader());
          String str = bundle.getString("MESSENGER_UTILS");
          if (str != null) {
            MessengerUtils.MessageCallback messageCallback = (MessengerUtils.MessageCallback)MessengerUtils.subscribers.get(str);
            if (messageCallback != null)
              messageCallback.messageCall(bundle); 
          } 
        }
      };
    
    Messenger mServer;
    
    Client(String param1String) {
      this.mPkgName = param1String;
    }
    
    private boolean send2Server(Bundle param1Bundle) {
      Message message = Message.obtain(this.mReceiveServeMsgHandler, 2);
      param1Bundle.setClassLoader(MessengerUtils.class.getClassLoader());
      message.setData(param1Bundle);
      message.replyTo = this.mClient;
      try {
        this.mServer.send(message);
        return true;
      } catch (RemoteException remoteException) {
        remoteException.printStackTrace();
        return false;
      } 
    }
    
    private void sendCachedMsg2Server() {
      if (this.mCached.isEmpty())
        return; 
      for (int i = this.mCached.size() - 1; i >= 0; i--) {
        if (send2Server(this.mCached.get(i)))
          this.mCached.remove(i); 
      } 
    }
    
    boolean bind() {
      if (TextUtils.isEmpty(this.mPkgName)) {
        Intent intent = new Intent((Context)Utils.getApp(), MessengerUtils.ServerService.class);
        return Utils.getApp().bindService(intent, this.mConn, 1);
      } 
      if (UtilsBridge.isAppInstalled(this.mPkgName)) {
        if (UtilsBridge.isAppRunning(this.mPkgName)) {
          Intent intent = new Intent(this.mPkgName + ".messenger");
          intent.setPackage(this.mPkgName);
          return Utils.getApp().bindService(intent, this.mConn, 1);
        } 
        Log.e("MessengerUtils", "bind: the app is not running -> " + this.mPkgName);
        return false;
      } 
      Log.e("MessengerUtils", "bind: the app is not installed -> " + this.mPkgName);
      return false;
    }
    
    void sendMsg2Server(Bundle param1Bundle) {
      if (this.mServer == null) {
        this.mCached.addFirst(param1Bundle);
        Log.i("MessengerUtils", "save the bundle " + param1Bundle);
      } else {
        sendCachedMsg2Server();
        if (!send2Server(param1Bundle))
          this.mCached.addFirst(param1Bundle); 
      } 
    }
    
    void unbind() {
      int i = UtilsBridge.getCurrentProcessName().hashCode();
      Message message = Message.obtain(this.mReceiveServeMsgHandler, 1, i, 0);
      message.replyTo = this.mClient;
      try {
        this.mServer.send(message);
      } catch (RemoteException remoteException) {
        remoteException.printStackTrace();
      } 
      try {
        Utils.getApp().unbindService(this.mConn);
      } catch (Exception exception) {}
    }
  }
  
  class null extends Handler {
    final MessengerUtils.Client this$0;
    
    public void handleMessage(Message param1Message) {
      Bundle bundle = param1Message.getData();
      bundle.setClassLoader(MessengerUtils.class.getClassLoader());
      String str = bundle.getString("MESSENGER_UTILS");
      if (str != null) {
        MessengerUtils.MessageCallback messageCallback = (MessengerUtils.MessageCallback)MessengerUtils.subscribers.get(str);
        if (messageCallback != null)
          messageCallback.messageCall(bundle); 
      } 
    }
  }
  
  class null implements ServiceConnection {
    final MessengerUtils.Client this$0;
    
    public void onServiceConnected(ComponentName param1ComponentName, IBinder param1IBinder) {
      Log.d("MessengerUtils", "client service connected " + param1ComponentName);
      this.this$0.mServer = new Messenger(param1IBinder);
      int i = UtilsBridge.getCurrentProcessName().hashCode();
      Message message = Message.obtain(this.this$0.mReceiveServeMsgHandler, 0, i, 0);
      message.getData().setClassLoader(MessengerUtils.class.getClassLoader());
      message.replyTo = this.this$0.mClient;
      try {
        this.this$0.mServer.send(message);
      } catch (RemoteException remoteException) {
        remoteException.printStackTrace();
      } 
      this.this$0.sendCachedMsg2Server();
    }
    
    public void onServiceDisconnected(ComponentName param1ComponentName) {
      Log.w("MessengerUtils", "client service disconnected:" + param1ComponentName);
      this.this$0.mServer = null;
      if (!this.this$0.bind())
        Log.e("MessengerUtils", "client service rebind failed: " + param1ComponentName); 
    }
  }
  
  public static interface MessageCallback {
    void messageCall(Bundle param1Bundle);
  }
  
  public static class ServerService extends Service {
    private final ConcurrentHashMap<Integer, Messenger> mClientMap = new ConcurrentHashMap<>();
    
    private final Handler mReceiveClientMsgHandler;
    
    private final Messenger messenger;
    
    public ServerService() {
      Handler handler = new Handler() {
          final MessengerUtils.ServerService this$0;
          
          public void handleMessage(Message param2Message) {
            int i = param2Message.what;
            if (i != 0) {
              if (i != 1) {
                if (i != 2) {
                  super.handleMessage(param2Message);
                } else {
                  MessengerUtils.ServerService.this.sendMsg2Client(param2Message);
                  MessengerUtils.ServerService.this.consumeServerProcessCallback(param2Message);
                } 
              } else {
                MessengerUtils.ServerService.this.mClientMap.remove(Integer.valueOf(param2Message.arg1));
              } 
            } else {
              MessengerUtils.ServerService.this.mClientMap.put(Integer.valueOf(param2Message.arg1), param2Message.replyTo);
            } 
          }
        };
      this.mReceiveClientMsgHandler = handler;
      this.messenger = new Messenger(handler);
    }
    
    private void consumeServerProcessCallback(Message param1Message) {
      Bundle bundle = param1Message.getData();
      if (bundle != null) {
        String str = bundle.getString("MESSENGER_UTILS");
        if (str != null) {
          MessengerUtils.MessageCallback messageCallback = (MessengerUtils.MessageCallback)MessengerUtils.subscribers.get(str);
          if (messageCallback != null)
            messageCallback.messageCall(bundle); 
        } 
      } 
    }
    
    private void sendMsg2Client(Message param1Message) {
      Message message = Message.obtain(param1Message);
      for (Messenger messenger : this.mClientMap.values()) {
        if (messenger != null)
          try {
            messenger.send(Message.obtain(message));
          } catch (RemoteException remoteException) {
            remoteException.printStackTrace();
          }  
      } 
      message.recycle();
    }
    
    public IBinder onBind(Intent param1Intent) {
      return this.messenger.getBinder();
    }
    
    public int onStartCommand(Intent param1Intent, int param1Int1, int param1Int2) {
      startForeground(1, UtilsBridge.getNotification(NotificationUtils.ChannelConfig.DEFAULT_CHANNEL_CONFIG, null));
      if (param1Intent != null) {
        Bundle bundle = param1Intent.getExtras();
        if (bundle != null) {
          Message message = Message.obtain(this.mReceiveClientMsgHandler, 2);
          message.replyTo = this.messenger;
          message.setData(bundle);
          sendMsg2Client(message);
          consumeServerProcessCallback(message);
        } 
      } 
      return 2;
    }
  }
  
  class null extends Handler {
    final MessengerUtils.ServerService this$0;
    
    public void handleMessage(Message param1Message) {
      int i = param1Message.what;
      if (i != 0) {
        if (i != 1) {
          if (i != 2) {
            super.handleMessage(param1Message);
          } else {
            this.this$0.sendMsg2Client(param1Message);
            this.this$0.consumeServerProcessCallback(param1Message);
          } 
        } else {
          this.this$0.mClientMap.remove(Integer.valueOf(param1Message.arg1));
        } 
      } else {
        this.this$0.mClientMap.put(Integer.valueOf(param1Message.arg1), param1Message.replyTo);
      } 
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\blank\\utilcod\\util\MessengerUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */