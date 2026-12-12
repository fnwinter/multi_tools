package com.clj.fastble.bluetooth;

import android.bluetooth.BluetoothGatt;
import android.bluetooth.BluetoothGattCallback;
import android.bluetooth.BluetoothGattCharacteristic;
import android.bluetooth.BluetoothGattDescriptor;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import com.clj.fastble.BleManager;
import com.clj.fastble.callback.BleGattCallback;
import com.clj.fastble.callback.BleIndicateCallback;
import com.clj.fastble.callback.BleMtuChangedCallback;
import com.clj.fastble.callback.BleNotifyCallback;
import com.clj.fastble.callback.BleReadCallback;
import com.clj.fastble.callback.BleRssiCallback;
import com.clj.fastble.callback.BleWriteCallback;
import com.clj.fastble.data.BleConnectStateParameter;
import com.clj.fastble.data.BleDevice;
import com.clj.fastble.exception.BleException;
import com.clj.fastble.exception.ConnectException;
import com.clj.fastble.exception.OtherException;
import com.clj.fastble.exception.TimeoutException;
import com.clj.fastble.utils.BleLog;
import java.lang.reflect.Method;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Map;

public class BleBluetooth {
  private final BleDevice bleDevice;
  
  private BleGattCallback bleGattCallback;
  
  private final HashMap<String, BleIndicateCallback> bleIndicateCallbackHashMap = new HashMap<>();
  
  private BleMtuChangedCallback bleMtuChangedCallback;
  
  private final HashMap<String, BleNotifyCallback> bleNotifyCallbackHashMap = new HashMap<>();
  
  private final HashMap<String, BleReadCallback> bleReadCallbackHashMap = new HashMap<>();
  
  private BleRssiCallback bleRssiCallback;
  
  private final HashMap<String, BleWriteCallback> bleWriteCallbackHashMap = new HashMap<>();
  
  private BluetoothGatt bluetoothGatt;
  
  private int connectRetryCount = 0;
  
  private BluetoothGattCallback coreGattCallback = new BluetoothGattCallback() {
      final BleBluetooth this$0;
      
      public void onCharacteristicChanged(BluetoothGatt param1BluetoothGatt, BluetoothGattCharacteristic param1BluetoothGattCharacteristic) {
        super.onCharacteristicChanged(param1BluetoothGatt, param1BluetoothGattCharacteristic);
        Iterator<Map.Entry> iterator = BleBluetooth.this.bleNotifyCallbackHashMap.entrySet().iterator();
        while (iterator.hasNext()) {
          Object object = ((Map.Entry)iterator.next()).getValue();
          if (object instanceof BleNotifyCallback) {
            BleNotifyCallback bleNotifyCallback = (BleNotifyCallback)object;
            if (param1BluetoothGattCharacteristic.getUuid().toString().equalsIgnoreCase(bleNotifyCallback.getKey())) {
              object = bleNotifyCallback.getHandler();
              if (object != null) {
                Message message = object.obtainMessage();
                message.what = 19;
                message.obj = bleNotifyCallback;
                Bundle bundle = new Bundle();
                bundle.putByteArray("notify_value", param1BluetoothGattCharacteristic.getValue());
                message.setData(bundle);
                object.sendMessage(message);
              } 
            } 
          } 
        } 
        iterator = BleBluetooth.this.bleIndicateCallbackHashMap.entrySet().iterator();
        while (iterator.hasNext()) {
          Object object = ((Map.Entry)iterator.next()).getValue();
          if (object instanceof BleIndicateCallback) {
            BleIndicateCallback bleIndicateCallback = (BleIndicateCallback)object;
            if (param1BluetoothGattCharacteristic.getUuid().toString().equalsIgnoreCase(bleIndicateCallback.getKey())) {
              object = bleIndicateCallback.getHandler();
              if (object != null) {
                Message message = object.obtainMessage();
                message.what = 35;
                message.obj = bleIndicateCallback;
                Bundle bundle = new Bundle();
                bundle.putByteArray("indicate_value", param1BluetoothGattCharacteristic.getValue());
                message.setData(bundle);
                object.sendMessage(message);
              } 
            } 
          } 
        } 
      }
      
      public void onCharacteristicRead(BluetoothGatt param1BluetoothGatt, BluetoothGattCharacteristic param1BluetoothGattCharacteristic, int param1Int) {
        super.onCharacteristicRead(param1BluetoothGatt, param1BluetoothGattCharacteristic, param1Int);
        Iterator<Map.Entry> iterator = BleBluetooth.this.bleReadCallbackHashMap.entrySet().iterator();
        while (iterator.hasNext()) {
          Object object = ((Map.Entry)iterator.next()).getValue();
          if (object instanceof BleReadCallback) {
            BleReadCallback bleReadCallback = (BleReadCallback)object;
            if (param1BluetoothGattCharacteristic.getUuid().toString().equalsIgnoreCase(bleReadCallback.getKey())) {
              Handler handler = bleReadCallback.getHandler();
              if (handler != null) {
                object = handler.obtainMessage();
                ((Message)object).what = 66;
                ((Message)object).obj = bleReadCallback;
                Bundle bundle = new Bundle();
                bundle.putInt("read_status", param1Int);
                bundle.putByteArray("read_value", param1BluetoothGattCharacteristic.getValue());
                object.setData(bundle);
                handler.sendMessage((Message)object);
              } 
            } 
          } 
        } 
      }
      
      public void onCharacteristicWrite(BluetoothGatt param1BluetoothGatt, BluetoothGattCharacteristic param1BluetoothGattCharacteristic, int param1Int) {
        super.onCharacteristicWrite(param1BluetoothGatt, param1BluetoothGattCharacteristic, param1Int);
        Iterator<Map.Entry> iterator = BleBluetooth.this.bleWriteCallbackHashMap.entrySet().iterator();
        while (iterator.hasNext()) {
          Object object = ((Map.Entry)iterator.next()).getValue();
          if (object instanceof BleWriteCallback) {
            BleWriteCallback bleWriteCallback = (BleWriteCallback)object;
            if (param1BluetoothGattCharacteristic.getUuid().toString().equalsIgnoreCase(bleWriteCallback.getKey())) {
              Handler handler = bleWriteCallback.getHandler();
              if (handler != null) {
                object = handler.obtainMessage();
                ((Message)object).what = 50;
                ((Message)object).obj = bleWriteCallback;
                Bundle bundle = new Bundle();
                bundle.putInt("write_status", param1Int);
                bundle.putByteArray("write_value", param1BluetoothGattCharacteristic.getValue());
                object.setData(bundle);
                handler.sendMessage((Message)object);
              } 
            } 
          } 
        } 
      }
      
      public void onConnectionStateChange(BluetoothGatt param1BluetoothGatt, int param1Int1, int param1Int2) {
        super.onConnectionStateChange(param1BluetoothGatt, param1Int1, param1Int2);
        BleLog.i("BluetoothGattCallback：onConnectionStateChange \nstatus: " + param1Int1 + "\nnewState: " + param1Int2 + "\ncurrentThread: " + Thread.currentThread().getId());
        BleBluetooth.access$802(BleBluetooth.this, param1BluetoothGatt);
        BleBluetooth.this.mainHandler.removeMessages(7);
        if (param1Int2 == 2) {
          Message message = BleBluetooth.this.mainHandler.obtainMessage();
          message.what = 4;
          BleBluetooth.this.mainHandler.sendMessageDelayed(message, 500L);
        } else if (param1Int2 == 0) {
          if (BleBluetooth.this.lastState == BleBluetooth.LastState.CONNECT_CONNECTING) {
            Message message = BleBluetooth.this.mainHandler.obtainMessage();
            message.what = 1;
            message.obj = new BleConnectStateParameter(param1Int1);
            BleBluetooth.this.mainHandler.sendMessage(message);
          } else if (BleBluetooth.this.lastState == BleBluetooth.LastState.CONNECT_CONNECTED) {
            Message message = BleBluetooth.this.mainHandler.obtainMessage();
            message.what = 2;
            BleConnectStateParameter bleConnectStateParameter = new BleConnectStateParameter(param1Int1);
            bleConnectStateParameter.setActive(BleBluetooth.this.isActiveDisconnect);
            message.obj = bleConnectStateParameter;
            BleBluetooth.this.mainHandler.sendMessage(message);
          } 
        } 
      }
      
      public void onDescriptorWrite(BluetoothGatt param1BluetoothGatt, BluetoothGattDescriptor param1BluetoothGattDescriptor, int param1Int) {
        super.onDescriptorWrite(param1BluetoothGatt, param1BluetoothGattDescriptor, param1Int);
        Iterator<Map.Entry> iterator = BleBluetooth.this.bleNotifyCallbackHashMap.entrySet().iterator();
        while (iterator.hasNext()) {
          Object object = ((Map.Entry)iterator.next()).getValue();
          if (object instanceof BleNotifyCallback) {
            BleNotifyCallback bleNotifyCallback = (BleNotifyCallback)object;
            if (param1BluetoothGattDescriptor.getCharacteristic().getUuid().toString().equalsIgnoreCase(bleNotifyCallback.getKey())) {
              Handler handler = bleNotifyCallback.getHandler();
              if (handler != null) {
                object = handler.obtainMessage();
                ((Message)object).what = 18;
                ((Message)object).obj = bleNotifyCallback;
                Bundle bundle = new Bundle();
                bundle.putInt("notify_status", param1Int);
                object.setData(bundle);
                handler.sendMessage((Message)object);
              } 
            } 
          } 
        } 
        iterator = BleBluetooth.this.bleIndicateCallbackHashMap.entrySet().iterator();
        while (iterator.hasNext()) {
          Object object = ((Map.Entry)iterator.next()).getValue();
          if (object instanceof BleIndicateCallback) {
            BleIndicateCallback bleIndicateCallback = (BleIndicateCallback)object;
            if (param1BluetoothGattDescriptor.getCharacteristic().getUuid().toString().equalsIgnoreCase(bleIndicateCallback.getKey())) {
              Handler handler = bleIndicateCallback.getHandler();
              if (handler != null) {
                object = handler.obtainMessage();
                ((Message)object).what = 34;
                ((Message)object).obj = bleIndicateCallback;
                Bundle bundle = new Bundle();
                bundle.putInt("indicate_status", param1Int);
                object.setData(bundle);
                handler.sendMessage((Message)object);
              } 
            } 
          } 
        } 
      }
      
      public void onMtuChanged(BluetoothGatt param1BluetoothGatt, int param1Int1, int param1Int2) {
        super.onMtuChanged(param1BluetoothGatt, param1Int1, param1Int2);
        if (BleBluetooth.this.bleMtuChangedCallback != null) {
          Handler handler = BleBluetooth.this.bleMtuChangedCallback.getHandler();
          if (handler != null) {
            Message message = handler.obtainMessage();
            message.what = 98;
            message.obj = BleBluetooth.this.bleMtuChangedCallback;
            Bundle bundle = new Bundle();
            bundle.putInt("mtu_status", param1Int2);
            bundle.putInt("mtu_value", param1Int1);
            message.setData(bundle);
            handler.sendMessage(message);
          } 
        } 
      }
      
      public void onReadRemoteRssi(BluetoothGatt param1BluetoothGatt, int param1Int1, int param1Int2) {
        super.onReadRemoteRssi(param1BluetoothGatt, param1Int1, param1Int2);
        if (BleBluetooth.this.bleRssiCallback != null) {
          Handler handler = BleBluetooth.this.bleRssiCallback.getHandler();
          if (handler != null) {
            Message message = handler.obtainMessage();
            message.what = 82;
            message.obj = BleBluetooth.this.bleRssiCallback;
            Bundle bundle = new Bundle();
            bundle.putInt("rssi_status", param1Int2);
            bundle.putInt("rssi_value", param1Int1);
            message.setData(bundle);
            handler.sendMessage(message);
          } 
        } 
      }
      
      public void onServicesDiscovered(BluetoothGatt param1BluetoothGatt, int param1Int) {
        super.onServicesDiscovered(param1BluetoothGatt, param1Int);
        BleLog.i("BluetoothGattCallback：onServicesDiscovered \nstatus: " + param1Int + "\ncurrentThread: " + Thread.currentThread().getId());
        BleBluetooth.access$802(BleBluetooth.this, param1BluetoothGatt);
        if (param1Int == 0) {
          Message message = BleBluetooth.this.mainHandler.obtainMessage();
          message.what = 6;
          message.obj = new BleConnectStateParameter(param1Int);
          BleBluetooth.this.mainHandler.sendMessage(message);
        } else {
          Message message = BleBluetooth.this.mainHandler.obtainMessage();
          message.what = 5;
          BleBluetooth.this.mainHandler.sendMessage(message);
        } 
      }
    };
  
  private boolean isActiveDisconnect = false;
  
  private LastState lastState;
  
  private final MainHandler mainHandler = new MainHandler(Looper.getMainLooper());
  
  public BleBluetooth(BleDevice paramBleDevice) {
    this.bleDevice = paramBleDevice;
  }
  
  private void closeBluetoothGatt() {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: getfield bluetoothGatt : Landroid/bluetooth/BluetoothGatt;
    //   6: astore_1
    //   7: aload_1
    //   8: ifnull -> 15
    //   11: aload_1
    //   12: invokevirtual close : ()V
    //   15: aload_0
    //   16: monitorexit
    //   17: return
    //   18: astore_1
    //   19: aload_0
    //   20: monitorexit
    //   21: aload_1
    //   22: athrow
    // Exception table:
    //   from	to	target	type
    //   2	7	18	finally
    //   11	15	18	finally
    //   19	21	18	finally
  }
  
  private void disconnectGatt() {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: getfield bluetoothGatt : Landroid/bluetooth/BluetoothGatt;
    //   6: astore_1
    //   7: aload_1
    //   8: ifnull -> 15
    //   11: aload_1
    //   12: invokevirtual disconnect : ()V
    //   15: aload_0
    //   16: monitorexit
    //   17: return
    //   18: astore_1
    //   19: aload_0
    //   20: monitorexit
    //   21: aload_1
    //   22: athrow
    // Exception table:
    //   from	to	target	type
    //   2	7	18	finally
    //   11	15	18	finally
    //   19	21	18	finally
  }
  
  private void refreshDeviceCache() {
    /* monitor enter ThisExpression{ObjectType{com/clj/fastble/bluetooth/BleBluetooth}} */
    try {
      Method method = BluetoothGatt.class.getMethod("refresh", new Class[0]);
      if (method != null) {
        BluetoothGatt bluetoothGatt = this.bluetoothGatt;
        if (bluetoothGatt != null) {
          boolean bool = ((Boolean)method.invoke(bluetoothGatt, new Object[0])).booleanValue();
          StringBuilder stringBuilder = new StringBuilder();
          this("refreshDeviceCache, is success:  ");
          BleLog.i(stringBuilder.append(bool).toString());
        } 
      } 
    } catch (Exception exception) {
      StringBuilder stringBuilder = new StringBuilder();
      this("exception occur while refreshing device: ");
      BleLog.i(stringBuilder.append(exception.getMessage()).toString());
      exception.printStackTrace();
    } finally {
      Exception exception;
    } 
    /* monitor exit ThisExpression{ObjectType{com/clj/fastble/bluetooth/BleBluetooth}} */
  }
  
  public void addConnectGattCallback(BleGattCallback paramBleGattCallback) {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: aload_1
    //   4: putfield bleGattCallback : Lcom/clj/fastble/callback/BleGattCallback;
    //   7: aload_0
    //   8: monitorexit
    //   9: return
    //   10: astore_1
    //   11: aload_0
    //   12: monitorexit
    //   13: aload_1
    //   14: athrow
    // Exception table:
    //   from	to	target	type
    //   2	7	10	finally
    //   11	13	10	finally
  }
  
  public void addIndicateCallback(String paramString, BleIndicateCallback paramBleIndicateCallback) {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: getfield bleIndicateCallbackHashMap : Ljava/util/HashMap;
    //   6: aload_1
    //   7: aload_2
    //   8: invokevirtual put : (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    //   11: pop
    //   12: aload_0
    //   13: monitorexit
    //   14: return
    //   15: astore_1
    //   16: aload_0
    //   17: monitorexit
    //   18: aload_1
    //   19: athrow
    // Exception table:
    //   from	to	target	type
    //   2	12	15	finally
    //   16	18	15	finally
  }
  
  public void addMtuChangedCallback(BleMtuChangedCallback paramBleMtuChangedCallback) {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: aload_1
    //   4: putfield bleMtuChangedCallback : Lcom/clj/fastble/callback/BleMtuChangedCallback;
    //   7: aload_0
    //   8: monitorexit
    //   9: return
    //   10: astore_1
    //   11: aload_0
    //   12: monitorexit
    //   13: aload_1
    //   14: athrow
    // Exception table:
    //   from	to	target	type
    //   2	7	10	finally
    //   11	13	10	finally
  }
  
  public void addNotifyCallback(String paramString, BleNotifyCallback paramBleNotifyCallback) {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: getfield bleNotifyCallbackHashMap : Ljava/util/HashMap;
    //   6: aload_1
    //   7: aload_2
    //   8: invokevirtual put : (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    //   11: pop
    //   12: aload_0
    //   13: monitorexit
    //   14: return
    //   15: astore_1
    //   16: aload_0
    //   17: monitorexit
    //   18: aload_1
    //   19: athrow
    // Exception table:
    //   from	to	target	type
    //   2	12	15	finally
    //   16	18	15	finally
  }
  
  public void addReadCallback(String paramString, BleReadCallback paramBleReadCallback) {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: getfield bleReadCallbackHashMap : Ljava/util/HashMap;
    //   6: aload_1
    //   7: aload_2
    //   8: invokevirtual put : (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    //   11: pop
    //   12: aload_0
    //   13: monitorexit
    //   14: return
    //   15: astore_1
    //   16: aload_0
    //   17: monitorexit
    //   18: aload_1
    //   19: athrow
    // Exception table:
    //   from	to	target	type
    //   2	12	15	finally
    //   16	18	15	finally
  }
  
  public void addRssiCallback(BleRssiCallback paramBleRssiCallback) {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: aload_1
    //   4: putfield bleRssiCallback : Lcom/clj/fastble/callback/BleRssiCallback;
    //   7: aload_0
    //   8: monitorexit
    //   9: return
    //   10: astore_1
    //   11: aload_0
    //   12: monitorexit
    //   13: aload_1
    //   14: athrow
    // Exception table:
    //   from	to	target	type
    //   2	7	10	finally
    //   11	13	10	finally
  }
  
  public void addWriteCallback(String paramString, BleWriteCallback paramBleWriteCallback) {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: getfield bleWriteCallbackHashMap : Ljava/util/HashMap;
    //   6: aload_1
    //   7: aload_2
    //   8: invokevirtual put : (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    //   11: pop
    //   12: aload_0
    //   13: monitorexit
    //   14: return
    //   15: astore_1
    //   16: aload_0
    //   17: monitorexit
    //   18: aload_1
    //   19: athrow
    // Exception table:
    //   from	to	target	type
    //   2	12	15	finally
    //   16	18	15	finally
  }
  
  public void clearCharacterCallback() {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: getfield bleNotifyCallbackHashMap : Ljava/util/HashMap;
    //   6: invokevirtual clear : ()V
    //   9: aload_0
    //   10: getfield bleIndicateCallbackHashMap : Ljava/util/HashMap;
    //   13: invokevirtual clear : ()V
    //   16: aload_0
    //   17: getfield bleWriteCallbackHashMap : Ljava/util/HashMap;
    //   20: invokevirtual clear : ()V
    //   23: aload_0
    //   24: getfield bleReadCallbackHashMap : Ljava/util/HashMap;
    //   27: invokevirtual clear : ()V
    //   30: aload_0
    //   31: monitorexit
    //   32: return
    //   33: astore_1
    //   34: aload_0
    //   35: monitorexit
    //   36: aload_1
    //   37: athrow
    // Exception table:
    //   from	to	target	type
    //   2	30	33	finally
    //   34	36	33	finally
  }
  
  public BluetoothGatt connect(BleDevice paramBleDevice, boolean paramBoolean, BleGattCallback paramBleGattCallback) {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: aload_1
    //   4: iload_2
    //   5: aload_3
    //   6: iconst_0
    //   7: invokevirtual connect : (Lcom/clj/fastble/data/BleDevice;ZLcom/clj/fastble/callback/BleGattCallback;I)Landroid/bluetooth/BluetoothGatt;
    //   10: astore_1
    //   11: aload_0
    //   12: monitorexit
    //   13: aload_1
    //   14: areturn
    //   15: astore_1
    //   16: aload_0
    //   17: monitorexit
    //   18: aload_1
    //   19: athrow
    // Exception table:
    //   from	to	target	type
    //   2	11	15	finally
    //   16	18	15	finally
  }
  
  public BluetoothGatt connect(BleDevice paramBleDevice, boolean paramBoolean, BleGattCallback paramBleGattCallback, int paramInt) {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: new java/lang/StringBuilder
    //   5: astore #5
    //   7: aload #5
    //   9: ldc 'connect device: '
    //   11: invokespecial <init> : (Ljava/lang/String;)V
    //   14: aload #5
    //   16: aload_1
    //   17: invokevirtual getName : ()Ljava/lang/String;
    //   20: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   23: ldc '\\nmac: '
    //   25: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   28: aload_1
    //   29: invokevirtual getMac : ()Ljava/lang/String;
    //   32: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   35: ldc '\\nautoConnect: '
    //   37: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   40: iload_2
    //   41: invokevirtual append : (Z)Ljava/lang/StringBuilder;
    //   44: ldc '\\ncurrentThread: '
    //   46: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   49: invokestatic currentThread : ()Ljava/lang/Thread;
    //   52: invokevirtual getId : ()J
    //   55: invokevirtual append : (J)Ljava/lang/StringBuilder;
    //   58: ldc '\\nconnectCount:'
    //   60: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   63: iload #4
    //   65: iconst_1
    //   66: iadd
    //   67: invokevirtual append : (I)Ljava/lang/StringBuilder;
    //   70: invokevirtual toString : ()Ljava/lang/String;
    //   73: invokestatic i : (Ljava/lang/String;)V
    //   76: iload #4
    //   78: ifne -> 86
    //   81: aload_0
    //   82: iconst_0
    //   83: putfield connectRetryCount : I
    //   86: aload_0
    //   87: aload_3
    //   88: invokevirtual addConnectGattCallback : (Lcom/clj/fastble/callback/BleGattCallback;)V
    //   91: aload_0
    //   92: getstatic com/clj/fastble/bluetooth/BleBluetooth$LastState.CONNECT_CONNECTING : Lcom/clj/fastble/bluetooth/BleBluetooth$LastState;
    //   95: putfield lastState : Lcom/clj/fastble/bluetooth/BleBluetooth$LastState;
    //   98: aload_1
    //   99: invokevirtual getDevice : ()Landroid/bluetooth/BluetoothDevice;
    //   102: invokestatic getInstance : ()Lcom/clj/fastble/BleManager;
    //   105: invokevirtual getContext : ()Landroid/content/Context;
    //   108: iload_2
    //   109: aload_0
    //   110: getfield coreGattCallback : Landroid/bluetooth/BluetoothGattCallback;
    //   113: iconst_2
    //   114: invokevirtual connectGatt : (Landroid/content/Context;ZLandroid/bluetooth/BluetoothGattCallback;I)Landroid/bluetooth/BluetoothGatt;
    //   117: astore_3
    //   118: aload_0
    //   119: aload_3
    //   120: putfield bluetoothGatt : Landroid/bluetooth/BluetoothGatt;
    //   123: aload_3
    //   124: ifnull -> 172
    //   127: aload_0
    //   128: getfield bleGattCallback : Lcom/clj/fastble/callback/BleGattCallback;
    //   131: astore_1
    //   132: aload_1
    //   133: ifnull -> 140
    //   136: aload_1
    //   137: invokevirtual onStartConnect : ()V
    //   140: aload_0
    //   141: getfield mainHandler : Lcom/clj/fastble/bluetooth/BleBluetooth$MainHandler;
    //   144: invokevirtual obtainMessage : ()Landroid/os/Message;
    //   147: astore_1
    //   148: aload_1
    //   149: bipush #7
    //   151: putfield what : I
    //   154: aload_0
    //   155: getfield mainHandler : Lcom/clj/fastble/bluetooth/BleBluetooth$MainHandler;
    //   158: aload_1
    //   159: invokestatic getInstance : ()Lcom/clj/fastble/BleManager;
    //   162: invokevirtual getConnectOverTime : ()J
    //   165: invokevirtual sendMessageDelayed : (Landroid/os/Message;J)Z
    //   168: pop
    //   169: goto -> 230
    //   172: aload_0
    //   173: invokespecial disconnectGatt : ()V
    //   176: aload_0
    //   177: invokespecial refreshDeviceCache : ()V
    //   180: aload_0
    //   181: invokespecial closeBluetoothGatt : ()V
    //   184: aload_0
    //   185: getstatic com/clj/fastble/bluetooth/BleBluetooth$LastState.CONNECT_FAILURE : Lcom/clj/fastble/bluetooth/BleBluetooth$LastState;
    //   188: putfield lastState : Lcom/clj/fastble/bluetooth/BleBluetooth$LastState;
    //   191: invokestatic getInstance : ()Lcom/clj/fastble/BleManager;
    //   194: invokevirtual getMultipleBluetoothController : ()Lcom/clj/fastble/bluetooth/MultipleBluetoothController;
    //   197: aload_0
    //   198: invokevirtual removeConnectingBle : (Lcom/clj/fastble/bluetooth/BleBluetooth;)V
    //   201: aload_0
    //   202: getfield bleGattCallback : Lcom/clj/fastble/callback/BleGattCallback;
    //   205: astore #5
    //   207: aload #5
    //   209: ifnull -> 230
    //   212: new com/clj/fastble/exception/OtherException
    //   215: astore_3
    //   216: aload_3
    //   217: ldc_w 'GATT connect exception occurred!'
    //   220: invokespecial <init> : (Ljava/lang/String;)V
    //   223: aload #5
    //   225: aload_1
    //   226: aload_3
    //   227: invokevirtual onConnectFail : (Lcom/clj/fastble/data/BleDevice;Lcom/clj/fastble/exception/BleException;)V
    //   230: aload_0
    //   231: getfield bluetoothGatt : Landroid/bluetooth/BluetoothGatt;
    //   234: astore_1
    //   235: aload_0
    //   236: monitorexit
    //   237: aload_1
    //   238: areturn
    //   239: astore_1
    //   240: aload_0
    //   241: monitorexit
    //   242: aload_1
    //   243: athrow
    // Exception table:
    //   from	to	target	type
    //   2	76	239	finally
    //   81	86	239	finally
    //   86	123	239	finally
    //   127	132	239	finally
    //   136	140	239	finally
    //   140	169	239	finally
    //   172	207	239	finally
    //   212	230	239	finally
    //   230	235	239	finally
    //   240	242	239	finally
  }
  
  public void destroy() {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: getstatic com/clj/fastble/bluetooth/BleBluetooth$LastState.CONNECT_IDLE : Lcom/clj/fastble/bluetooth/BleBluetooth$LastState;
    //   6: putfield lastState : Lcom/clj/fastble/bluetooth/BleBluetooth$LastState;
    //   9: aload_0
    //   10: invokespecial disconnectGatt : ()V
    //   13: aload_0
    //   14: invokespecial refreshDeviceCache : ()V
    //   17: aload_0
    //   18: invokespecial closeBluetoothGatt : ()V
    //   21: aload_0
    //   22: invokevirtual removeConnectGattCallback : ()V
    //   25: aload_0
    //   26: invokevirtual removeRssiCallback : ()V
    //   29: aload_0
    //   30: invokevirtual removeMtuChangedCallback : ()V
    //   33: aload_0
    //   34: invokevirtual clearCharacterCallback : ()V
    //   37: aload_0
    //   38: getfield mainHandler : Lcom/clj/fastble/bluetooth/BleBluetooth$MainHandler;
    //   41: aconst_null
    //   42: invokevirtual removeCallbacksAndMessages : (Ljava/lang/Object;)V
    //   45: aload_0
    //   46: monitorexit
    //   47: return
    //   48: astore_1
    //   49: aload_0
    //   50: monitorexit
    //   51: aload_1
    //   52: athrow
    // Exception table:
    //   from	to	target	type
    //   2	45	48	finally
    //   49	51	48	finally
  }
  
  public void disconnect() {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: iconst_1
    //   4: putfield isActiveDisconnect : Z
    //   7: aload_0
    //   8: invokespecial disconnectGatt : ()V
    //   11: aload_0
    //   12: monitorexit
    //   13: return
    //   14: astore_1
    //   15: aload_0
    //   16: monitorexit
    //   17: aload_1
    //   18: athrow
    // Exception table:
    //   from	to	target	type
    //   2	11	14	finally
    //   15	17	14	finally
  }
  
  public BluetoothGatt getBluetoothGatt() {
    return this.bluetoothGatt;
  }
  
  public BleDevice getDevice() {
    return this.bleDevice;
  }
  
  public String getDeviceKey() {
    return this.bleDevice.getKey();
  }
  
  public BleConnector newBleConnector() {
    return new BleConnector(this);
  }
  
  public void removeConnectGattCallback() {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: aconst_null
    //   4: putfield bleGattCallback : Lcom/clj/fastble/callback/BleGattCallback;
    //   7: aload_0
    //   8: monitorexit
    //   9: return
    //   10: astore_1
    //   11: aload_0
    //   12: monitorexit
    //   13: aload_1
    //   14: athrow
    // Exception table:
    //   from	to	target	type
    //   2	7	10	finally
    //   11	13	10	finally
  }
  
  public void removeIndicateCallback(String paramString) {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: getfield bleIndicateCallbackHashMap : Ljava/util/HashMap;
    //   6: aload_1
    //   7: invokevirtual containsKey : (Ljava/lang/Object;)Z
    //   10: ifeq -> 22
    //   13: aload_0
    //   14: getfield bleIndicateCallbackHashMap : Ljava/util/HashMap;
    //   17: aload_1
    //   18: invokevirtual remove : (Ljava/lang/Object;)Ljava/lang/Object;
    //   21: pop
    //   22: aload_0
    //   23: monitorexit
    //   24: return
    //   25: astore_1
    //   26: aload_0
    //   27: monitorexit
    //   28: aload_1
    //   29: athrow
    // Exception table:
    //   from	to	target	type
    //   2	22	25	finally
    //   26	28	25	finally
  }
  
  public void removeMtuChangedCallback() {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: aconst_null
    //   4: putfield bleMtuChangedCallback : Lcom/clj/fastble/callback/BleMtuChangedCallback;
    //   7: aload_0
    //   8: monitorexit
    //   9: return
    //   10: astore_1
    //   11: aload_0
    //   12: monitorexit
    //   13: aload_1
    //   14: athrow
    // Exception table:
    //   from	to	target	type
    //   2	7	10	finally
    //   11	13	10	finally
  }
  
  public void removeNotifyCallback(String paramString) {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: getfield bleNotifyCallbackHashMap : Ljava/util/HashMap;
    //   6: aload_1
    //   7: invokevirtual containsKey : (Ljava/lang/Object;)Z
    //   10: ifeq -> 22
    //   13: aload_0
    //   14: getfield bleNotifyCallbackHashMap : Ljava/util/HashMap;
    //   17: aload_1
    //   18: invokevirtual remove : (Ljava/lang/Object;)Ljava/lang/Object;
    //   21: pop
    //   22: aload_0
    //   23: monitorexit
    //   24: return
    //   25: astore_1
    //   26: aload_0
    //   27: monitorexit
    //   28: aload_1
    //   29: athrow
    // Exception table:
    //   from	to	target	type
    //   2	22	25	finally
    //   26	28	25	finally
  }
  
  public void removeReadCallback(String paramString) {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: getfield bleReadCallbackHashMap : Ljava/util/HashMap;
    //   6: aload_1
    //   7: invokevirtual containsKey : (Ljava/lang/Object;)Z
    //   10: ifeq -> 22
    //   13: aload_0
    //   14: getfield bleReadCallbackHashMap : Ljava/util/HashMap;
    //   17: aload_1
    //   18: invokevirtual remove : (Ljava/lang/Object;)Ljava/lang/Object;
    //   21: pop
    //   22: aload_0
    //   23: monitorexit
    //   24: return
    //   25: astore_1
    //   26: aload_0
    //   27: monitorexit
    //   28: aload_1
    //   29: athrow
    // Exception table:
    //   from	to	target	type
    //   2	22	25	finally
    //   26	28	25	finally
  }
  
  public void removeRssiCallback() {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: aconst_null
    //   4: putfield bleRssiCallback : Lcom/clj/fastble/callback/BleRssiCallback;
    //   7: aload_0
    //   8: monitorexit
    //   9: return
    //   10: astore_1
    //   11: aload_0
    //   12: monitorexit
    //   13: aload_1
    //   14: athrow
    // Exception table:
    //   from	to	target	type
    //   2	7	10	finally
    //   11	13	10	finally
  }
  
  public void removeWriteCallback(String paramString) {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: getfield bleWriteCallbackHashMap : Ljava/util/HashMap;
    //   6: aload_1
    //   7: invokevirtual containsKey : (Ljava/lang/Object;)Z
    //   10: ifeq -> 22
    //   13: aload_0
    //   14: getfield bleWriteCallbackHashMap : Ljava/util/HashMap;
    //   17: aload_1
    //   18: invokevirtual remove : (Ljava/lang/Object;)Ljava/lang/Object;
    //   21: pop
    //   22: aload_0
    //   23: monitorexit
    //   24: return
    //   25: astore_1
    //   26: aload_0
    //   27: monitorexit
    //   28: aload_1
    //   29: athrow
    // Exception table:
    //   from	to	target	type
    //   2	22	25	finally
    //   26	28	25	finally
  }
  
  enum LastState {
    CONNECT_CONNECTED, CONNECT_CONNECTING, CONNECT_DISCONNECT, CONNECT_FAILURE, CONNECT_IDLE;
    
    private static final LastState[] $VALUES;
    
    static {
      LastState lastState4 = new LastState("CONNECT_IDLE", 0);
      CONNECT_IDLE = lastState4;
      LastState lastState5 = new LastState("CONNECT_CONNECTING", 1);
      CONNECT_CONNECTING = lastState5;
      LastState lastState3 = new LastState("CONNECT_CONNECTED", 2);
      CONNECT_CONNECTED = lastState3;
      LastState lastState1 = new LastState("CONNECT_FAILURE", 3);
      CONNECT_FAILURE = lastState1;
      LastState lastState2 = new LastState("CONNECT_DISCONNECT", 4);
      CONNECT_DISCONNECT = lastState2;
      $VALUES = new LastState[] { lastState4, lastState5, lastState3, lastState1, lastState2 };
    }
  }
  
  private final class MainHandler extends Handler {
    final BleBluetooth this$0;
    
    MainHandler(Looper param1Looper) {
      super(param1Looper);
    }
    
    public void handleMessage(Message param1Message) {
      BleBluetooth bleBluetooth;
      BleConnectStateParameter bleConnectStateParameter;
      Message message;
      int i;
      boolean bool;
      switch (param1Message.what) {
        default:
          super.handleMessage(param1Message);
          return;
        case 7:
          BleBluetooth.this.disconnectGatt();
          BleBluetooth.this.refreshDeviceCache();
          BleBluetooth.this.closeBluetoothGatt();
          BleBluetooth.access$502(BleBluetooth.this, BleBluetooth.LastState.CONNECT_FAILURE);
          BleManager.getInstance().getMultipleBluetoothController().removeConnectingBle(BleBluetooth.this);
          if (BleBluetooth.this.bleGattCallback != null)
            BleBluetooth.this.bleGattCallback.onConnectFail(BleBluetooth.this.bleDevice, (BleException)new TimeoutException()); 
          return;
        case 6:
          BleBluetooth.access$502(BleBluetooth.this, BleBluetooth.LastState.CONNECT_CONNECTED);
          BleBluetooth.access$902(BleBluetooth.this, false);
          BleManager.getInstance().getMultipleBluetoothController().removeConnectingBle(BleBluetooth.this);
          BleManager.getInstance().getMultipleBluetoothController().addBleBluetooth(BleBluetooth.this);
          i = ((BleConnectStateParameter)param1Message.obj).getStatus();
          if (BleBluetooth.this.bleGattCallback != null)
            BleBluetooth.this.bleGattCallback.onConnectSuccess(BleBluetooth.this.bleDevice, BleBluetooth.this.bluetoothGatt, i); 
          return;
        case 5:
          BleBluetooth.this.disconnectGatt();
          BleBluetooth.this.refreshDeviceCache();
          BleBluetooth.this.closeBluetoothGatt();
          BleBluetooth.access$502(BleBluetooth.this, BleBluetooth.LastState.CONNECT_FAILURE);
          BleManager.getInstance().getMultipleBluetoothController().removeConnectingBle(BleBluetooth.this);
          if (BleBluetooth.this.bleGattCallback != null)
            BleBluetooth.this.bleGattCallback.onConnectFail(BleBluetooth.this.bleDevice, (BleException)new OtherException("GATT discover services exception occurred!")); 
          return;
        case 4:
          if (BleBluetooth.this.bluetoothGatt != null) {
            if (!BleBluetooth.this.bluetoothGatt.discoverServices()) {
              param1Message = BleBluetooth.this.mainHandler.obtainMessage();
              param1Message.what = 5;
              BleBluetooth.this.mainHandler.sendMessage(param1Message);
            } 
          } else {
            param1Message = BleBluetooth.this.mainHandler.obtainMessage();
            param1Message.what = 5;
            BleBluetooth.this.mainHandler.sendMessage(param1Message);
          } 
          return;
        case 3:
          bleBluetooth = BleBluetooth.this;
          bleBluetooth.connect(bleBluetooth.bleDevice, false, BleBluetooth.this.bleGattCallback, BleBluetooth.this.connectRetryCount);
          return;
        case 2:
          BleBluetooth.access$502(BleBluetooth.this, BleBluetooth.LastState.CONNECT_DISCONNECT);
          BleManager.getInstance().getMultipleBluetoothController().removeBleBluetooth(BleBluetooth.this);
          BleBluetooth.this.disconnect();
          BleBluetooth.this.refreshDeviceCache();
          BleBluetooth.this.closeBluetoothGatt();
          BleBluetooth.this.removeRssiCallback();
          BleBluetooth.this.removeMtuChangedCallback();
          BleBluetooth.this.clearCharacterCallback();
          BleBluetooth.this.mainHandler.removeCallbacksAndMessages(null);
          bleConnectStateParameter = (BleConnectStateParameter)((Message)bleBluetooth).obj;
          bool = bleConnectStateParameter.isActive();
          i = bleConnectStateParameter.getStatus();
          if (BleBluetooth.this.bleGattCallback != null)
            BleBluetooth.this.bleGattCallback.onDisConnected(bool, BleBluetooth.this.bleDevice, BleBluetooth.this.bluetoothGatt, i); 
          return;
        case 1:
          break;
      } 
      BleBluetooth.this.disconnectGatt();
      BleBluetooth.this.refreshDeviceCache();
      BleBluetooth.this.closeBluetoothGatt();
      if (BleBluetooth.this.connectRetryCount < BleManager.getInstance().getReConnectCount()) {
        BleLog.e("Connect fail, try reconnect " + BleManager.getInstance().getReConnectInterval() + " millisecond later");
        BleBluetooth.access$304(BleBluetooth.this);
        message = BleBluetooth.this.mainHandler.obtainMessage();
        message.what = 3;
        BleBluetooth.this.mainHandler.sendMessageDelayed(message, BleManager.getInstance().getReConnectInterval());
      } else {
        BleBluetooth.access$502(BleBluetooth.this, BleBluetooth.LastState.CONNECT_FAILURE);
        BleManager.getInstance().getMultipleBluetoothController().removeConnectingBle(BleBluetooth.this);
        i = ((BleConnectStateParameter)message.obj).getStatus();
        if (BleBluetooth.this.bleGattCallback != null)
          BleBluetooth.this.bleGattCallback.onConnectFail(BleBluetooth.this.bleDevice, (BleException)new ConnectException(BleBluetooth.this.bluetoothGatt, i)); 
      } 
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\clj\fastble\bluetooth\BleBluetooth.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */