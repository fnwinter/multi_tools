package com.ltwoo.estep.ble;

import android.util.Log;
import com.blankj.utilcode.util.LogUtils;
import com.blankj.utilcode.util.ToastUtils;
import com.clj.fastble.BleManager;
import com.clj.fastble.callback.BleWriteCallback;
import com.clj.fastble.data.BleDevice;
import com.clj.fastble.exception.BleException;
import com.clj.fastble.utils.HexUtil;
import com.kongzue.dialogx.dialogs.WaitDialog;
import com.ltwoo.estep.R;
import com.ltwoo.estep.app.MyApplication;
import java.util.Arrays;
import java.util.Iterator;
import kotlin.Metadata;
import kotlin.UByte;
import kotlin.UByteArray;
import kotlin.UShort;
import kotlin.collections.ArraysKt;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.CharsKt;
import kotlin.text.Charsets;
import kotlin.text.StringsKt;

@Metadata(d1 = {"\000R\n\002\030\002\n\002\020\000\n\002\b\003\n\002\030\002\n\002\b\005\n\002\030\002\n\002\b\b\n\002\020\013\n\002\b\004\n\002\020\016\n\002\b\b\n\002\020\002\n\000\n\002\030\002\n\002\b\t\n\002\020\b\n\002\b\b\n\002\020\022\n\002\b\003\n\002\030\002\n\002\b\004\bÆ\002\030\0002\0020\001B\t\b\002¢\006\004\b\002\020\003J\006\020!\032\0020\"J$\020'\032\0020\"2\006\020(\032\0020\0312\b\b\002\020)\032\0020$2\n\b\002\020*\032\004\030\0010\013J\030\020+\032\0020\"2\006\020,\032\0020\0312\b\b\002\020)\032\0020$J\026\020-\032\0020.2\006\020/\032\0020.2\006\0200\032\0020.J\026\0201\032\0020.2\006\020/\032\0020.2\006\0202\032\0020.J\016\0203\032\0020\0312\006\0204\032\0020\031J\016\0205\032\0020\0312\006\020(\032\0020\031J \0206\032\0020\"2\006\020(\032\002072\006\0208\032\002072\b\b\002\020)\032\0020$J \0209\032\0020\"2\006\020(\032\002072\006\0208\032\002072\b\b\002\020)\032\0020$J\025\020:\032\0020;2\006\020<\032\00207¢\006\004\b=\020>R\034\020\004\032\004\030\0010\005X\016¢\006\016\n\000\032\004\b\006\020\007\"\004\b\b\020\tR\034\020\n\032\004\030\0010\013X\016¢\006\016\n\000\032\004\b\f\020\r\"\004\b\016\020\017R\034\020\020\032\004\030\0010\013X\016¢\006\016\n\000\032\004\b\021\020\r\"\004\b\022\020\017R\032\020\023\032\0020\024X\016¢\006\016\n\000\032\004\b\023\020\025\"\004\b\026\020\027R\032\020\030\032\0020\031X\016¢\006\016\n\000\032\004\b\032\020\033\"\004\b\034\020\035R\032\020\036\032\0020\031X\016¢\006\016\n\000\032\004\b\037\020\033\"\004\b \020\035R\021\020#\032\0020$¢\006\b\n\000\032\004\b%\020&¨\006?"}, d2 = {"Lcom/ltwoo/estep/ble/BleTool;", "", "<init>", "()V", "deviceType", "Lcom/ltwoo/estep/ble/DeviceType;", "getDeviceType", "()Lcom/ltwoo/estep/ble/DeviceType;", "setDeviceType", "(Lcom/ltwoo/estep/ble/DeviceType;)V", "mBleDevice", "Lcom/clj/fastble/data/BleDevice;", "getMBleDevice", "()Lcom/clj/fastble/data/BleDevice;", "setMBleDevice", "(Lcom/clj/fastble/data/BleDevice;)V", "mShifterDevice", "getMShifterDevice", "setMShifterDevice", "isBind", "", "()Z", "setBind", "(Z)V", "password", "", "getPassword", "()Ljava/lang/String;", "setPassword", "(Ljava/lang/String;)V", "shifterType", "getShifterType", "setShifterType", "reset", "", "mBleWriteCallback", "Lcom/clj/fastble/callback/BleWriteCallback;", "getMBleWriteCallback", "()Lcom/clj/fastble/callback/BleWriteCallback;", "sendInstruct", "instruct", "callback", "mBle", "sendTxt", "txt", "changeHardwareGear2ShowGear", "", "gearNum", "hardwareGear", "getHardwareGearPosition", "i", "getRealData", "content", "getXOR", "sendByteInstruct", "", "address", "sendByteShifterInstruct", "calculateCRC16", "Lkotlin/UShort;", "data", "calculateCRC16-BwKQO78", "([B)S", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
public final class BleTool {
  public static final BleTool INSTANCE = new BleTool();
  
  private static DeviceType deviceType;
  
  private static boolean isBind;
  
  private static BleDevice mBleDevice;
  
  private static final BleWriteCallback mBleWriteCallback;
  
  private static BleDevice mShifterDevice;
  
  private static String password = "";
  
  private static String shifterType = "01";
  
  static {
    mBleWriteCallback = new BleTool$mBleWriteCallback$1();
  }
  
  public final short calculateCRC16-BwKQO78(byte[] paramArrayOfbyte) {
    Intrinsics.checkNotNullParameter(paramArrayOfbyte, "data");
    int j = paramArrayOfbyte.length;
    int i = 41612;
    for (byte b = 0; b < j; b++) {
      i ^= paramArrayOfbyte[b] & 0xFF;
      for (byte b1 = 0; b1 < 8; b1++) {
        if ((i & 0x1) != 0) {
          i = i >> 1 ^ 0x8408;
        } else {
          i >>= 1;
        } 
      } 
    } 
    return UShort.constructor-impl((short)(i ^ 0xFFFFFFFF));
  }
  
  public final int changeHardwareGear2ShowGear(int paramInt1, int paramInt2) {
    return paramInt1 - paramInt2;
  }
  
  public final DeviceType getDeviceType() {
    return deviceType;
  }
  
  public final int getHardwareGearPosition(int paramInt1, int paramInt2) {
    return paramInt1 - 1 - paramInt2;
  }
  
  public final BleDevice getMBleDevice() {
    return mBleDevice;
  }
  
  public final BleWriteCallback getMBleWriteCallback() {
    return mBleWriteCallback;
  }
  
  public final BleDevice getMShifterDevice() {
    return mShifterDevice;
  }
  
  public final String getPassword() {
    return password;
  }
  
  public final String getRealData(String paramString) {
    Intrinsics.checkNotNullParameter(paramString, "content");
    return String.valueOf(Integer.parseInt(paramString, 16));
  }
  
  public final String getShifterType() {
    return shifterType;
  }
  
  public final String getXOR(String paramString) {
    Intrinsics.checkNotNullParameter(paramString, "instruct");
    int j = paramString.length() / 2;
    String[] arrayOfString = new String[j];
    int k = paramString.length();
    byte b = 0;
    String str = "";
    int i;
    for (i = 0; i < k; i = m) {
      char c = paramString.charAt(i);
      String str1 = str + c;
      int m = i + 1;
      str = str1;
      if (m % 2 == 0) {
        arrayOfString[i / 2] = str1;
        str = "";
      } 
    } 
    i = 0;
    while (b < j) {
      paramString = arrayOfString[b];
      Intrinsics.checkNotNull(paramString);
      i ^= Integer.parseInt(paramString, CharsKt.checkRadix(16));
      b++;
    } 
    paramString = Integer.toString(i, CharsKt.checkRadix(16));
    Intrinsics.checkNotNullExpressionValue(paramString, "toString(...)");
    return paramString;
  }
  
  public final boolean isBind() {
    return isBind;
  }
  
  public final void reset() {
    isBind = false;
    deviceType = null;
    mBleDevice = null;
    mShifterDevice = null;
    password = "";
    shifterType = "01";
  }
  
  public final void sendByteInstruct(byte[] paramArrayOfbyte1, byte[] paramArrayOfbyte2, BleWriteCallback paramBleWriteCallback) {
    Intrinsics.checkNotNullParameter(paramArrayOfbyte1, "instruct");
    Intrinsics.checkNotNullParameter(paramArrayOfbyte2, "address");
    Intrinsics.checkNotNullParameter(paramBleWriteCallback, "callback");
    if (BleManager.getInstance().isConnected(mBleDevice)) {
      byte[] arrayOfByte1 = Arrays.copyOf(paramArrayOfbyte1, paramArrayOfbyte1.length);
      Intrinsics.checkNotNullExpressionValue(arrayOfByte1, "copyOf(...)");
      Iterator<UByte> iterator = ((Iterable)UByteArray.box-impl(UByteArray.constructor-impl(arrayOfByte1))).iterator();
      int i;
      for (i = 0; iterator.hasNext(); i ^= ((UByte)iterator.next()).unbox-impl() & 0xFF);
      String str1 = Integer.toString(i, CharsKt.checkRadix(16));
      Intrinsics.checkNotNullExpressionValue(str1, "toString(...)");
      Log.e("xorValue", StringsKt.padStart(str1, 2, '0'));
      str1 = Integer.toString(paramArrayOfbyte1.length + 4, CharsKt.checkRadix(16));
      Intrinsics.checkNotNullExpressionValue(str1, "toString(...)");
      byte[] arrayOfByte4 = ArraysKt.plus(new byte[] { 35, (byte)Integer.valueOf(str1, 16).intValue() }paramArrayOfbyte2);
      BleManager bleManager = BleManager.getInstance();
      BleDevice bleDevice = mBleDevice;
      str1 = BleDefinedUUIDs.Service.NORDIC_UART.toString();
      String str2 = BleDefinedUUIDs.Characteristic.RX_CHARACTERISTIC.toString();
      byte[] arrayOfByte2 = HexUtil.hexStringToBytes(InstructChar.getSEND_HEAD_2501());
      Intrinsics.checkNotNullExpressionValue(arrayOfByte2, "hexStringToBytes(...)");
      paramArrayOfbyte1 = ArraysKt.plus(arrayOfByte4, paramArrayOfbyte1);
      String str3 = Integer.toString(i, CharsKt.checkRadix(16));
      Intrinsics.checkNotNullExpressionValue(str3, "toString(...)");
      byte[] arrayOfByte3 = HexUtil.hexStringToBytes(StringsKt.padStart(str3, 2, '0'));
      Intrinsics.checkNotNullExpressionValue(arrayOfByte3, "hexStringToBytes(...)");
      bleManager.write(bleDevice, str1, str2, ArraysKt.plus(arrayOfByte2, ArraysKt.plus(paramArrayOfbyte1, arrayOfByte3)), false, paramBleWriteCallback);
    } else {
      ToastUtils.showShort(MyApplication.Companion.getContext().getString(R.string.connect_bluetooth_device_first), new Object[0]);
    } 
  }
  
  public final void sendByteShifterInstruct(byte[] paramArrayOfbyte1, byte[] paramArrayOfbyte2, BleWriteCallback paramBleWriteCallback) {
    Intrinsics.checkNotNullParameter(paramArrayOfbyte1, "instruct");
    Intrinsics.checkNotNullParameter(paramArrayOfbyte2, "address");
    Intrinsics.checkNotNullParameter(paramBleWriteCallback, "callback");
    if (BleManager.getInstance().isConnected(mBleDevice)) {
      byte[] arrayOfByte1 = Arrays.copyOf(paramArrayOfbyte1, paramArrayOfbyte1.length);
      Intrinsics.checkNotNullExpressionValue(arrayOfByte1, "copyOf(...)");
      Iterator<UByte> iterator = ((Iterable)UByteArray.box-impl(UByteArray.constructor-impl(arrayOfByte1))).iterator();
      int i;
      for (i = 0; iterator.hasNext(); i ^= ((UByte)iterator.next()).unbox-impl() & 0xFF);
      String str1 = Integer.toString(i, CharsKt.checkRadix(16));
      Intrinsics.checkNotNullExpressionValue(str1, "toString(...)");
      Log.e("xorValue", StringsKt.padStart(str1, 2, '0'));
      str1 = Integer.toString(paramArrayOfbyte1.length + 4, CharsKt.checkRadix(16));
      Intrinsics.checkNotNullExpressionValue(str1, "toString(...)");
      byte[] arrayOfByte4 = ArraysKt.plus(new byte[] { 45, (byte)Integer.valueOf(str1, 16).intValue() }paramArrayOfbyte2);
      BleManager bleManager = BleManager.getInstance();
      BleDevice bleDevice = mBleDevice;
      String str3 = BleDefinedUUIDs.Service.NORDIC_UART.toString();
      String str2 = BleDefinedUUIDs.Characteristic.RX_CHARACTERISTIC.toString();
      byte[] arrayOfByte2 = HexUtil.hexStringToBytes(InstructChar.getSEND_HEAD_2501());
      Intrinsics.checkNotNullExpressionValue(arrayOfByte2, "hexStringToBytes(...)");
      paramArrayOfbyte1 = ArraysKt.plus(arrayOfByte4, paramArrayOfbyte1);
      String str4 = Integer.toString(i, CharsKt.checkRadix(16));
      Intrinsics.checkNotNullExpressionValue(str4, "toString(...)");
      byte[] arrayOfByte3 = HexUtil.hexStringToBytes(StringsKt.padStart(str4, 2, '0'));
      Intrinsics.checkNotNullExpressionValue(arrayOfByte3, "hexStringToBytes(...)");
      bleManager.write(bleDevice, str3, str2, ArraysKt.plus(arrayOfByte2, ArraysKt.plus(paramArrayOfbyte1, arrayOfByte3)), false, paramBleWriteCallback);
    } else {
      ToastUtils.showShort(MyApplication.Companion.getContext().getString(R.string.connect_bluetooth_device_first), new Object[0]);
    } 
  }
  
  public final void sendInstruct(String paramString, BleWriteCallback paramBleWriteCallback, BleDevice paramBleDevice) {
    Intrinsics.checkNotNullParameter(paramString, "instruct");
    Intrinsics.checkNotNullParameter(paramBleWriteCallback, "callback");
    if (BleManager.getInstance().isConnected(paramBleDevice) && paramBleDevice != null) {
      String str;
      if (deviceType != DeviceType.TYPE_2601) {
        str = getXOR(paramString);
      } else {
        str = "";
      } 
      paramString = paramString + str;
      BleManager.getInstance().write(paramBleDevice, BleDefinedUUIDs.Service.NORDIC_UART.toString(), BleDefinedUUIDs.Characteristic.RX_CHARACTERISTIC.toString(), HexUtil.hexStringToBytes(paramString), paramBleWriteCallback);
    } else if (!MyApplication.Companion.getDefault().getIsdfuing()) {
      WaitDialog.dismiss();
      ToastUtils.showShort(MyApplication.Companion.getContext().getString(R.string.connect_bluetooth_device_first), new Object[0]);
    } 
  }
  
  public final void sendTxt(String paramString, BleWriteCallback paramBleWriteCallback) {
    Intrinsics.checkNotNullParameter(paramString, "txt");
    Intrinsics.checkNotNullParameter(paramBleWriteCallback, "callback");
    if (BleManager.getInstance().isConnected(mBleDevice) && mBleDevice != null) {
      BleManager bleManager = BleManager.getInstance();
      BleDevice bleDevice = mBleDevice;
      String str2 = BleDefinedUUIDs.Service.NORDIC_UART.toString();
      String str1 = BleDefinedUUIDs.Characteristic.RX_CHARACTERISTIC.toString();
      byte[] arrayOfByte = paramString.getBytes(Charsets.UTF_8);
      Intrinsics.checkNotNullExpressionValue(arrayOfByte, "getBytes(...)");
      bleManager.write(bleDevice, str2, str1, arrayOfByte, false, paramBleWriteCallback);
    } else {
      ToastUtils.showShort("Please connect a Bluetooth device first", new Object[0]);
    } 
  }
  
  public final void setBind(boolean paramBoolean) {
    isBind = paramBoolean;
  }
  
  public final void setDeviceType(DeviceType paramDeviceType) {
    deviceType = paramDeviceType;
  }
  
  public final void setMBleDevice(BleDevice paramBleDevice) {
    mBleDevice = paramBleDevice;
  }
  
  public final void setMShifterDevice(BleDevice paramBleDevice) {
    mShifterDevice = paramBleDevice;
  }
  
  public final void setPassword(String paramString) {
    Intrinsics.checkNotNullParameter(paramString, "<set-?>");
    password = paramString;
  }
  
  public final void setShifterType(String paramString) {
    Intrinsics.checkNotNullParameter(paramString, "<set-?>");
    shifterType = paramString;
  }
  
  @Metadata(d1 = {"\000'\n\000\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\b\n\002\b\002\n\002\020\022\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\0020\001J \020\002\032\0020\0032\006\020\004\032\0020\0052\006\020\006\032\0020\0052\006\020\007\032\0020\bH\026J\020\020\t\032\0020\0032\006\020\n\032\0020\013H\026¨\006\f"}, d2 = {"com/ltwoo/estep/ble/BleTool$mBleWriteCallback$1", "Lcom/clj/fastble/callback/BleWriteCallback;", "onWriteSuccess", "", "current", "", "total", "justWrite", "", "onWriteFailure", "exception", "Lcom/clj/fastble/exception/BleException;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class BleTool$mBleWriteCallback$1 extends BleWriteCallback {
    public void onWriteFailure(BleException param1BleException) {
      Intrinsics.checkNotNullParameter(param1BleException, "exception");
      WaitDialog.dismiss();
    }
    
    public void onWriteSuccess(int param1Int1, int param1Int2, byte[] param1ArrayOfbyte) {
      Intrinsics.checkNotNullParameter(param1ArrayOfbyte, "justWrite");
      LogUtils.eTag("onSuccessWhite", new Object[] { HexUtil.formatHexString(param1ArrayOfbyte, true) });
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\ble\BleTool.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */