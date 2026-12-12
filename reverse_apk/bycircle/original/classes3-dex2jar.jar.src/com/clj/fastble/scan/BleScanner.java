package com.clj.fastble.scan;

import android.os.Handler;
import android.os.Looper;
import com.clj.fastble.BleManager;
import com.clj.fastble.callback.BleGattCallback;
import com.clj.fastble.callback.BleScanAndConnectCallback;
import com.clj.fastble.callback.BleScanCallback;
import com.clj.fastble.callback.BleScanPresenterImp;
import com.clj.fastble.data.BleDevice;
import com.clj.fastble.data.BleScanState;
import java.util.List;
import java.util.UUID;

public class BleScanner {
  private final BleScanPresenter mBleScanPresenter = new BleScanPresenter() {
      final BleScanner this$0;
      
      public void onLeScan(BleDevice param1BleDevice) {
        if (BleScanner.this.mBleScanPresenter.ismNeedConnect()) {
          BleScanAndConnectCallback bleScanAndConnectCallback = (BleScanAndConnectCallback)BleScanner.this.mBleScanPresenter.getBleScanPresenterImp();
          if (bleScanAndConnectCallback != null)
            bleScanAndConnectCallback.onLeScan(param1BleDevice); 
        } else {
          BleScanCallback bleScanCallback = (BleScanCallback)BleScanner.this.mBleScanPresenter.getBleScanPresenterImp();
          if (bleScanCallback != null)
            bleScanCallback.onLeScan(param1BleDevice); 
        } 
      }
      
      public void onScanFinished(final List<BleDevice> list) {
        if (BleScanner.this.mBleScanPresenter.ismNeedConnect()) {
          final BleScanAndConnectCallback callback = (BleScanAndConnectCallback)BleScanner.this.mBleScanPresenter.getBleScanPresenterImp();
          if (list == null || list.size() < 1) {
            if (bleScanAndConnectCallback != null)
              bleScanAndConnectCallback.onScanFinished(null); 
            return;
          } 
          if (bleScanAndConnectCallback != null)
            bleScanAndConnectCallback.onScanFinished(list.get(0)); 
          (new Handler(Looper.getMainLooper())).postDelayed(new Runnable() {
                final BleScanner.null this$1;
                
                final BleScanAndConnectCallback val$callback;
                
                final List val$list;
                
                public void run() {
                  BleManager.getInstance().connect(list.get(0), (BleGattCallback)callback);
                }
              }100L);
        } else {
          BleScanCallback bleScanCallback = (BleScanCallback)BleScanner.this.mBleScanPresenter.getBleScanPresenterImp();
          if (bleScanCallback != null)
            bleScanCallback.onScanFinished(list); 
        } 
      }
      
      public void onScanStarted(boolean param1Boolean) {
        BleScanPresenterImp bleScanPresenterImp = BleScanner.this.mBleScanPresenter.getBleScanPresenterImp();
        if (bleScanPresenterImp != null)
          bleScanPresenterImp.onScanStarted(param1Boolean); 
      }
      
      public void onScanning(BleDevice param1BleDevice) {
        BleScanPresenterImp bleScanPresenterImp = BleScanner.this.mBleScanPresenter.getBleScanPresenterImp();
        if (bleScanPresenterImp != null)
          bleScanPresenterImp.onScanning(param1BleDevice); 
      }
    };
  
  private BleScanState mBleScanState = BleScanState.STATE_IDLE;
  
  public static BleScanner getInstance() {
    return BleScannerHolder.sBleScanner;
  }
  
  private void startLeScan(UUID[] paramArrayOfUUID, String[] paramArrayOfString, String paramString, boolean paramBoolean1, boolean paramBoolean2, long paramLong, BleScanPresenterImp paramBleScanPresenterImp) {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: getfield mBleScanState : Lcom/clj/fastble/data/BleScanState;
    //   6: getstatic com/clj/fastble/data/BleScanState.STATE_IDLE : Lcom/clj/fastble/data/BleScanState;
    //   9: if_acmpeq -> 33
    //   12: ldc 'scan action already exists, complete the previous scan action first'
    //   14: invokestatic w : (Ljava/lang/String;)V
    //   17: aload #8
    //   19: ifnull -> 30
    //   22: aload #8
    //   24: iconst_0
    //   25: invokeinterface onScanStarted : (Z)V
    //   30: aload_0
    //   31: monitorexit
    //   32: return
    //   33: aload_0
    //   34: getfield mBleScanPresenter : Lcom/clj/fastble/scan/BleScanPresenter;
    //   37: aload_2
    //   38: aload_3
    //   39: iload #4
    //   41: iload #5
    //   43: lload #6
    //   45: aload #8
    //   47: invokevirtual prepare : ([Ljava/lang/String;Ljava/lang/String;ZZJLcom/clj/fastble/callback/BleScanPresenterImp;)V
    //   50: invokestatic getInstance : ()Lcom/clj/fastble/BleManager;
    //   53: invokevirtual getBluetoothAdapter : ()Landroid/bluetooth/BluetoothAdapter;
    //   56: aload_1
    //   57: aload_0
    //   58: getfield mBleScanPresenter : Lcom/clj/fastble/scan/BleScanPresenter;
    //   61: invokevirtual startLeScan : ([Ljava/util/UUID;Landroid/bluetooth/BluetoothAdapter$LeScanCallback;)Z
    //   64: istore #4
    //   66: iload #4
    //   68: ifeq -> 78
    //   71: getstatic com/clj/fastble/data/BleScanState.STATE_SCANNING : Lcom/clj/fastble/data/BleScanState;
    //   74: astore_1
    //   75: goto -> 82
    //   78: getstatic com/clj/fastble/data/BleScanState.STATE_IDLE : Lcom/clj/fastble/data/BleScanState;
    //   81: astore_1
    //   82: aload_0
    //   83: aload_1
    //   84: putfield mBleScanState : Lcom/clj/fastble/data/BleScanState;
    //   87: aload_0
    //   88: getfield mBleScanPresenter : Lcom/clj/fastble/scan/BleScanPresenter;
    //   91: iload #4
    //   93: invokevirtual notifyScanStarted : (Z)V
    //   96: aload_0
    //   97: monitorexit
    //   98: return
    //   99: astore_1
    //   100: aload_0
    //   101: monitorexit
    //   102: aload_1
    //   103: athrow
    // Exception table:
    //   from	to	target	type
    //   2	17	99	finally
    //   22	30	99	finally
    //   33	66	99	finally
    //   71	75	99	finally
    //   78	82	99	finally
    //   82	96	99	finally
    //   100	102	99	finally
  }
  
  public BleScanState getScanState() {
    return this.mBleScanState;
  }
  
  public void scan(UUID[] paramArrayOfUUID, String[] paramArrayOfString, String paramString, boolean paramBoolean, long paramLong, BleScanCallback paramBleScanCallback) {
    startLeScan(paramArrayOfUUID, paramArrayOfString, paramString, paramBoolean, false, paramLong, (BleScanPresenterImp)paramBleScanCallback);
  }
  
  public void scanAndConnect(UUID[] paramArrayOfUUID, String[] paramArrayOfString, String paramString, boolean paramBoolean, long paramLong, BleScanAndConnectCallback paramBleScanAndConnectCallback) {
    startLeScan(paramArrayOfUUID, paramArrayOfString, paramString, paramBoolean, true, paramLong, (BleScanPresenterImp)paramBleScanAndConnectCallback);
  }
  
  public void stopLeScan() {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: invokestatic getInstance : ()Lcom/clj/fastble/BleManager;
    //   5: invokevirtual getBluetoothAdapter : ()Landroid/bluetooth/BluetoothAdapter;
    //   8: aload_0
    //   9: getfield mBleScanPresenter : Lcom/clj/fastble/scan/BleScanPresenter;
    //   12: invokevirtual stopLeScan : (Landroid/bluetooth/BluetoothAdapter$LeScanCallback;)V
    //   15: aload_0
    //   16: getstatic com/clj/fastble/data/BleScanState.STATE_IDLE : Lcom/clj/fastble/data/BleScanState;
    //   19: putfield mBleScanState : Lcom/clj/fastble/data/BleScanState;
    //   22: aload_0
    //   23: getfield mBleScanPresenter : Lcom/clj/fastble/scan/BleScanPresenter;
    //   26: invokevirtual notifyScanStopped : ()V
    //   29: aload_0
    //   30: monitorexit
    //   31: return
    //   32: astore_1
    //   33: aload_0
    //   34: monitorexit
    //   35: aload_1
    //   36: athrow
    // Exception table:
    //   from	to	target	type
    //   2	29	32	finally
    //   33	35	32	finally
  }
  
  private static class BleScannerHolder {
    private static final BleScanner sBleScanner = new BleScanner();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\clj\fastble\scan\BleScanner.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */