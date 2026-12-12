package com.clj.fastble.bluetooth;

import android.bluetooth.BluetoothGatt;
import android.bluetooth.BluetoothGattCharacteristic;
import android.bluetooth.BluetoothGattDescriptor;
import android.bluetooth.BluetoothGattService;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import com.clj.fastble.BleManager;
import com.clj.fastble.callback.BleIndicateCallback;
import com.clj.fastble.callback.BleMtuChangedCallback;
import com.clj.fastble.callback.BleNotifyCallback;
import com.clj.fastble.callback.BleReadCallback;
import com.clj.fastble.callback.BleRssiCallback;
import com.clj.fastble.callback.BleWriteCallback;
import com.clj.fastble.exception.BleException;
import com.clj.fastble.exception.GattException;
import com.clj.fastble.exception.OtherException;
import com.clj.fastble.exception.TimeoutException;
import java.util.UUID;

public class BleConnector {
  private static final String UUID_CLIENT_CHARACTERISTIC_CONFIG_DESCRIPTOR = "00002902-0000-1000-8000-00805f9b34fb";
  
  private BleBluetooth mBleBluetooth;
  
  private BluetoothGatt mBluetoothGatt;
  
  private BluetoothGattCharacteristic mCharacteristic;
  
  private BluetoothGattService mGattService;
  
  private Handler mHandler;
  
  BleConnector(BleBluetooth paramBleBluetooth) {
    this.mBleBluetooth = paramBleBluetooth;
    this.mBluetoothGatt = paramBleBluetooth.getBluetoothGatt();
    this.mHandler = new Handler(Looper.getMainLooper()) {
        final BleConnector this$0;
        
        public void handleMessage(Message param1Message) {
          byte[] arrayOfByte;
          super.handleMessage(param1Message);
          int i = param1Message.what;
          if (i != 49) {
            BleReadCallback bleReadCallback;
            if (i != 50) {
              byte[] arrayOfByte1;
              if (i != 65) {
                BleRssiCallback bleRssiCallback;
                if (i != 66) {
                  Bundle bundle2;
                  if (i != 81) {
                    BleMtuChangedCallback bleMtuChangedCallback;
                    if (i != 82) {
                      Bundle bundle3;
                      if (i != 97) {
                        BleNotifyCallback bleNotifyCallback;
                        if (i != 98) {
                          byte[] arrayOfByte3;
                          BleIndicateCallback bleIndicateCallback1;
                          byte[] arrayOfByte2;
                          BleIndicateCallback bleIndicateCallback2;
                          BleNotifyCallback bleNotifyCallback1;
                          switch (i) {
                            default:
                              switch (i) {
                                default:
                                  return;
                                case 35:
                                  bleIndicateCallback2 = (BleIndicateCallback)param1Message.obj;
                                  arrayOfByte3 = param1Message.getData().getByteArray("indicate_value");
                                  if (bleIndicateCallback2 != null)
                                    bleIndicateCallback2.onCharacteristicChanged(arrayOfByte3); 
                                case 34:
                                  BleConnector.this.indicateMsgInit();
                                  bleIndicateCallback2 = (BleIndicateCallback)((Message)arrayOfByte3).obj;
                                  i = arrayOfByte3.getData().getInt("indicate_status");
                                  if (bleIndicateCallback2 != null)
                                    if (i == 0) {
                                      bleIndicateCallback2.onIndicateSuccess();
                                    } else {
                                      bleIndicateCallback2.onIndicateFailure((BleException)new GattException(i));
                                    }  
                                case 33:
                                  break;
                              } 
                              bleIndicateCallback1 = (BleIndicateCallback)((Message)arrayOfByte3).obj;
                              if (bleIndicateCallback1 != null)
                                bleIndicateCallback1.onIndicateFailure((BleException)new TimeoutException()); 
                            case 19:
                              bleNotifyCallback1 = (BleNotifyCallback)((Message)bleIndicateCallback1).obj;
                              arrayOfByte2 = bleIndicateCallback1.getData().getByteArray("notify_value");
                              if (bleNotifyCallback1 != null)
                                bleNotifyCallback1.onCharacteristicChanged(arrayOfByte2); 
                            case 18:
                              BleConnector.this.notifyMsgInit();
                              bleNotifyCallback1 = (BleNotifyCallback)((Message)arrayOfByte2).obj;
                              i = arrayOfByte2.getData().getInt("notify_status");
                              if (bleNotifyCallback1 != null) {
                                if (i == 0)
                                  bleNotifyCallback1.onNotifySuccess(); 
                                bleNotifyCallback1.onNotifyFailure((BleException)new GattException(i));
                              } 
                            case 17:
                              break;
                          } 
                          bleNotifyCallback = (BleNotifyCallback)((Message)arrayOfByte2).obj;
                          if (bleNotifyCallback != null)
                            bleNotifyCallback.onNotifyFailure((BleException)new TimeoutException()); 
                        } 
                        BleConnector.this.mtuChangedMsgInit();
                        BleMtuChangedCallback bleMtuChangedCallback1 = (BleMtuChangedCallback)((Message)bleNotifyCallback).obj;
                        bundle3 = bleNotifyCallback.getData();
                        int k = bundle3.getInt("mtu_status");
                        i = bundle3.getInt("mtu_value");
                        if (bleMtuChangedCallback1 != null) {
                          if (k == 0)
                            bleMtuChangedCallback1.onMtuChanged(i); 
                          bleMtuChangedCallback1.onSetMTUFailure((BleException)new GattException(k));
                        } 
                      } 
                      bleMtuChangedCallback = (BleMtuChangedCallback)((Message)bundle3).obj;
                      if (bleMtuChangedCallback != null)
                        bleMtuChangedCallback.onSetMTUFailure((BleException)new TimeoutException()); 
                    } 
                    BleConnector.this.rssiMsgInit();
                    BleRssiCallback bleRssiCallback1 = (BleRssiCallback)((Message)bleMtuChangedCallback).obj;
                    bundle2 = bleMtuChangedCallback.getData();
                    int j = bundle2.getInt("rssi_status");
                    i = bundle2.getInt("rssi_value");
                    if (bleRssiCallback1 != null) {
                      if (j == 0)
                        bleRssiCallback1.onRssiSuccess(i); 
                      bleRssiCallback1.onRssiFailure((BleException)new GattException(j));
                    } 
                  } 
                  bleRssiCallback = (BleRssiCallback)((Message)bundle2).obj;
                  if (bleRssiCallback != null)
                    bleRssiCallback.onRssiFailure((BleException)new TimeoutException()); 
                } 
                BleConnector.this.readMsgInit();
                BleReadCallback bleReadCallback1 = (BleReadCallback)((Message)bleRssiCallback).obj;
                Bundle bundle1 = bleRssiCallback.getData();
                i = bundle1.getInt("read_status");
                arrayOfByte1 = bundle1.getByteArray("read_value");
                if (bleReadCallback1 != null) {
                  if (i == 0)
                    bleReadCallback1.onReadSuccess(arrayOfByte1); 
                  bleReadCallback1.onReadFailure((BleException)new GattException(i));
                } 
              } 
              bleReadCallback = (BleReadCallback)((Message)arrayOfByte1).obj;
              if (bleReadCallback != null)
                bleReadCallback.onReadFailure((BleException)new TimeoutException()); 
            } 
            BleConnector.this.writeMsgInit();
            BleWriteCallback bleWriteCallback1 = (BleWriteCallback)((Message)bleReadCallback).obj;
            Bundle bundle = bleReadCallback.getData();
            i = bundle.getInt("write_status");
            arrayOfByte = bundle.getByteArray("write_value");
            if (bleWriteCallback1 != null) {
              if (i == 0)
                bleWriteCallback1.onWriteSuccess(1, 1, arrayOfByte); 
              bleWriteCallback1.onWriteFailure((BleException)new GattException(i));
            } 
          } 
          BleWriteCallback bleWriteCallback = (BleWriteCallback)((Message)arrayOfByte).obj;
          if (bleWriteCallback != null)
            bleWriteCallback.onWriteFailure((BleException)new TimeoutException()); 
        }
      };
  }
  
  private UUID formUUID(String paramString) {
    UUID uUID;
    if (paramString == null) {
      paramString = null;
    } else {
      uUID = UUID.fromString(paramString);
    } 
    return uUID;
  }
  
  private void handleCharacteristicIndicateCallback(BleIndicateCallback paramBleIndicateCallback, String paramString) {
    if (paramBleIndicateCallback != null) {
      indicateMsgInit();
      paramBleIndicateCallback.setKey(paramString);
      paramBleIndicateCallback.setHandler(this.mHandler);
      this.mBleBluetooth.addIndicateCallback(paramString, paramBleIndicateCallback);
      Handler handler = this.mHandler;
      handler.sendMessageDelayed(handler.obtainMessage(33, paramBleIndicateCallback), BleManager.getInstance().getOperateTimeout());
    } 
  }
  
  private void handleCharacteristicNotifyCallback(BleNotifyCallback paramBleNotifyCallback, String paramString) {
    if (paramBleNotifyCallback != null) {
      notifyMsgInit();
      paramBleNotifyCallback.setKey(paramString);
      paramBleNotifyCallback.setHandler(this.mHandler);
      this.mBleBluetooth.addNotifyCallback(paramString, paramBleNotifyCallback);
      Handler handler = this.mHandler;
      handler.sendMessageDelayed(handler.obtainMessage(17, paramBleNotifyCallback), BleManager.getInstance().getOperateTimeout());
    } 
  }
  
  private void handleCharacteristicReadCallback(BleReadCallback paramBleReadCallback, String paramString) {
    if (paramBleReadCallback != null) {
      readMsgInit();
      paramBleReadCallback.setKey(paramString);
      paramBleReadCallback.setHandler(this.mHandler);
      this.mBleBluetooth.addReadCallback(paramString, paramBleReadCallback);
      Handler handler = this.mHandler;
      handler.sendMessageDelayed(handler.obtainMessage(65, paramBleReadCallback), BleManager.getInstance().getOperateTimeout());
    } 
  }
  
  private void handleCharacteristicWriteCallback(BleWriteCallback paramBleWriteCallback, String paramString) {
    if (paramBleWriteCallback != null) {
      writeMsgInit();
      paramBleWriteCallback.setKey(paramString);
      paramBleWriteCallback.setHandler(this.mHandler);
      this.mBleBluetooth.addWriteCallback(paramString, paramBleWriteCallback);
      Handler handler = this.mHandler;
      handler.sendMessageDelayed(handler.obtainMessage(49, paramBleWriteCallback), BleManager.getInstance().getOperateTimeout());
    } 
  }
  
  private void handleRSSIReadCallback(BleRssiCallback paramBleRssiCallback) {
    if (paramBleRssiCallback != null) {
      rssiMsgInit();
      paramBleRssiCallback.setHandler(this.mHandler);
      this.mBleBluetooth.addRssiCallback(paramBleRssiCallback);
      Handler handler = this.mHandler;
      handler.sendMessageDelayed(handler.obtainMessage(81, paramBleRssiCallback), BleManager.getInstance().getOperateTimeout());
    } 
  }
  
  private void handleSetMtuCallback(BleMtuChangedCallback paramBleMtuChangedCallback) {
    if (paramBleMtuChangedCallback != null) {
      mtuChangedMsgInit();
      paramBleMtuChangedCallback.setHandler(this.mHandler);
      this.mBleBluetooth.addMtuChangedCallback(paramBleMtuChangedCallback);
      Handler handler = this.mHandler;
      handler.sendMessageDelayed(handler.obtainMessage(97, paramBleMtuChangedCallback), BleManager.getInstance().getOperateTimeout());
    } 
  }
  
  private boolean setCharacteristicIndication(BluetoothGatt paramBluetoothGatt, BluetoothGattCharacteristic paramBluetoothGattCharacteristic, boolean paramBoolean1, boolean paramBoolean2, BleIndicateCallback paramBleIndicateCallback) {
    BluetoothGattDescriptor bluetoothGattDescriptor;
    byte[] arrayOfByte;
    if (paramBluetoothGatt == null || paramBluetoothGattCharacteristic == null) {
      indicateMsgInit();
      if (paramBleIndicateCallback != null)
        paramBleIndicateCallback.onIndicateFailure((BleException)new OtherException("gatt or characteristic equal null")); 
      return false;
    } 
    if (!paramBluetoothGatt.setCharacteristicNotification(paramBluetoothGattCharacteristic, paramBoolean2)) {
      indicateMsgInit();
      if (paramBleIndicateCallback != null)
        paramBleIndicateCallback.onIndicateFailure((BleException)new OtherException("gatt setCharacteristicNotification fail")); 
      return false;
    } 
    if (paramBoolean1) {
      bluetoothGattDescriptor = paramBluetoothGattCharacteristic.getDescriptor(paramBluetoothGattCharacteristic.getUuid());
    } else {
      bluetoothGattDescriptor = bluetoothGattDescriptor.getDescriptor(formUUID("00002902-0000-1000-8000-00805f9b34fb"));
    } 
    if (bluetoothGattDescriptor == null) {
      indicateMsgInit();
      if (paramBleIndicateCallback != null)
        paramBleIndicateCallback.onIndicateFailure((BleException)new OtherException("descriptor equals null")); 
      return false;
    } 
    if (paramBoolean2) {
      arrayOfByte = BluetoothGattDescriptor.ENABLE_INDICATION_VALUE;
    } else {
      arrayOfByte = BluetoothGattDescriptor.DISABLE_NOTIFICATION_VALUE;
    } 
    bluetoothGattDescriptor.setValue(arrayOfByte);
    paramBoolean1 = paramBluetoothGatt.writeDescriptor(bluetoothGattDescriptor);
    if (!paramBoolean1) {
      indicateMsgInit();
      if (paramBleIndicateCallback != null)
        paramBleIndicateCallback.onIndicateFailure((BleException)new OtherException("gatt writeDescriptor fail")); 
    } 
    return paramBoolean1;
  }
  
  private boolean setCharacteristicNotification(BluetoothGatt paramBluetoothGatt, BluetoothGattCharacteristic paramBluetoothGattCharacteristic, boolean paramBoolean1, boolean paramBoolean2, BleNotifyCallback paramBleNotifyCallback) {
    BluetoothGattDescriptor bluetoothGattDescriptor;
    byte[] arrayOfByte;
    if (paramBluetoothGatt == null || paramBluetoothGattCharacteristic == null) {
      notifyMsgInit();
      if (paramBleNotifyCallback != null)
        paramBleNotifyCallback.onNotifyFailure((BleException)new OtherException("gatt or characteristic equal null")); 
      return false;
    } 
    if (!paramBluetoothGatt.setCharacteristicNotification(paramBluetoothGattCharacteristic, paramBoolean2)) {
      notifyMsgInit();
      if (paramBleNotifyCallback != null)
        paramBleNotifyCallback.onNotifyFailure((BleException)new OtherException("gatt setCharacteristicNotification fail")); 
      return false;
    } 
    if (paramBoolean1) {
      bluetoothGattDescriptor = paramBluetoothGattCharacteristic.getDescriptor(paramBluetoothGattCharacteristic.getUuid());
    } else {
      bluetoothGattDescriptor = bluetoothGattDescriptor.getDescriptor(formUUID("00002902-0000-1000-8000-00805f9b34fb"));
    } 
    if (bluetoothGattDescriptor == null) {
      notifyMsgInit();
      if (paramBleNotifyCallback != null)
        paramBleNotifyCallback.onNotifyFailure((BleException)new OtherException("descriptor equals null")); 
      return false;
    } 
    if (paramBoolean2) {
      arrayOfByte = BluetoothGattDescriptor.ENABLE_NOTIFICATION_VALUE;
    } else {
      arrayOfByte = BluetoothGattDescriptor.DISABLE_NOTIFICATION_VALUE;
    } 
    bluetoothGattDescriptor.setValue(arrayOfByte);
    paramBoolean1 = paramBluetoothGatt.writeDescriptor(bluetoothGattDescriptor);
    if (!paramBoolean1) {
      notifyMsgInit();
      if (paramBleNotifyCallback != null)
        paramBleNotifyCallback.onNotifyFailure((BleException)new OtherException("gatt writeDescriptor fail")); 
    } 
    return paramBoolean1;
  }
  
  private BleConnector withUUID(UUID paramUUID1, UUID paramUUID2) {
    if (paramUUID1 != null) {
      BluetoothGatt bluetoothGatt = this.mBluetoothGatt;
      if (bluetoothGatt != null)
        this.mGattService = bluetoothGatt.getService(paramUUID1); 
    } 
    BluetoothGattService bluetoothGattService = this.mGattService;
    if (bluetoothGattService != null && paramUUID2 != null)
      this.mCharacteristic = bluetoothGattService.getCharacteristic(paramUUID2); 
    return this;
  }
  
  public boolean disableCharacteristicIndicate(boolean paramBoolean) {
    BluetoothGattCharacteristic bluetoothGattCharacteristic = this.mCharacteristic;
    return (bluetoothGattCharacteristic != null && (bluetoothGattCharacteristic.getProperties() | 0x10) > 0) ? setCharacteristicIndication(this.mBluetoothGatt, this.mCharacteristic, paramBoolean, false, null) : false;
  }
  
  public boolean disableCharacteristicNotify(boolean paramBoolean) {
    BluetoothGattCharacteristic bluetoothGattCharacteristic = this.mCharacteristic;
    return (bluetoothGattCharacteristic != null && (bluetoothGattCharacteristic.getProperties() | 0x10) > 0) ? setCharacteristicNotification(this.mBluetoothGatt, this.mCharacteristic, paramBoolean, false, null) : false;
  }
  
  public void enableCharacteristicIndicate(BleIndicateCallback paramBleIndicateCallback, String paramString, boolean paramBoolean) {
    BluetoothGattCharacteristic bluetoothGattCharacteristic = this.mCharacteristic;
    if (bluetoothGattCharacteristic != null && (bluetoothGattCharacteristic.getProperties() | 0x10) > 0) {
      handleCharacteristicIndicateCallback(paramBleIndicateCallback, paramString);
      setCharacteristicIndication(this.mBluetoothGatt, this.mCharacteristic, paramBoolean, true, paramBleIndicateCallback);
    } else if (paramBleIndicateCallback != null) {
      paramBleIndicateCallback.onIndicateFailure((BleException)new OtherException("this characteristic not support indicate!"));
    } 
  }
  
  public void enableCharacteristicNotify(BleNotifyCallback paramBleNotifyCallback, String paramString, boolean paramBoolean) {
    BluetoothGattCharacteristic bluetoothGattCharacteristic = this.mCharacteristic;
    if (bluetoothGattCharacteristic != null && (bluetoothGattCharacteristic.getProperties() | 0x10) > 0) {
      handleCharacteristicNotifyCallback(paramBleNotifyCallback, paramString);
      setCharacteristicNotification(this.mBluetoothGatt, this.mCharacteristic, paramBoolean, true, paramBleNotifyCallback);
    } else if (paramBleNotifyCallback != null) {
      paramBleNotifyCallback.onNotifyFailure((BleException)new OtherException("this characteristic not support notify!"));
    } 
  }
  
  public void indicateMsgInit() {
    this.mHandler.removeMessages(33);
  }
  
  public void mtuChangedMsgInit() {
    this.mHandler.removeMessages(97);
  }
  
  public void notifyMsgInit() {
    this.mHandler.removeMessages(17);
  }
  
  public void readCharacteristic(BleReadCallback paramBleReadCallback, String paramString) {
    BluetoothGattCharacteristic bluetoothGattCharacteristic = this.mCharacteristic;
    if (bluetoothGattCharacteristic != null && (bluetoothGattCharacteristic.getProperties() & 0x2) > 0) {
      handleCharacteristicReadCallback(paramBleReadCallback, paramString);
      if (!this.mBluetoothGatt.readCharacteristic(this.mCharacteristic)) {
        readMsgInit();
        if (paramBleReadCallback != null)
          paramBleReadCallback.onReadFailure((BleException)new OtherException("gatt readCharacteristic fail")); 
      } 
    } else if (paramBleReadCallback != null) {
      paramBleReadCallback.onReadFailure((BleException)new OtherException("this characteristic not support read!"));
    } 
  }
  
  public void readMsgInit() {
    this.mHandler.removeMessages(65);
  }
  
  public void readRemoteRssi(BleRssiCallback paramBleRssiCallback) {
    handleRSSIReadCallback(paramBleRssiCallback);
    if (!this.mBluetoothGatt.readRemoteRssi()) {
      rssiMsgInit();
      if (paramBleRssiCallback != null)
        paramBleRssiCallback.onRssiFailure((BleException)new OtherException("gatt readRemoteRssi fail")); 
    } 
  }
  
  public boolean requestConnectionPriority(int paramInt) {
    return this.mBluetoothGatt.requestConnectionPriority(paramInt);
  }
  
  public void rssiMsgInit() {
    this.mHandler.removeMessages(81);
  }
  
  public void setMtu(int paramInt, BleMtuChangedCallback paramBleMtuChangedCallback) {
    handleSetMtuCallback(paramBleMtuChangedCallback);
    if (!this.mBluetoothGatt.requestMtu(paramInt)) {
      mtuChangedMsgInit();
      if (paramBleMtuChangedCallback != null)
        paramBleMtuChangedCallback.onSetMTUFailure((BleException)new OtherException("gatt requestMtu fail")); 
    } 
  }
  
  public BleConnector withUUIDString(String paramString1, String paramString2) {
    return withUUID(formUUID(paramString1), formUUID(paramString2));
  }
  
  public void writeCharacteristic(byte[] paramArrayOfbyte, BleWriteCallback paramBleWriteCallback, String paramString) {
    if (paramArrayOfbyte == null || paramArrayOfbyte.length <= 0) {
      if (paramBleWriteCallback != null)
        paramBleWriteCallback.onWriteFailure((BleException)new OtherException("the data to be written is empty")); 
      return;
    } 
    BluetoothGattCharacteristic bluetoothGattCharacteristic = this.mCharacteristic;
    if (bluetoothGattCharacteristic == null || (bluetoothGattCharacteristic.getProperties() & 0xC) == 0) {
      if (paramBleWriteCallback != null)
        paramBleWriteCallback.onWriteFailure((BleException)new OtherException("this characteristic not support write!")); 
      return;
    } 
    if (this.mCharacteristic.setValue(paramArrayOfbyte)) {
      handleCharacteristicWriteCallback(paramBleWriteCallback, paramString);
      if (!this.mBluetoothGatt.writeCharacteristic(this.mCharacteristic)) {
        writeMsgInit();
        if (paramBleWriteCallback != null)
          paramBleWriteCallback.onWriteFailure((BleException)new OtherException("gatt writeCharacteristic fail")); 
      } 
    } else if (paramBleWriteCallback != null) {
      paramBleWriteCallback.onWriteFailure((BleException)new OtherException("Updates the locally stored value of this characteristic fail"));
    } 
  }
  
  public void writeMsgInit() {
    this.mHandler.removeMessages(49);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\clj\fastble\bluetooth\BleConnector.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */