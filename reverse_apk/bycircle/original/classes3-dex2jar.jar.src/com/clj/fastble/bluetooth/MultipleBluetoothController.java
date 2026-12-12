package com.clj.fastble.bluetooth;

import android.bluetooth.BluetoothDevice;
import com.clj.fastble.BleManager;
import com.clj.fastble.data.BleDevice;
import com.clj.fastble.utils.BleLruHashMap;
import java.util.Comparator;
import java.util.HashMap;
import java.util.List;

public class MultipleBluetoothController {
  private final BleLruHashMap<String, BleBluetooth> bleLruHashMap = new BleLruHashMap(BleManager.getInstance().getMaxConnectCount());
  
  private final HashMap<String, BleBluetooth> bleTempHashMap = new HashMap<>();
  
  public void addBleBluetooth(BleBluetooth paramBleBluetooth) {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_1
    //   3: ifnonnull -> 9
    //   6: aload_0
    //   7: monitorexit
    //   8: return
    //   9: aload_0
    //   10: getfield bleLruHashMap : Lcom/clj/fastble/utils/BleLruHashMap;
    //   13: aload_1
    //   14: invokevirtual getDeviceKey : ()Ljava/lang/String;
    //   17: invokevirtual containsKey : (Ljava/lang/Object;)Z
    //   20: ifne -> 36
    //   23: aload_0
    //   24: getfield bleLruHashMap : Lcom/clj/fastble/utils/BleLruHashMap;
    //   27: aload_1
    //   28: invokevirtual getDeviceKey : ()Ljava/lang/String;
    //   31: aload_1
    //   32: invokevirtual put : (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    //   35: pop
    //   36: aload_0
    //   37: monitorexit
    //   38: return
    //   39: astore_1
    //   40: aload_0
    //   41: monitorexit
    //   42: aload_1
    //   43: athrow
    // Exception table:
    //   from	to	target	type
    //   9	36	39	finally
    //   40	42	39	finally
  }
  
  public BleBluetooth buildConnectingBle(BleDevice paramBleDevice) {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: new com/clj/fastble/bluetooth/BleBluetooth
    //   5: astore_2
    //   6: aload_2
    //   7: aload_1
    //   8: invokespecial <init> : (Lcom/clj/fastble/data/BleDevice;)V
    //   11: aload_0
    //   12: getfield bleTempHashMap : Ljava/util/HashMap;
    //   15: aload_2
    //   16: invokevirtual getDeviceKey : ()Ljava/lang/String;
    //   19: invokevirtual containsKey : (Ljava/lang/Object;)Z
    //   22: ifne -> 38
    //   25: aload_0
    //   26: getfield bleTempHashMap : Ljava/util/HashMap;
    //   29: aload_2
    //   30: invokevirtual getDeviceKey : ()Ljava/lang/String;
    //   33: aload_2
    //   34: invokevirtual put : (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    //   37: pop
    //   38: aload_0
    //   39: monitorexit
    //   40: aload_2
    //   41: areturn
    //   42: astore_1
    //   43: aload_0
    //   44: monitorexit
    //   45: aload_1
    //   46: athrow
    // Exception table:
    //   from	to	target	type
    //   2	38	42	finally
    //   43	45	42	finally
  }
  
  public void destroy() {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: getfield bleLruHashMap : Lcom/clj/fastble/utils/BleLruHashMap;
    //   6: invokevirtual entrySet : ()Ljava/util/Set;
    //   9: invokeinterface iterator : ()Ljava/util/Iterator;
    //   14: astore_1
    //   15: aload_1
    //   16: invokeinterface hasNext : ()Z
    //   21: ifeq -> 47
    //   24: aload_1
    //   25: invokeinterface next : ()Ljava/lang/Object;
    //   30: checkcast java/util/Map$Entry
    //   33: invokeinterface getValue : ()Ljava/lang/Object;
    //   38: checkcast com/clj/fastble/bluetooth/BleBluetooth
    //   41: invokevirtual destroy : ()V
    //   44: goto -> 15
    //   47: aload_0
    //   48: getfield bleLruHashMap : Lcom/clj/fastble/utils/BleLruHashMap;
    //   51: invokevirtual clear : ()V
    //   54: aload_0
    //   55: getfield bleTempHashMap : Ljava/util/HashMap;
    //   58: invokevirtual entrySet : ()Ljava/util/Set;
    //   61: invokeinterface iterator : ()Ljava/util/Iterator;
    //   66: astore_1
    //   67: aload_1
    //   68: invokeinterface hasNext : ()Z
    //   73: ifeq -> 99
    //   76: aload_1
    //   77: invokeinterface next : ()Ljava/lang/Object;
    //   82: checkcast java/util/Map$Entry
    //   85: invokeinterface getValue : ()Ljava/lang/Object;
    //   90: checkcast com/clj/fastble/bluetooth/BleBluetooth
    //   93: invokevirtual destroy : ()V
    //   96: goto -> 67
    //   99: aload_0
    //   100: getfield bleTempHashMap : Ljava/util/HashMap;
    //   103: invokevirtual clear : ()V
    //   106: aload_0
    //   107: monitorexit
    //   108: return
    //   109: astore_1
    //   110: aload_0
    //   111: monitorexit
    //   112: aload_1
    //   113: athrow
    // Exception table:
    //   from	to	target	type
    //   2	15	109	finally
    //   15	44	109	finally
    //   47	67	109	finally
    //   67	96	109	finally
    //   99	106	109	finally
    //   110	112	109	finally
  }
  
  public void disconnect(BleDevice paramBleDevice) {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: aload_1
    //   4: invokevirtual isContainDevice : (Lcom/clj/fastble/data/BleDevice;)Z
    //   7: ifeq -> 18
    //   10: aload_0
    //   11: aload_1
    //   12: invokevirtual getBleBluetooth : (Lcom/clj/fastble/data/BleDevice;)Lcom/clj/fastble/bluetooth/BleBluetooth;
    //   15: invokevirtual disconnect : ()V
    //   18: aload_0
    //   19: monitorexit
    //   20: return
    //   21: astore_1
    //   22: aload_0
    //   23: monitorexit
    //   24: aload_1
    //   25: athrow
    // Exception table:
    //   from	to	target	type
    //   2	18	21	finally
    //   22	24	21	finally
  }
  
  public void disconnectAllDevice() {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: getfield bleLruHashMap : Lcom/clj/fastble/utils/BleLruHashMap;
    //   6: invokevirtual entrySet : ()Ljava/util/Set;
    //   9: invokeinterface iterator : ()Ljava/util/Iterator;
    //   14: astore_1
    //   15: aload_1
    //   16: invokeinterface hasNext : ()Z
    //   21: ifeq -> 47
    //   24: aload_1
    //   25: invokeinterface next : ()Ljava/lang/Object;
    //   30: checkcast java/util/Map$Entry
    //   33: invokeinterface getValue : ()Ljava/lang/Object;
    //   38: checkcast com/clj/fastble/bluetooth/BleBluetooth
    //   41: invokevirtual disconnect : ()V
    //   44: goto -> 15
    //   47: aload_0
    //   48: getfield bleLruHashMap : Lcom/clj/fastble/utils/BleLruHashMap;
    //   51: invokevirtual clear : ()V
    //   54: aload_0
    //   55: monitorexit
    //   56: return
    //   57: astore_1
    //   58: aload_0
    //   59: monitorexit
    //   60: aload_1
    //   61: athrow
    // Exception table:
    //   from	to	target	type
    //   2	15	57	finally
    //   15	44	57	finally
    //   47	54	57	finally
    //   58	60	57	finally
  }
  
  public BleBluetooth getBleBluetooth(BleDevice paramBleDevice) {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_1
    //   3: ifnull -> 44
    //   6: aload_0
    //   7: getfield bleLruHashMap : Lcom/clj/fastble/utils/BleLruHashMap;
    //   10: aload_1
    //   11: invokevirtual getKey : ()Ljava/lang/String;
    //   14: invokevirtual containsKey : (Ljava/lang/Object;)Z
    //   17: ifeq -> 44
    //   20: aload_0
    //   21: getfield bleLruHashMap : Lcom/clj/fastble/utils/BleLruHashMap;
    //   24: aload_1
    //   25: invokevirtual getKey : ()Ljava/lang/String;
    //   28: invokevirtual get : (Ljava/lang/Object;)Ljava/lang/Object;
    //   31: checkcast com/clj/fastble/bluetooth/BleBluetooth
    //   34: astore_1
    //   35: aload_0
    //   36: monitorexit
    //   37: aload_1
    //   38: areturn
    //   39: astore_1
    //   40: aload_0
    //   41: monitorexit
    //   42: aload_1
    //   43: athrow
    //   44: aload_0
    //   45: monitorexit
    //   46: aconst_null
    //   47: areturn
    // Exception table:
    //   from	to	target	type
    //   6	35	39	finally
    //   40	42	39	finally
  }
  
  public List<BleBluetooth> getBleBluetoothList() {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: new java/util/ArrayList
    //   5: astore_2
    //   6: aload_2
    //   7: aload_0
    //   8: getfield bleLruHashMap : Lcom/clj/fastble/utils/BleLruHashMap;
    //   11: invokevirtual values : ()Ljava/util/Collection;
    //   14: invokespecial <init> : (Ljava/util/Collection;)V
    //   17: new com/clj/fastble/bluetooth/MultipleBluetoothController$1
    //   20: astore_1
    //   21: aload_1
    //   22: aload_0
    //   23: invokespecial <init> : (Lcom/clj/fastble/bluetooth/MultipleBluetoothController;)V
    //   26: aload_2
    //   27: aload_1
    //   28: invokestatic sort : (Ljava/util/List;Ljava/util/Comparator;)V
    //   31: aload_0
    //   32: monitorexit
    //   33: aload_2
    //   34: areturn
    //   35: astore_1
    //   36: aload_0
    //   37: monitorexit
    //   38: aload_1
    //   39: athrow
    // Exception table:
    //   from	to	target	type
    //   2	31	35	finally
    //   36	38	35	finally
  }
  
  public List<BleDevice> getDeviceList() {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: invokevirtual refreshConnectedDevice : ()V
    //   6: new java/util/ArrayList
    //   9: astore_1
    //   10: aload_1
    //   11: invokespecial <init> : ()V
    //   14: aload_0
    //   15: invokevirtual getBleBluetoothList : ()Ljava/util/List;
    //   18: invokeinterface iterator : ()Ljava/util/Iterator;
    //   23: astore_3
    //   24: aload_3
    //   25: invokeinterface hasNext : ()Z
    //   30: ifeq -> 61
    //   33: aload_3
    //   34: invokeinterface next : ()Ljava/lang/Object;
    //   39: checkcast com/clj/fastble/bluetooth/BleBluetooth
    //   42: astore_2
    //   43: aload_2
    //   44: ifnull -> 24
    //   47: aload_1
    //   48: aload_2
    //   49: invokevirtual getDevice : ()Lcom/clj/fastble/data/BleDevice;
    //   52: invokeinterface add : (Ljava/lang/Object;)Z
    //   57: pop
    //   58: goto -> 24
    //   61: aload_0
    //   62: monitorexit
    //   63: aload_1
    //   64: areturn
    //   65: astore_1
    //   66: aload_0
    //   67: monitorexit
    //   68: aload_1
    //   69: athrow
    // Exception table:
    //   from	to	target	type
    //   2	24	65	finally
    //   24	43	65	finally
    //   47	58	65	finally
    //   66	68	65	finally
  }
  
  public boolean isContainDevice(BluetoothDevice paramBluetoothDevice) {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_1
    //   3: ifnull -> 56
    //   6: aload_0
    //   7: getfield bleLruHashMap : Lcom/clj/fastble/utils/BleLruHashMap;
    //   10: astore #4
    //   12: new java/lang/StringBuilder
    //   15: astore_3
    //   16: aload_3
    //   17: invokespecial <init> : ()V
    //   20: aload #4
    //   22: aload_3
    //   23: aload_1
    //   24: invokevirtual getName : ()Ljava/lang/String;
    //   27: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   30: aload_1
    //   31: invokevirtual getAddress : ()Ljava/lang/String;
    //   34: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   37: invokevirtual toString : ()Ljava/lang/String;
    //   40: invokevirtual containsKey : (Ljava/lang/Object;)Z
    //   43: ifeq -> 56
    //   46: iconst_1
    //   47: istore_2
    //   48: goto -> 58
    //   51: astore_1
    //   52: aload_0
    //   53: monitorexit
    //   54: aload_1
    //   55: athrow
    //   56: iconst_0
    //   57: istore_2
    //   58: aload_0
    //   59: monitorexit
    //   60: iload_2
    //   61: ireturn
    // Exception table:
    //   from	to	target	type
    //   6	46	51	finally
    //   52	54	51	finally
  }
  
  public boolean isContainDevice(BleDevice paramBleDevice) {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_1
    //   3: ifnull -> 30
    //   6: aload_0
    //   7: getfield bleLruHashMap : Lcom/clj/fastble/utils/BleLruHashMap;
    //   10: aload_1
    //   11: invokevirtual getKey : ()Ljava/lang/String;
    //   14: invokevirtual containsKey : (Ljava/lang/Object;)Z
    //   17: ifeq -> 30
    //   20: iconst_1
    //   21: istore_2
    //   22: goto -> 32
    //   25: astore_1
    //   26: aload_0
    //   27: monitorexit
    //   28: aload_1
    //   29: athrow
    //   30: iconst_0
    //   31: istore_2
    //   32: aload_0
    //   33: monitorexit
    //   34: iload_2
    //   35: ireturn
    // Exception table:
    //   from	to	target	type
    //   6	20	25	finally
    //   26	28	25	finally
  }
  
  public void refreshConnectedDevice() {
    List<BleBluetooth> list = getBleBluetoothList();
    for (byte b = 0; list != null && b < list.size(); b++) {
      BleBluetooth bleBluetooth = list.get(b);
      if (!BleManager.getInstance().isConnected(bleBluetooth.getDevice()))
        removeBleBluetooth(bleBluetooth); 
    } 
  }
  
  public void removeBleBluetooth(BleBluetooth paramBleBluetooth) {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_1
    //   3: ifnonnull -> 9
    //   6: aload_0
    //   7: monitorexit
    //   8: return
    //   9: aload_0
    //   10: getfield bleLruHashMap : Lcom/clj/fastble/utils/BleLruHashMap;
    //   13: aload_1
    //   14: invokevirtual getDeviceKey : ()Ljava/lang/String;
    //   17: invokevirtual containsKey : (Ljava/lang/Object;)Z
    //   20: ifeq -> 35
    //   23: aload_0
    //   24: getfield bleLruHashMap : Lcom/clj/fastble/utils/BleLruHashMap;
    //   27: aload_1
    //   28: invokevirtual getDeviceKey : ()Ljava/lang/String;
    //   31: invokevirtual remove : (Ljava/lang/Object;)Ljava/lang/Object;
    //   34: pop
    //   35: aload_0
    //   36: monitorexit
    //   37: return
    //   38: astore_1
    //   39: aload_0
    //   40: monitorexit
    //   41: aload_1
    //   42: athrow
    // Exception table:
    //   from	to	target	type
    //   9	35	38	finally
    //   39	41	38	finally
  }
  
  public void removeConnectingBle(BleBluetooth paramBleBluetooth) {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_1
    //   3: ifnonnull -> 9
    //   6: aload_0
    //   7: monitorexit
    //   8: return
    //   9: aload_0
    //   10: getfield bleTempHashMap : Ljava/util/HashMap;
    //   13: aload_1
    //   14: invokevirtual getDeviceKey : ()Ljava/lang/String;
    //   17: invokevirtual containsKey : (Ljava/lang/Object;)Z
    //   20: ifeq -> 35
    //   23: aload_0
    //   24: getfield bleTempHashMap : Ljava/util/HashMap;
    //   27: aload_1
    //   28: invokevirtual getDeviceKey : ()Ljava/lang/String;
    //   31: invokevirtual remove : (Ljava/lang/Object;)Ljava/lang/Object;
    //   34: pop
    //   35: aload_0
    //   36: monitorexit
    //   37: return
    //   38: astore_1
    //   39: aload_0
    //   40: monitorexit
    //   41: aload_1
    //   42: athrow
    // Exception table:
    //   from	to	target	type
    //   9	35	38	finally
    //   39	41	38	finally
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\clj\fastble\bluetooth\MultipleBluetoothController.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */