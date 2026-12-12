package com.clj.fastble.scan;

import android.bluetooth.BluetoothAdapter;
import android.bluetooth.BluetoothDevice;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.Looper;
import android.os.Message;
import android.text.TextUtils;
import com.clj.fastble.callback.BleScanPresenterImp;
import com.clj.fastble.data.BleDevice;
import com.clj.fastble.utils.BleLog;
import com.clj.fastble.utils.HexUtil;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.concurrent.atomic.AtomicBoolean;

public abstract class BleScanPresenter implements BluetoothAdapter.LeScanCallback {
  private final List<BleDevice> mBleDeviceList = new ArrayList<>();
  
  private BleScanPresenterImp mBleScanPresenterImp;
  
  private String mDeviceMac;
  
  private String[] mDeviceNames;
  
  private boolean mFuzzy;
  
  private Handler mHandler;
  
  private HandlerThread mHandlerThread;
  
  private boolean mHandling;
  
  private final Handler mMainHandler = new Handler(Looper.getMainLooper());
  
  private boolean mNeedConnect;
  
  private long mScanTimeout;
  
  private void checkDevice(BleDevice paramBleDevice) {
    if (TextUtils.isEmpty(this.mDeviceMac)) {
      String[] arrayOfString1 = this.mDeviceNames;
      if (arrayOfString1 == null || arrayOfString1.length < 1) {
        correctDeviceAndNextStep(paramBleDevice);
        return;
      } 
    } 
    if (!TextUtils.isEmpty(this.mDeviceMac) && !this.mDeviceMac.equalsIgnoreCase(paramBleDevice.getMac()))
      return; 
    String[] arrayOfString = this.mDeviceNames;
    if (arrayOfString != null && arrayOfString.length > 0) {
      byte b = 0;
      AtomicBoolean atomicBoolean = new AtomicBoolean(false);
      String[] arrayOfString1 = this.mDeviceNames;
      int i = arrayOfString1.length;
      while (b < i) {
        String str3 = arrayOfString1[b];
        String str2 = paramBleDevice.getName();
        String str1 = str2;
        if (str2 == null)
          str1 = ""; 
        if (this.mFuzzy ? str1.contains(str3) : str1.equals(str3))
          atomicBoolean.set(true); 
        b++;
      } 
      if (!atomicBoolean.get())
        return; 
    } 
    correctDeviceAndNextStep(paramBleDevice);
  }
  
  private void correctDeviceAndNextStep(final BleDevice bleDevice) {
    if (this.mNeedConnect) {
      BleLog.i("devices detected  ------  name:" + bleDevice.getName() + "  mac:" + bleDevice.getMac() + "  Rssi:" + bleDevice.getRssi() + "  scanRecord:" + HexUtil.formatHexString(bleDevice.getScanRecord()));
      this.mBleDeviceList.add(bleDevice);
      this.mMainHandler.post(new Runnable() {
            final BleScanPresenter this$0;
            
            public void run() {
              BleScanner.getInstance().stopLeScan();
            }
          });
    } else {
      AtomicBoolean atomicBoolean = new AtomicBoolean(false);
      Iterator<BleDevice> iterator = this.mBleDeviceList.iterator();
      while (iterator.hasNext()) {
        if (((BleDevice)iterator.next()).getDevice().equals(bleDevice.getDevice()))
          atomicBoolean.set(true); 
      } 
      if (!atomicBoolean.get()) {
        BleLog.i("device detected  ------  name: " + bleDevice.getName() + "  mac: " + bleDevice.getMac() + "  Rssi: " + bleDevice.getRssi() + "  scanRecord: " + HexUtil.formatHexString(bleDevice.getScanRecord(), true));
        this.mBleDeviceList.add(bleDevice);
        this.mMainHandler.post(new Runnable() {
              final BleScanPresenter this$0;
              
              final BleDevice val$bleDevice;
              
              public void run() {
                BleScanPresenter.this.onScanning(bleDevice);
              }
            });
      } 
    } 
  }
  
  private void handleResult(final BleDevice bleDevice) {
    this.mMainHandler.post(new Runnable() {
          final BleScanPresenter this$0;
          
          final BleDevice val$bleDevice;
          
          public void run() {
            BleScanPresenter.this.onLeScan(bleDevice);
          }
        });
    checkDevice(bleDevice);
  }
  
  public BleScanPresenterImp getBleScanPresenterImp() {
    return this.mBleScanPresenterImp;
  }
  
  public boolean ismNeedConnect() {
    return this.mNeedConnect;
  }
  
  public final void notifyScanStarted(final boolean success) {
    this.mBleDeviceList.clear();
    removeHandlerMsg();
    if (success && this.mScanTimeout > 0L)
      this.mMainHandler.postDelayed(new Runnable() {
            final BleScanPresenter this$0;
            
            public void run() {
              BleScanner.getInstance().stopLeScan();
            }
          },  this.mScanTimeout); 
    this.mMainHandler.post(new Runnable() {
          final BleScanPresenter this$0;
          
          final boolean val$success;
          
          public void run() {
            BleScanPresenter.this.onScanStarted(success);
          }
        });
  }
  
  public final void notifyScanStopped() {
    this.mHandling = false;
    this.mHandlerThread.quit();
    removeHandlerMsg();
    this.mMainHandler.post(new Runnable() {
          final BleScanPresenter this$0;
          
          public void run() {
            BleScanPresenter bleScanPresenter = BleScanPresenter.this;
            bleScanPresenter.onScanFinished(bleScanPresenter.mBleDeviceList);
          }
        });
  }
  
  public void onLeScan(BluetoothDevice paramBluetoothDevice, int paramInt, byte[] paramArrayOfbyte) {
    if (paramBluetoothDevice == null)
      return; 
    if (!this.mHandling)
      return; 
    Message message = this.mHandler.obtainMessage();
    message.what = 0;
    message.obj = new BleDevice(paramBluetoothDevice, paramInt, paramArrayOfbyte, System.currentTimeMillis());
    this.mHandler.sendMessage(message);
  }
  
  public abstract void onLeScan(BleDevice paramBleDevice);
  
  public abstract void onScanFinished(List<BleDevice> paramList);
  
  public abstract void onScanStarted(boolean paramBoolean);
  
  public abstract void onScanning(BleDevice paramBleDevice);
  
  public void prepare(String[] paramArrayOfString, String paramString, boolean paramBoolean1, boolean paramBoolean2, long paramLong, BleScanPresenterImp paramBleScanPresenterImp) {
    this.mDeviceNames = paramArrayOfString;
    this.mDeviceMac = paramString;
    this.mFuzzy = paramBoolean1;
    this.mNeedConnect = paramBoolean2;
    this.mScanTimeout = paramLong;
    this.mBleScanPresenterImp = paramBleScanPresenterImp;
    HandlerThread handlerThread = new HandlerThread("BleScanPresenter");
    this.mHandlerThread = handlerThread;
    handlerThread.start();
    this.mHandler = new ScanHandler(this.mHandlerThread.getLooper(), this);
    this.mHandling = true;
  }
  
  public final void removeHandlerMsg() {
    this.mMainHandler.removeCallbacksAndMessages(null);
    this.mHandler.removeCallbacksAndMessages(null);
  }
  
  private static final class ScanHandler extends Handler {
    private final WeakReference<BleScanPresenter> mBleScanPresenter;
    
    ScanHandler(Looper param1Looper, BleScanPresenter param1BleScanPresenter) {
      super(param1Looper);
      this.mBleScanPresenter = new WeakReference<>(param1BleScanPresenter);
    }
    
    public void handleMessage(Message param1Message) {
      BleScanPresenter bleScanPresenter = this.mBleScanPresenter.get();
      if (bleScanPresenter != null && param1Message.what == 0) {
        BleDevice bleDevice = (BleDevice)param1Message.obj;
        if (bleDevice != null)
          bleScanPresenter.handleResult(bleDevice); 
      } 
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\clj\fastble\scan\BleScanPresenter.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */