package com.clj.fastble.data;

import android.bluetooth.BluetoothDevice;
import android.os.Parcel;
import android.os.Parcelable;

public class BleDevice implements Parcelable {
  public static final Parcelable.Creator<BleDevice> CREATOR = new Parcelable.Creator<BleDevice>() {
      public BleDevice createFromParcel(Parcel param1Parcel) {
        return new BleDevice(param1Parcel);
      }
      
      public BleDevice[] newArray(int param1Int) {
        return new BleDevice[param1Int];
      }
    };
  
  private BluetoothDevice mDevice;
  
  private int mRssi;
  
  private byte[] mScanRecord;
  
  private long mTimestampNanos;
  
  public BleDevice(BluetoothDevice paramBluetoothDevice) {
    this.mDevice = paramBluetoothDevice;
  }
  
  public BleDevice(BluetoothDevice paramBluetoothDevice, int paramInt, byte[] paramArrayOfbyte, long paramLong) {
    this.mDevice = paramBluetoothDevice;
    this.mScanRecord = paramArrayOfbyte;
    this.mRssi = paramInt;
    this.mTimestampNanos = paramLong;
  }
  
  protected BleDevice(Parcel paramParcel) {
    this.mDevice = (BluetoothDevice)paramParcel.readParcelable(BluetoothDevice.class.getClassLoader());
    this.mScanRecord = paramParcel.createByteArray();
    this.mRssi = paramParcel.readInt();
    this.mTimestampNanos = paramParcel.readLong();
  }
  
  public int describeContents() {
    return 0;
  }
  
  public BluetoothDevice getDevice() {
    return this.mDevice;
  }
  
  public String getKey() {
    return (this.mDevice != null) ? (this.mDevice.getName() + this.mDevice.getAddress()) : "";
  }
  
  public String getMac() {
    BluetoothDevice bluetoothDevice = this.mDevice;
    return (bluetoothDevice != null) ? bluetoothDevice.getAddress() : null;
  }
  
  public String getName() {
    BluetoothDevice bluetoothDevice = this.mDevice;
    return (bluetoothDevice != null) ? bluetoothDevice.getName() : null;
  }
  
  public int getRssi() {
    return this.mRssi;
  }
  
  public byte[] getScanRecord() {
    return this.mScanRecord;
  }
  
  public long getTimestampNanos() {
    return this.mTimestampNanos;
  }
  
  public void setDevice(BluetoothDevice paramBluetoothDevice) {
    this.mDevice = paramBluetoothDevice;
  }
  
  public void setRssi(int paramInt) {
    this.mRssi = paramInt;
  }
  
  public void setScanRecord(byte[] paramArrayOfbyte) {
    this.mScanRecord = paramArrayOfbyte;
  }
  
  public void setTimestampNanos(long paramLong) {
    this.mTimestampNanos = paramLong;
  }
  
  public void writeToParcel(Parcel paramParcel, int paramInt) {
    paramParcel.writeParcelable((Parcelable)this.mDevice, paramInt);
    paramParcel.writeByteArray(this.mScanRecord);
    paramParcel.writeInt(this.mRssi);
    paramParcel.writeLong(this.mTimestampNanos);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\clj\fastble\data\BleDevice.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */