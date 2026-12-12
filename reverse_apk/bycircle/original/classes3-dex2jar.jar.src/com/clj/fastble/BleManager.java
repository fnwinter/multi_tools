package com.clj.fastble;

import android.app.Application;
import android.bluetooth.BluetoothAdapter;
import android.bluetooth.BluetoothDevice;
import android.bluetooth.BluetoothGatt;
import android.bluetooth.BluetoothGattCharacteristic;
import android.bluetooth.BluetoothGattService;
import android.bluetooth.BluetoothManager;
import android.bluetooth.le.ScanRecord;
import android.bluetooth.le.ScanResult;
import android.content.Context;
import android.os.Looper;
import com.clj.fastble.bluetooth.BleBluetooth;
import com.clj.fastble.bluetooth.MultipleBluetoothController;
import com.clj.fastble.bluetooth.SplitWriter;
import com.clj.fastble.callback.BleGattCallback;
import com.clj.fastble.callback.BleIndicateCallback;
import com.clj.fastble.callback.BleMtuChangedCallback;
import com.clj.fastble.callback.BleNotifyCallback;
import com.clj.fastble.callback.BleReadCallback;
import com.clj.fastble.callback.BleRssiCallback;
import com.clj.fastble.callback.BleScanAndConnectCallback;
import com.clj.fastble.callback.BleScanCallback;
import com.clj.fastble.callback.BleWriteCallback;
import com.clj.fastble.data.BleDevice;
import com.clj.fastble.data.BleScanState;
import com.clj.fastble.exception.BleException;
import com.clj.fastble.exception.OtherException;
import com.clj.fastble.scan.BleScanRuleConfig;
import com.clj.fastble.scan.BleScanner;
import com.clj.fastble.utils.BleLog;
import java.util.List;
import java.util.UUID;

public class BleManager {
  private static final int DEFAULT_CONNECT_OVER_TIME = 10000;
  
  private static final int DEFAULT_CONNECT_RETRY_COUNT = 0;
  
  private static final int DEFAULT_CONNECT_RETRY_INTERVAL = 5000;
  
  private static final int DEFAULT_MAX_MTU = 512;
  
  private static final int DEFAULT_MAX_MULTIPLE_DEVICE = 7;
  
  private static final int DEFAULT_MTU = 23;
  
  private static final int DEFAULT_OPERATE_TIME = 5000;
  
  public static final int DEFAULT_SCAN_TIME = 10000;
  
  private static final int DEFAULT_WRITE_DATA_SPLIT_COUNT = 20;
  
  private BleScanRuleConfig bleScanRuleConfig;
  
  private BluetoothAdapter bluetoothAdapter;
  
  private BluetoothManager bluetoothManager;
  
  private long connectOverTime = 10000L;
  
  private Application context;
  
  private int maxConnectCount = 7;
  
  private MultipleBluetoothController multipleBluetoothController;
  
  private int operateTimeout = 5000;
  
  private int reConnectCount = 0;
  
  private long reConnectInterval = 5000L;
  
  private int splitWriteNum = 20;
  
  public static BleManager getInstance() {
    return BleManagerHolder.sBleManager;
  }
  
  public void cancelScan() {
    BleScanner.getInstance().stopLeScan();
  }
  
  public void clearCharacterCallback(BleDevice paramBleDevice) {
    BleBluetooth bleBluetooth = getBleBluetooth(paramBleDevice);
    if (bleBluetooth != null)
      bleBluetooth.clearCharacterCallback(); 
  }
  
  public BluetoothGatt connect(BleDevice paramBleDevice, BleGattCallback paramBleGattCallback) {
    if (paramBleGattCallback != null) {
      if (!isBlueEnable()) {
        BleLog.e("Bluetooth not enable!");
        paramBleGattCallback.onConnectFail(paramBleDevice, (BleException)new OtherException("Bluetooth not enable!"));
        return null;
      } 
      if (Looper.myLooper() == null || Looper.myLooper() != Looper.getMainLooper())
        BleLog.w("Be careful: currentThread is not MainThread!"); 
      if (paramBleDevice == null || paramBleDevice.getDevice() == null) {
        paramBleGattCallback.onConnectFail(paramBleDevice, (BleException)new OtherException("Not Found Device Exception Occurred!"));
        return null;
      } 
      return this.multipleBluetoothController.buildConnectingBle(paramBleDevice).connect(paramBleDevice, this.bleScanRuleConfig.isAutoConnect(), paramBleGattCallback);
    } 
    throw new IllegalArgumentException("BleGattCallback can not be Null!");
  }
  
  public BluetoothGatt connect(String paramString, BleGattCallback paramBleGattCallback) {
    return connect(new BleDevice(getBluetoothAdapter().getRemoteDevice(paramString), 0, null, 0L), paramBleGattCallback);
  }
  
  public BleDevice convertBleDevice(BluetoothDevice paramBluetoothDevice) {
    return new BleDevice(paramBluetoothDevice);
  }
  
  public BleDevice convertBleDevice(ScanResult paramScanResult) {
    if (paramScanResult != null) {
      BluetoothDevice bluetoothDevice = paramScanResult.getDevice();
      int i = paramScanResult.getRssi();
      ScanRecord scanRecord = paramScanResult.getScanRecord();
      if (scanRecord != null) {
        byte[] arrayOfByte = scanRecord.getBytes();
      } else {
        scanRecord = null;
      } 
      return new BleDevice(bluetoothDevice, i, (byte[])scanRecord, paramScanResult.getTimestampNanos());
    } 
    throw new IllegalArgumentException("scanResult can not be Null!");
  }
  
  public void destroy() {
    MultipleBluetoothController multipleBluetoothController = this.multipleBluetoothController;
    if (multipleBluetoothController != null)
      multipleBluetoothController.destroy(); 
  }
  
  public void disableBluetooth() {
    BluetoothAdapter bluetoothAdapter = this.bluetoothAdapter;
    if (bluetoothAdapter != null && bluetoothAdapter.isEnabled())
      this.bluetoothAdapter.disable(); 
  }
  
  public void disconnect(BleDevice paramBleDevice) {
    MultipleBluetoothController multipleBluetoothController = this.multipleBluetoothController;
    if (multipleBluetoothController != null)
      multipleBluetoothController.disconnect(paramBleDevice); 
  }
  
  public void disconnectAllDevice() {
    MultipleBluetoothController multipleBluetoothController = this.multipleBluetoothController;
    if (multipleBluetoothController != null)
      multipleBluetoothController.disconnectAllDevice(); 
  }
  
  public void enableBluetooth() {
    BluetoothAdapter bluetoothAdapter = this.bluetoothAdapter;
    if (bluetoothAdapter != null)
      bluetoothAdapter.enable(); 
  }
  
  public BleManager enableLog(boolean paramBoolean) {
    BleLog.isPrint = paramBoolean;
    return this;
  }
  
  public List<BleDevice> getAllConnectedDevice() {
    MultipleBluetoothController multipleBluetoothController = this.multipleBluetoothController;
    return (multipleBluetoothController == null) ? null : multipleBluetoothController.getDeviceList();
  }
  
  public BleBluetooth getBleBluetooth(BleDevice paramBleDevice) {
    MultipleBluetoothController multipleBluetoothController = this.multipleBluetoothController;
    return (multipleBluetoothController != null) ? multipleBluetoothController.getBleBluetooth(paramBleDevice) : null;
  }
  
  public BluetoothAdapter getBluetoothAdapter() {
    return this.bluetoothAdapter;
  }
  
  public BluetoothGatt getBluetoothGatt(BleDevice paramBleDevice) {
    BleBluetooth bleBluetooth = getBleBluetooth(paramBleDevice);
    return (bleBluetooth != null) ? bleBluetooth.getBluetoothGatt() : null;
  }
  
  public List<BluetoothGattCharacteristic> getBluetoothGattCharacteristics(BluetoothGattService paramBluetoothGattService) {
    return paramBluetoothGattService.getCharacteristics();
  }
  
  public List<BluetoothGattService> getBluetoothGattServices(BleDevice paramBleDevice) {
    BluetoothGatt bluetoothGatt = getBluetoothGatt(paramBleDevice);
    return (bluetoothGatt != null) ? bluetoothGatt.getServices() : null;
  }
  
  public BluetoothManager getBluetoothManager() {
    return this.bluetoothManager;
  }
  
  public long getConnectOverTime() {
    return this.connectOverTime;
  }
  
  public int getConnectState(BleDevice paramBleDevice) {
    return (paramBleDevice != null) ? this.bluetoothManager.getConnectionState(paramBleDevice.getDevice(), 7) : 0;
  }
  
  public Context getContext() {
    return (Context)this.context;
  }
  
  public int getMaxConnectCount() {
    return this.maxConnectCount;
  }
  
  public MultipleBluetoothController getMultipleBluetoothController() {
    return this.multipleBluetoothController;
  }
  
  public int getOperateTimeout() {
    return this.operateTimeout;
  }
  
  public int getReConnectCount() {
    return this.reConnectCount;
  }
  
  public long getReConnectInterval() {
    return this.reConnectInterval;
  }
  
  public BleScanRuleConfig getScanRuleConfig() {
    return this.bleScanRuleConfig;
  }
  
  public BleScanState getScanSate() {
    return BleScanner.getInstance().getScanState();
  }
  
  public int getSplitWriteNum() {
    return this.splitWriteNum;
  }
  
  public void indicate(BleDevice paramBleDevice, String paramString1, String paramString2, BleIndicateCallback paramBleIndicateCallback) {
    indicate(paramBleDevice, paramString1, paramString2, false, paramBleIndicateCallback);
  }
  
  public void indicate(BleDevice paramBleDevice, String paramString1, String paramString2, boolean paramBoolean, BleIndicateCallback paramBleIndicateCallback) {
    if (paramBleIndicateCallback != null) {
      BleBluetooth bleBluetooth = this.multipleBluetoothController.getBleBluetooth(paramBleDevice);
      if (bleBluetooth == null) {
        paramBleIndicateCallback.onIndicateFailure((BleException)new OtherException("This device not connect!"));
      } else {
        bleBluetooth.newBleConnector().withUUIDString(paramString1, paramString2).enableCharacteristicIndicate(paramBleIndicateCallback, paramString2, paramBoolean);
      } 
      return;
    } 
    throw new IllegalArgumentException("BleIndicateCallback can not be Null!");
  }
  
  public void init(Application paramApplication) {
    if (this.context == null && paramApplication != null) {
      this.context = paramApplication;
      if (isSupportBle())
        this.bluetoothManager = (BluetoothManager)this.context.getSystemService("bluetooth"); 
      this.bluetoothAdapter = BluetoothAdapter.getDefaultAdapter();
      this.multipleBluetoothController = new MultipleBluetoothController();
      this.bleScanRuleConfig = new BleScanRuleConfig();
    } 
  }
  
  public void initScanRule(BleScanRuleConfig paramBleScanRuleConfig) {
    this.bleScanRuleConfig = paramBleScanRuleConfig;
  }
  
  public boolean isBlueEnable() {
    boolean bool;
    BluetoothAdapter bluetoothAdapter = this.bluetoothAdapter;
    if (bluetoothAdapter != null && bluetoothAdapter.isEnabled()) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public boolean isConnected(BleDevice paramBleDevice) {
    boolean bool;
    if (getConnectState(paramBleDevice) == 2) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public boolean isConnected(String paramString) {
    for (BleDevice bleDevice : getAllConnectedDevice()) {
      if (bleDevice != null && bleDevice.getMac().equals(paramString))
        return true; 
    } 
    return false;
  }
  
  public boolean isSupportBle() {
    return this.context.getApplicationContext().getPackageManager().hasSystemFeature("android.hardware.bluetooth_le");
  }
  
  public void notify(BleDevice paramBleDevice, String paramString1, String paramString2, BleNotifyCallback paramBleNotifyCallback) {
    notify(paramBleDevice, paramString1, paramString2, false, paramBleNotifyCallback);
  }
  
  public void notify(BleDevice paramBleDevice, String paramString1, String paramString2, boolean paramBoolean, BleNotifyCallback paramBleNotifyCallback) {
    if (paramBleNotifyCallback != null) {
      BleBluetooth bleBluetooth = this.multipleBluetoothController.getBleBluetooth(paramBleDevice);
      if (bleBluetooth == null) {
        paramBleNotifyCallback.onNotifyFailure((BleException)new OtherException("This device not connect!"));
      } else {
        bleBluetooth.newBleConnector().withUUIDString(paramString1, paramString2).enableCharacteristicNotify(paramBleNotifyCallback, paramString2, paramBoolean);
      } 
      return;
    } 
    throw new IllegalArgumentException("BleNotifyCallback can not be Null!");
  }
  
  public void read(BleDevice paramBleDevice, String paramString1, String paramString2, BleReadCallback paramBleReadCallback) {
    if (paramBleReadCallback != null) {
      BleBluetooth bleBluetooth = this.multipleBluetoothController.getBleBluetooth(paramBleDevice);
      if (bleBluetooth == null) {
        paramBleReadCallback.onReadFailure((BleException)new OtherException("This device is not connected!"));
      } else {
        bleBluetooth.newBleConnector().withUUIDString(paramString1, paramString2).readCharacteristic(paramBleReadCallback, paramString2);
      } 
      return;
    } 
    throw new IllegalArgumentException("BleReadCallback can not be Null!");
  }
  
  public void readRssi(BleDevice paramBleDevice, BleRssiCallback paramBleRssiCallback) {
    if (paramBleRssiCallback != null) {
      BleBluetooth bleBluetooth = this.multipleBluetoothController.getBleBluetooth(paramBleDevice);
      if (bleBluetooth == null) {
        paramBleRssiCallback.onRssiFailure((BleException)new OtherException("This device is not connected!"));
      } else {
        bleBluetooth.newBleConnector().readRemoteRssi(paramBleRssiCallback);
      } 
      return;
    } 
    throw new IllegalArgumentException("BleRssiCallback can not be Null!");
  }
  
  public void removeConnectGattCallback(BleDevice paramBleDevice) {
    BleBluetooth bleBluetooth = getBleBluetooth(paramBleDevice);
    if (bleBluetooth != null)
      bleBluetooth.removeConnectGattCallback(); 
  }
  
  public void removeIndicateCallback(BleDevice paramBleDevice, String paramString) {
    BleBluetooth bleBluetooth = getBleBluetooth(paramBleDevice);
    if (bleBluetooth != null)
      bleBluetooth.removeIndicateCallback(paramString); 
  }
  
  public void removeMtuChangedCallback(BleDevice paramBleDevice) {
    BleBluetooth bleBluetooth = getBleBluetooth(paramBleDevice);
    if (bleBluetooth != null)
      bleBluetooth.removeMtuChangedCallback(); 
  }
  
  public void removeNotifyCallback(BleDevice paramBleDevice, String paramString) {
    BleBluetooth bleBluetooth = getBleBluetooth(paramBleDevice);
    if (bleBluetooth != null)
      bleBluetooth.removeNotifyCallback(paramString); 
  }
  
  public void removeReadCallback(BleDevice paramBleDevice, String paramString) {
    BleBluetooth bleBluetooth = getBleBluetooth(paramBleDevice);
    if (bleBluetooth != null)
      bleBluetooth.removeReadCallback(paramString); 
  }
  
  public void removeRssiCallback(BleDevice paramBleDevice) {
    BleBluetooth bleBluetooth = getBleBluetooth(paramBleDevice);
    if (bleBluetooth != null)
      bleBluetooth.removeRssiCallback(); 
  }
  
  public void removeWriteCallback(BleDevice paramBleDevice, String paramString) {
    BleBluetooth bleBluetooth = getBleBluetooth(paramBleDevice);
    if (bleBluetooth != null)
      bleBluetooth.removeWriteCallback(paramString); 
  }
  
  public boolean requestConnectionPriority(BleDevice paramBleDevice, int paramInt) {
    BleBluetooth bleBluetooth = this.multipleBluetoothController.getBleBluetooth(paramBleDevice);
    return (bleBluetooth == null) ? false : bleBluetooth.newBleConnector().requestConnectionPriority(paramInt);
  }
  
  public void scan(BleScanCallback paramBleScanCallback) {
    if (paramBleScanCallback != null) {
      if (!isBlueEnable()) {
        BleLog.e("Bluetooth not enable!");
        paramBleScanCallback.onScanStarted(false);
        return;
      } 
      UUID[] arrayOfUUID = this.bleScanRuleConfig.getServiceUuids();
      String[] arrayOfString = this.bleScanRuleConfig.getDeviceNames();
      String str = this.bleScanRuleConfig.getDeviceMac();
      boolean bool = this.bleScanRuleConfig.isFuzzy();
      long l = this.bleScanRuleConfig.getScanTimeOut();
      BleScanner.getInstance().scan(arrayOfUUID, arrayOfString, str, bool, l, paramBleScanCallback);
      return;
    } 
    throw new IllegalArgumentException("BleScanCallback can not be Null!");
  }
  
  public void scanAndConnect(BleScanAndConnectCallback paramBleScanAndConnectCallback) {
    if (paramBleScanAndConnectCallback != null) {
      if (!isBlueEnable()) {
        BleLog.e("Bluetooth not enable!");
        paramBleScanAndConnectCallback.onScanStarted(false);
        return;
      } 
      UUID[] arrayOfUUID = this.bleScanRuleConfig.getServiceUuids();
      String[] arrayOfString = this.bleScanRuleConfig.getDeviceNames();
      String str = this.bleScanRuleConfig.getDeviceMac();
      boolean bool = this.bleScanRuleConfig.isFuzzy();
      long l = this.bleScanRuleConfig.getScanTimeOut();
      BleScanner.getInstance().scanAndConnect(arrayOfUUID, arrayOfString, str, bool, l, paramBleScanAndConnectCallback);
      return;
    } 
    throw new IllegalArgumentException("BleScanAndConnectCallback can not be Null!");
  }
  
  public BleManager setConnectOverTime(long paramLong) {
    long l = paramLong;
    if (paramLong <= 0L)
      l = 100L; 
    this.connectOverTime = l;
    return this;
  }
  
  public BleManager setMaxConnectCount(int paramInt) {
    int i = paramInt;
    if (paramInt > 7)
      i = 7; 
    this.maxConnectCount = i;
    return this;
  }
  
  public void setMtu(BleDevice paramBleDevice, int paramInt, BleMtuChangedCallback paramBleMtuChangedCallback) {
    if (paramBleMtuChangedCallback != null) {
      if (paramInt > 512) {
        BleLog.e("requiredMtu should lower than 512 !");
        paramBleMtuChangedCallback.onSetMTUFailure((BleException)new OtherException("requiredMtu should lower than 512 !"));
        return;
      } 
      if (paramInt < 23) {
        BleLog.e("requiredMtu should higher than 23 !");
        paramBleMtuChangedCallback.onSetMTUFailure((BleException)new OtherException("requiredMtu should higher than 23 !"));
        return;
      } 
      BleBluetooth bleBluetooth = this.multipleBluetoothController.getBleBluetooth(paramBleDevice);
      if (bleBluetooth == null) {
        paramBleMtuChangedCallback.onSetMTUFailure((BleException)new OtherException("This device is not connected!"));
      } else {
        bleBluetooth.newBleConnector().setMtu(paramInt, paramBleMtuChangedCallback);
      } 
      return;
    } 
    throw new IllegalArgumentException("BleMtuChangedCallback can not be Null!");
  }
  
  public BleManager setOperateTimeout(int paramInt) {
    this.operateTimeout = paramInt;
    return this;
  }
  
  public BleManager setReConnectCount(int paramInt) {
    return setReConnectCount(paramInt, 5000L);
  }
  
  public BleManager setReConnectCount(int paramInt, long paramLong) {
    int i = paramInt;
    if (paramInt > 10)
      i = 10; 
    long l = paramLong;
    if (paramLong < 0L)
      l = 0L; 
    this.reConnectCount = i;
    this.reConnectInterval = l;
    return this;
  }
  
  public BleManager setSplitWriteNum(int paramInt) {
    if (paramInt > 0)
      this.splitWriteNum = paramInt; 
    return this;
  }
  
  public boolean stopIndicate(BleDevice paramBleDevice, String paramString1, String paramString2) {
    return stopIndicate(paramBleDevice, paramString1, paramString2, false);
  }
  
  public boolean stopIndicate(BleDevice paramBleDevice, String paramString1, String paramString2, boolean paramBoolean) {
    BleBluetooth bleBluetooth = this.multipleBluetoothController.getBleBluetooth(paramBleDevice);
    if (bleBluetooth == null)
      return false; 
    paramBoolean = bleBluetooth.newBleConnector().withUUIDString(paramString1, paramString2).disableCharacteristicIndicate(paramBoolean);
    if (paramBoolean)
      bleBluetooth.removeIndicateCallback(paramString2); 
    return paramBoolean;
  }
  
  public boolean stopNotify(BleDevice paramBleDevice, String paramString1, String paramString2) {
    return stopNotify(paramBleDevice, paramString1, paramString2, false);
  }
  
  public boolean stopNotify(BleDevice paramBleDevice, String paramString1, String paramString2, boolean paramBoolean) {
    BleBluetooth bleBluetooth = this.multipleBluetoothController.getBleBluetooth(paramBleDevice);
    if (bleBluetooth == null)
      return false; 
    paramBoolean = bleBluetooth.newBleConnector().withUUIDString(paramString1, paramString2).disableCharacteristicNotify(paramBoolean);
    if (paramBoolean)
      bleBluetooth.removeNotifyCallback(paramString2); 
    return paramBoolean;
  }
  
  public void write(BleDevice paramBleDevice, String paramString1, String paramString2, byte[] paramArrayOfbyte, BleWriteCallback paramBleWriteCallback) {
    write(paramBleDevice, paramString1, paramString2, paramArrayOfbyte, true, paramBleWriteCallback);
  }
  
  public void write(BleDevice paramBleDevice, String paramString1, String paramString2, byte[] paramArrayOfbyte, boolean paramBoolean, BleWriteCallback paramBleWriteCallback) {
    write(paramBleDevice, paramString1, paramString2, paramArrayOfbyte, paramBoolean, true, 0L, paramBleWriteCallback);
  }
  
  public void write(BleDevice paramBleDevice, String paramString1, String paramString2, byte[] paramArrayOfbyte, boolean paramBoolean1, boolean paramBoolean2, long paramLong, BleWriteCallback paramBleWriteCallback) {
    if (paramBleWriteCallback != null) {
      if (paramArrayOfbyte == null) {
        BleLog.e("data is Null!");
        paramBleWriteCallback.onWriteFailure((BleException)new OtherException("data is Null!"));
        return;
      } 
      if (paramArrayOfbyte.length > 20 && !paramBoolean1)
        BleLog.w("Be careful: data's length beyond 20! Ensure MTU higher than 23, or use spilt write!"); 
      BleBluetooth bleBluetooth = this.multipleBluetoothController.getBleBluetooth(paramBleDevice);
      if (bleBluetooth == null) {
        paramBleWriteCallback.onWriteFailure((BleException)new OtherException("This device not connect!"));
      } else if (paramBoolean1 && paramArrayOfbyte.length > getSplitWriteNum()) {
        (new SplitWriter()).splitWrite(bleBluetooth, paramString1, paramString2, paramArrayOfbyte, paramBoolean2, paramLong, paramBleWriteCallback);
      } else {
        bleBluetooth.newBleConnector().withUUIDString(paramString1, paramString2).writeCharacteristic(paramArrayOfbyte, paramBleWriteCallback, paramString2);
      } 
      return;
    } 
    throw new IllegalArgumentException("BleWriteCallback can not be Null!");
  }
  
  private static class BleManagerHolder {
    private static final BleManager sBleManager = new BleManager();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\clj\fastble\BleManager.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */