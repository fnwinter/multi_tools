package com.clj.fastble.exception;

import android.bluetooth.BluetoothGatt;

public class ConnectException extends BleException {
  private BluetoothGatt bluetoothGatt;
  
  private int gattStatus;
  
  public ConnectException(BluetoothGatt paramBluetoothGatt, int paramInt) {
    super(101, "Gatt Exception Occurred! ");
    this.bluetoothGatt = paramBluetoothGatt;
    this.gattStatus = paramInt;
  }
  
  public BluetoothGatt getBluetoothGatt() {
    return this.bluetoothGatt;
  }
  
  public int getGattStatus() {
    return this.gattStatus;
  }
  
  public ConnectException setBluetoothGatt(BluetoothGatt paramBluetoothGatt) {
    this.bluetoothGatt = paramBluetoothGatt;
    return this;
  }
  
  public ConnectException setGattStatus(int paramInt) {
    this.gattStatus = paramInt;
    return this;
  }
  
  public String toString() {
    return "ConnectException{gattStatus=" + this.gattStatus + ", bluetoothGatt=" + this.bluetoothGatt + "} " + super.toString();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\clj\fastble\exception\ConnectException.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */