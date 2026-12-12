package com.clj.fastble.callback;

import android.bluetooth.BluetoothGatt;
import android.bluetooth.BluetoothGattCallback;
import com.clj.fastble.data.BleDevice;
import com.clj.fastble.exception.BleException;

public abstract class BleGattCallback extends BluetoothGattCallback {
  public abstract void onConnectFail(BleDevice paramBleDevice, BleException paramBleException);
  
  public abstract void onConnectSuccess(BleDevice paramBleDevice, BluetoothGatt paramBluetoothGatt, int paramInt);
  
  public abstract void onDisConnected(boolean paramBoolean, BleDevice paramBleDevice, BluetoothGatt paramBluetoothGatt, int paramInt);
  
  public abstract void onStartConnect();
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\clj\fastble\callback\BleGattCallback.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */