package com.ltwoo.estep.module.dfu;

import android.app.NotificationManager;
import android.content.Context;
import android.os.Handler;
import android.os.Looper;
import android.util.Log;
import android.view.KeyEvent;
import android.view.View;
import android.widget.ImageView;
import android.widget.TextView;
import androidx.core.content.ContextCompat;
import com.blankj.utilcode.util.FileUtils;
import com.blankj.utilcode.util.LogUtils;
import com.blankj.utilcode.util.PathUtils;
import com.blankj.utilcode.util.ZipUtils;
import com.clj.fastble.BleManager;
import com.clj.fastble.callback.BleNotifyCallback;
import com.clj.fastble.callback.BleWriteCallback;
import com.clj.fastble.data.BleDevice;
import com.clj.fastble.exception.BleException;
import com.clj.fastble.utils.HexUtil;
import com.kongzue.dialogx.dialogs.CustomDialog;
import com.kongzue.dialogx.dialogs.TipDialog;
import com.kongzue.dialogx.dialogs.WaitDialog;
import com.kongzue.dialogx.interfaces.BaseDialog;
import com.kongzue.dialogx.interfaces.DialogLifecycleCallback;
import com.kongzue.dialogx.interfaces.OnBindView;
import com.liulishuo.okdownload.DownloadListener;
import com.liulishuo.okdownload.DownloadTask;
import com.liulishuo.okdownload.SpeedCalculator;
import com.liulishuo.okdownload.core.breakpoint.BlockInfo;
import com.liulishuo.okdownload.core.breakpoint.BreakpointInfo;
import com.liulishuo.okdownload.core.cause.EndCause;
import com.liulishuo.okdownload.core.listener.DownloadListener4WithSpeed;
import com.liulishuo.okdownload.core.listener.assist.Listener4SpeedAssistExtend;
import com.ltwoo.estep.AppConfig;
import com.ltwoo.estep.R;
import com.ltwoo.estep.api.RetrofitManager;
import com.ltwoo.estep.app.MyApplication;
import com.ltwoo.estep.base.BaseBean;
import com.ltwoo.estep.base.BaseBindingActivity;
import com.ltwoo.estep.base.RxSubscriber;
import com.ltwoo.estep.ble.BleAnswerEvent;
import com.ltwoo.estep.ble.BleDefinedUUIDs;
import com.ltwoo.estep.ble.BleTool;
import com.ltwoo.estep.ble.ByteTransformUtil;
import com.ltwoo.estep.ble.Command_2501;
import com.ltwoo.estep.ble.InstructChar;
import com.ltwoo.estep.databinding.ActUpdatingBinding;
import com.ltwoo.estep.module.device.detail_2202.Detail2202Activity;
import com.ltwoo.estep.module.device.detail_2202.DeviceManage2202Activity;
import com.ltwoo.estep.utils.DownLoadUtil;
import com.ltwoo.estep.utils.ExtensionsKt;
import io.reactivex.rxjava3.android.schedulers.AndroidSchedulers;
import io.reactivex.rxjava3.core.Observer;
import io.reactivex.rxjava3.disposables.Disposable;
import io.reactivex.rxjava3.schedulers.Schedulers;
import java.io.File;
import java.nio.ByteBuffer;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Timer;
import java.util.TimerTask;
import kotlin.Metadata;
import kotlin.Pair;
import kotlin.TuplesKt;
import kotlin.collections.ArraysKt;
import kotlin.collections.MapsKt;
import kotlin.io.FilesKt;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.CharsKt;
import kotlin.text.StringsKt;
import kotlin.text.UStringsKt;
import no.nordicsemi.android.dfu.DfuProgressListener;
import org.greenrobot.eventbus.EventBus;
import org.greenrobot.eventbus.Subscribe;
import org.greenrobot.eventbus.ThreadMode;

@Metadata(d1 = {"\000h\n\002\030\002\n\002\030\002\n\002\030\002\n\002\030\002\n\002\b\003\n\002\020\016\n\000\n\002\020\013\n\002\b\013\n\002\020\b\n\002\b\005\n\002\030\002\n\002\020\022\n\002\030\002\n\002\b\003\n\002\030\002\n\000\n\002\030\002\n\002\b\006\n\002\020\002\n\002\b\004\n\002\030\002\n\002\b\003\n\002\030\002\n\002\b\017\n\002\020\007\n\002\b\024\030\0002\b\022\004\022\0020\0020\0012\0020\003B\007¢\006\004\b\004\020\005J\b\020)\032\0020*H\026J\b\020+\032\0020*H\026J\032\020,\032\0020\t2\006\020-\032\0020\0252\b\020.\032\004\030\0010/H\026J\b\0200\032\0020*H\002J\b\0201\032\0020*H\026J\020\0202\032\0020*2\006\020.\032\00203H\007J\006\0204\032\0020*J\006\0205\032\0020*J\b\0206\032\0020*H\002J\020\0207\032\0020*2\006\0208\032\0020\007H\002J\b\0209\032\0020*H\002J\020\020:\032\0020*2\006\020;\032\0020\007H\026J\020\020<\032\0020*2\006\020;\032\0020\007H\026J\020\020=\032\0020*2\006\020;\032\0020\007H\026J\020\020>\032\0020*2\006\020;\032\0020\007H\026J\020\020?\032\0020*2\006\020;\032\0020\007H\026J8\020@\032\0020*2\006\020;\032\0020\0072\006\020A\032\0020\0252\006\020B\032\0020C2\006\020D\032\0020C2\006\020E\032\0020\0252\006\020F\032\0020\025H\026J\020\020G\032\0020*2\006\020;\032\0020\007H\026J\022\020H\032\0020*2\b\020;\032\004\030\0010\007H\026J\020\020I\032\0020*2\006\020;\032\0020\007H\026J\020\020J\032\0020*2\006\020;\032\0020\007H\026J\020\020K\032\0020*2\006\020;\032\0020\007H\026J*\020L\032\0020*2\006\020;\032\0020\0072\006\020M\032\0020\0252\006\020N\032\0020\0252\b\020O\032\004\030\0010\007H\026J\b\020P\032\0020*H\002J\b\020Q\032\0020*H\024J\b\020R\032\0020*H\024J\b\020S\032\0020*H\024J\006\020T\032\0020*J\030\020U\032\0020*2\006\020V\032\0020\0342\006\020\036\032\0020\025H\002R\016\020\006\032\0020\007XD¢\006\002\n\000R\016\020\b\032\0020\tX\016¢\006\002\n\000R\016\020\n\032\0020\007X\016¢\006\002\n\000R\032\020\013\032\0020\007X\016¢\006\016\n\000\032\004\b\f\020\r\"\004\b\016\020\017R\021\020\020\032\0020\007¢\006\b\n\000\032\004\b\021\020\rR\021\020\022\032\0020\007¢\006\b\n\000\032\004\b\023\020\rR\032\020\024\032\0020\025X\016¢\006\016\n\000\032\004\b\026\020\027\"\004\b\030\020\031R\036\020\032\032\022\022\004\022\0020\0340\033j\b\022\004\022\0020\034`\035X\016¢\006\002\n\000R\016\020\036\032\0020\025X\016¢\006\002\n\000R\016\020\037\032\0020\025X\016¢\006\002\n\000R\020\020 \032\004\030\0010!X\016¢\006\002\n\000R\016\020\"\032\0020#X\016¢\006\002\n\000R\016\020$\032\0020\025X\016¢\006\002\n\000R\020\020%\032\004\030\0010!X\016¢\006\002\n\000R\032\020&\032\0020\025X\016¢\006\016\n\000\032\004\b'\020\027\"\004\b(\020\031¨\006W"}, d2 = {"Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;", "Lcom/ltwoo/estep/base/BaseBindingActivity;", "Lcom/ltwoo/estep/databinding/ActUpdatingBinding;", "Lno/nordicsemi/android/dfu/DfuProgressListener;", "<init>", "()V", "TAG", "", "resumed", "", "sn", "downUrl", "getDownUrl", "()Ljava/lang/String;", "setDownUrl", "(Ljava/lang/String;)V", "originalFilePath", "getOriginalFilePath", "unzipPath", "getUnzipPath", "updatingProgress", "", "getUpdatingProgress", "()I", "setUpdatingProgress", "(I)V", "otaArray", "Ljava/util/ArrayList;", "", "Lkotlin/collections/ArrayList;", "address", "sendNum", "OTAFile", "Ljava/io/File;", "timer", "Ljava/util/Timer;", "filesResendNum", "DFUFile", "upgradeCategory", "getUpgradeCategory", "setUpgradeCategory", "initData", "", "initView", "onKeyDown", "keyCode", "event", "Landroid/view/KeyEvent;", "showBackDialog", "initListener", "onEvent", "Lcom/ltwoo/estep/ble/BleAnswerEvent;", "timerCancel", "timerStart", "deleteUpdateFile", "showErrorDialog", "msgType", "fdUpdateError", "onDeviceConnecting", "deviceAddress", "onDeviceConnected", "onDfuProcessStarting", "onDfuProcessStarted", "onEnablingDfuMode", "onProgressChanged", "percent", "speed", "", "avgSpeed", "currentPart", "partsTotal", "onFirmwareValidating", "onDeviceDisconnecting", "onDeviceDisconnected", "onDfuCompleted", "onDfuAborted", "onError", "error", "errorType", "message", "downloadFile", "onResume", "onPause", "onDestroy", "updateEquipmentVersion", "sendByteInstruct", "instruct", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
public final class DFUAndOTAUpdatingActivity extends BaseBindingActivity<ActUpdatingBinding> implements DfuProgressListener {
  private File DFUFile;
  
  private File OTAFile;
  
  private final String TAG = "DFUAndOTAUpdatingActivity";
  
  private int address;
  
  private String downUrl = "";
  
  private int filesResendNum;
  
  private final String originalFilePath;
  
  private ArrayList<byte[]> otaArray;
  
  private boolean resumed;
  
  private int sendNum;
  
  private String sn = "";
  
  private Timer timer;
  
  private final String unzipPath;
  
  private int updatingProgress;
  
  private int upgradeCategory;
  
  public DFUAndOTAUpdatingActivity() {
    String str2 = AppConfig.getUpdateFilePath();
    String str1 = AppConfig.getUpdateDfuFileName();
    this.originalFilePath = str2 + "/" + str1;
    str1 = PathUtils.getInternalAppCachePath();
    this.unzipPath = str1 + "/2202";
    this.otaArray = (ArrayList)new ArrayList<>();
    this.address = 4096;
    this.timer = new Timer();
    this.upgradeCategory = 2;
  }
  
  private final void deleteUpdateFile() {
    String str1 = AppConfig.getUpdateFilePath();
    String str2 = AppConfig.getUpdateDfuFileName();
    FileUtils.delete(str1 + "/" + str2);
    FileUtils.deleteAllInDir(this.unzipPath);
  }
  
  private final void downloadFile() {
    DownLoadUtil.INSTANCE.createDownloadTask(this.downUrl, AppConfig.getUpdateFilePath(), AppConfig.getUpdateDfuFileName()).enqueue((DownloadListener)new DFUAndOTAUpdatingActivity$downloadFile$1());
  }
  
  private final void fdUpdateError() {
    ((ActUpdatingBinding)getBinding()).tvUpdating3.setTextColor(getColor(R.color.dfuDark));
    ((ActUpdatingBinding)getBinding()).tvUpdatingContent.setText(getString(R.string.dfu_update_error));
    ((ActUpdatingBinding)getBinding()).tvFinish.setEnabled(true);
    MyApplication.Companion.getDefault().setIsdfuing(false);
    ((ActUpdatingBinding)getBinding()).tvFinish.setBackgroundResource(R.drawable.btn_confirm_shape);
    ((ActUpdatingBinding)getBinding()).tvFinish.setText(getString(R.string.retry));
    CustomDialog.build().setMaskColor(getColor(R.color.dialogMaskColor)).setCustomView(new DFUAndOTAUpdatingActivity$fdUpdateError$1(R.layout.dialog_tip_2)).show();
  }
  
  private static final void initListener$lambda$0(DFUAndOTAUpdatingActivity paramDFUAndOTAUpdatingActivity, View paramView) {
    if (!MyApplication.Companion.getDefault().getIsdfuing()) {
      paramDFUAndOTAUpdatingActivity.finish();
    } else {
      paramDFUAndOTAUpdatingActivity.showBackDialog();
    } 
  }
  
  private static final void initListener$lambda$1(DFUAndOTAUpdatingActivity paramDFUAndOTAUpdatingActivity, View paramView) {
    paramDFUAndOTAUpdatingActivity.finish();
  }
  
  private static final void onDfuAborted$lambda$4(DFUAndOTAUpdatingActivity paramDFUAndOTAUpdatingActivity) {
    Context context = (Context)paramDFUAndOTAUpdatingActivity;
    String str = paramDFUAndOTAUpdatingActivity.getString(R.string.dfu_aborted);
    Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
    ExtensionsKt.showToast(context, str);
    Object object = paramDFUAndOTAUpdatingActivity.getSystemService("notification");
    Intrinsics.checkNotNull(object, "null cannot be cast to non-null type android.app.NotificationManager");
    ((NotificationManager)object).cancel(283);
  }
  
  private static final void onDfuCompleted$lambda$3(DFUAndOTAUpdatingActivity paramDFUAndOTAUpdatingActivity) {
    Context context = (Context)paramDFUAndOTAUpdatingActivity;
    String str = paramDFUAndOTAUpdatingActivity.getString(R.string.update_finish);
    Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
    ExtensionsKt.showToast(context, str);
    Object object = paramDFUAndOTAUpdatingActivity.getSystemService("notification");
    Intrinsics.checkNotNull(object, "null cannot be cast to non-null type android.app.NotificationManager");
    ((NotificationManager)object).cancel(283);
  }
  
  private static final void onEvent$lambda$2(String paramString1, String paramString2, DFUAndOTAUpdatingActivity paramDFUAndOTAUpdatingActivity) {
    String str1;
    BleTool bleTool;
    String str2;
    Intrinsics.checkNotNull(paramString1);
    String str5 = paramString1;
    String str4 = paramString2 + "22";
    BleDevice bleDevice = null;
    String str3 = null;
    DfuUtils dfuUtils = null;
    if (StringsKt.contains$default(str5, str4, false, 2, null)) {
      Context context;
      String str6;
      TextView textView1;
      DfuUtils dfuUtils1;
      BleTool bleTool1;
      String str7;
      File file1;
      File file2;
      TextView textView2;
      paramString2 = paramString1.substring(18, 20);
      Intrinsics.checkNotNullExpressionValue(paramString2, "substring(...)");
      switch (paramString2.hashCode()) {
        default:
          return;
        case 1540:
          if (paramString2.equals("04")) {
            paramString1 = paramString1.substring(20, 22);
            Intrinsics.checkNotNullExpressionValue(paramString1, "substring(...)");
            if (Intrinsics.areEqual(paramString1, "00")) {
              Log.e(paramDFUAndOTAUpdatingActivity.TAG, "Front derailleur firmware update: jumped to application successfully");
              int i = paramDFUAndOTAUpdatingActivity.upgradeCategory;
              if (i == 2) {
                ((ActUpdatingBinding)paramDFUAndOTAUpdatingActivity.getBinding()).ivDfuBanner3.setImageResource(R.drawable.dfu_update_5);
                ((ActUpdatingBinding)paramDFUAndOTAUpdatingActivity.getBinding()).ivUpdating3.setImageResource(R.drawable.ic_check);
                ((ActUpdatingBinding)paramDFUAndOTAUpdatingActivity.getBinding()).tvUpdating3.setTextColor(paramDFUAndOTAUpdatingActivity.getColor(R.color.white));
                ExtensionsKt.finishSpeciallyActivity$default(Detail2202Activity.class, false, 2, null);
                ((ActUpdatingBinding)paramDFUAndOTAUpdatingActivity.getBinding()).tvUpdatingContent.setText(paramDFUAndOTAUpdatingActivity.getString(R.string.update_finish));
                ((ActUpdatingBinding)paramDFUAndOTAUpdatingActivity.getBinding()).tvFinish.setBackgroundResource(R.drawable.btn_confirm_shape);
                ((ActUpdatingBinding)paramDFUAndOTAUpdatingActivity.getBinding()).tvFinish.setText(paramDFUAndOTAUpdatingActivity.getString(R.string.update_finish));
                ((ActUpdatingBinding)paramDFUAndOTAUpdatingActivity.getBinding()).tvFinish.setEnabled(true);
                MyApplication.Companion.getDefault().setIsdfuing(false);
                context = (Context)paramDFUAndOTAUpdatingActivity;
                paramString2 = paramDFUAndOTAUpdatingActivity.getString(R.string.update_finish);
                Intrinsics.checkNotNullExpressionValue(paramString2, "getString(...)");
                ExtensionsKt.showToast(context, paramString2);
                paramDFUAndOTAUpdatingActivity.updateEquipmentVersion();
                paramDFUAndOTAUpdatingActivity.deleteUpdateFile();
              } else if (i == 3 && paramDFUAndOTAUpdatingActivity.DFUFile != null) {
                dfuUtils1 = DfuUtils.getInstance();
                context = (Context)paramDFUAndOTAUpdatingActivity;
                bleDevice = BleTool.INSTANCE.getMBleDevice();
                Intrinsics.checkNotNull(bleDevice);
                String str = bleDevice.getMac();
                str3 = paramDFUAndOTAUpdatingActivity.sn;
                file1 = paramDFUAndOTAUpdatingActivity.DFUFile;
                Intrinsics.checkNotNull(file1);
                dfuUtils1.startUpdate(context, str, str3, file1.getAbsolutePath());
              } 
            } else {
              file1.fdUpdateError();
            } 
          } 
        case 1539:
          if (dfuUtils1.equals("03")) {
            byte[] arrayOfByte;
            file2 = ((DFUAndOTAUpdatingActivity)file1).OTAFile;
            dfuUtils1 = dfuUtils;
            if (file2 != null)
              arrayOfByte = FilesKt.readBytes(file2); 
            if (arrayOfByte != null) {
              short s = BleTool.INSTANCE.calculateCRC16-BwKQO78(arrayOfByte);
              str6 = context.substring(20, 24);
              Intrinsics.checkNotNullExpressionValue(str6, "substring(...)");
              if (s == UStringsKt.toUShort(str6, 16)) {
                Log.e(((DFUAndOTAUpdatingActivity)file1).TAG, "CRC verification succeeded");
                bleTool1 = BleTool.INSTANCE;
                str6 = InstructChar.getSEND_HEAD_2501();
                str2 = Command_2501.INSTANCE.getC_22050400000000();
                BleTool.sendInstruct$default(bleTool1, str6 + str2, null, null, 6, null);
              } else {
                Log.e(((DFUAndOTAUpdatingActivity)str2).TAG, "File verification failed");
                str2.showErrorDialog("0x2203");
              } 
            } 
          } 
        case 1538:
          if (bleTool1.equals("02")) {
            str6 = str6.substring(20, 22);
            Intrinsics.checkNotNullExpressionValue(str6, "substring(...)");
            if (Intrinsics.areEqual(str6, "00")) {
              Log.e(((DFUAndOTAUpdatingActivity)str2).TAG, "Front derailleur firmware: Flash erased successfully");
              textView2 = ((ActUpdatingBinding)str2.getBinding()).tvUpdatingContent;
              str6 = str2.getString(R.string.underway);
              String str = str2.getString(R.string.updating_txt_4);
              textView2.setText(str6 + str);
              ((ActUpdatingBinding)str2.getBinding()).ivDfuBanner2.setImageResource(R.drawable.dfu_update_3);
              ((ActUpdatingBinding)str2.getBinding()).ivUpdating2.setImageResource(R.drawable.ic_check);
              ((ActUpdatingBinding)str2.getBinding()).tvUpdating2.setTextColor(ContextCompat.getColor((Context)str2, R.color.white));
              ((ActUpdatingBinding)str2.getBinding()).ivDfuArrow.setImageResource(R.drawable.dfu_next);
              File file4 = ((DFUAndOTAUpdatingActivity)str2).OTAFile;
              File file3 = file2;
              if (file4 != null)
                arrayOfByte = FilesKt.readBytes(file4); 
              ArrayList<byte[]> arrayList = new ArrayList();
              int i = 0;
              while (true) {
                Intrinsics.checkNotNull(arrayOfByte);
                if (i < arrayOfByte.length) {
                  int k;
                  int j = i + 230;
                  if (j > arrayOfByte.length) {
                    k = arrayOfByte.length;
                  } else {
                    k = j;
                  } 
                  arrayList.add(ArraysKt.copyOfRange(arrayOfByte, i, k));
                  i = j;
                  continue;
                } 
                for (byte[] arrayOfByte : arrayList)
                  ((DFUAndOTAUpdatingActivity)str2).otaArray.add(arrayOfByte); 
                Log.e(((DFUAndOTAUpdatingActivity)str2).TAG, String.valueOf(((DFUAndOTAUpdatingActivity)str2).otaArray.size()));
                textView1 = ((ActUpdatingBinding)str2.getBinding()).tvUpdating2;
                str7 = str2.getString(R.string.updating_txt_4);
                textView1.setText(str7 + " (0%)");
                textView1 = (TextView)((DFUAndOTAUpdatingActivity)str2).otaArray.get(0);
                Intrinsics.checkNotNullExpressionValue(textView1, "get(...)");
                str2.sendByteInstruct((byte[])textView1, ((DFUAndOTAUpdatingActivity)str2).address);
                break;
              } 
            } else {
              str2.showErrorDialog("0x2202");
            } 
          } 
        case 1537:
          if (str7.equals("01")) {
            str1 = textView1.substring(20, 22);
            Intrinsics.checkNotNullExpressionValue(str1, "substring(...)");
            if (Intrinsics.areEqual(str1, "00")) {
              Log.e(((DFUAndOTAUpdatingActivity)str2).TAG, "Firmware update handshake succeeded");
              File file = ((DFUAndOTAUpdatingActivity)str2).OTAFile;
              TextView textView = textView2;
              if (file != null) {
                String str = Integer.toString((int)file.length(), CharsKt.checkRadix(16));
                Intrinsics.checkNotNullExpressionValue(str, "toString(...)");
                textView = textView2;
                if (str != null) {
                  str1 = str.toUpperCase(Locale.ROOT);
                  Intrinsics.checkNotNullExpressionValue(str1, "toUpperCase(...)");
                } 
              } 
              if (str1 != null) {
                BleTool bleTool2 = BleTool.INSTANCE;
                str2 = InstructChar.getSEND_HEAD_2501();
                str7 = Command_2501.INSTANCE.getC_220502();
                str1 = ExtensionsKt.addZeroForNum(str1, 8);
                BleTool.sendInstruct$default(bleTool2, str2 + str7 + str1, null, null, 6, null);
              } 
            } else {
              str2.showErrorDialog("0x2201");
            } 
          } 
        case 1536:
          break;
      } 
      if (!str7.equals("00"));
      str1 = str1.substring(20, 22);
      Intrinsics.checkNotNullExpressionValue(str1, "substring(...)");
      if (Intrinsics.areEqual(str1, "00")) {
        Log.e(((DFUAndOTAUpdatingActivity)str2).TAG, "Front derailleur OTA started successfully");
        bleTool = BleTool.INSTANCE;
        str2 = InstructChar.getSEND_HEAD_2501();
        str1 = Command_2501.INSTANCE.getC_22050100000000();
        BleTool.sendInstruct$default(bleTool, str2 + str1, null, null, 6, null);
      } 
      str2.showErrorDialog("0x2200");
    } 
    if (StringsKt.contains$default(str5, bleTool + "23", false, 2, null)) {
      str2.timerCancel();
      str1 = str1.substring(18, 20);
      Intrinsics.checkNotNullExpressionValue(str1, "substring(...)");
      if (Intrinsics.areEqual(str1, "00")) {
        float f;
        int i = ((DFUAndOTAUpdatingActivity)str2).sendNum + 1;
        ((DFUAndOTAUpdatingActivity)str2).sendNum = i;
        if (((DFUAndOTAUpdatingActivity)str2).upgradeCategory == 3) {
          f = i / ((DFUAndOTAUpdatingActivity)str2).otaArray.size() * 100 / 2;
        } else {
          f = i / ((DFUAndOTAUpdatingActivity)str2).otaArray.size() * 100;
        } 
        ((DFUAndOTAUpdatingActivity)str2).updatingProgress = (int)f;
        TextView textView = ((ActUpdatingBinding)str2.getBinding()).tvUpdating2;
        String str = str2.getString(R.string.updating_txt_4);
        i = ((DFUAndOTAUpdatingActivity)str2).updatingProgress;
        textView.setText(str + " (" + i + "%)");
        if (((DFUAndOTAUpdatingActivity)str2).sendNum <= ((DFUAndOTAUpdatingActivity)str2).otaArray.size() - 1) {
          ((DFUAndOTAUpdatingActivity)str2).address += 230;
          textView = (TextView)((DFUAndOTAUpdatingActivity)str2).otaArray.get(((DFUAndOTAUpdatingActivity)str2).sendNum);
          Intrinsics.checkNotNullExpressionValue(textView, "get(...)");
          str2.sendByteInstruct((byte[])textView, ((DFUAndOTAUpdatingActivity)str2).address);
          str2.timerStart();
        } 
        BleTool bleTool1 = BleTool.INSTANCE;
        str2 = InstructChar.getSEND_HEAD_2501();
        str = Command_2501.INSTANCE.getC_22050300000000();
        BleTool.sendInstruct$default(bleTool1, str2 + str, null, null, 6, null);
      } 
      str2.timerStart();
    } 
  }
  
  private final void sendByteInstruct(byte[] paramArrayOfbyte, int paramInt) {
    byte[] arrayOfByte = ByteBuffer.allocate(4).putInt(paramInt).array();
    BleTool bleTool = BleTool.INSTANCE;
    Intrinsics.checkNotNull(arrayOfByte);
    bleTool.sendByteInstruct(paramArrayOfbyte, arrayOfByte, new DFUAndOTAUpdatingActivity$sendByteInstruct$1());
  }
  
  private final void showBackDialog() {
    CustomDialog.build().setMaskColor(getColor(R.color.dialogMaskColor)).setCustomView(new DFUAndOTAUpdatingActivity$showBackDialog$1(R.layout.dialog_tip)).show();
  }
  
  private final void showErrorDialog(String paramString) {
    CustomDialog.build().setMaskColor(getColor(R.color.dialogMaskColor)).setCustomView(new DFUAndOTAUpdatingActivity$showErrorDialog$1(paramString, R.layout.dialog_tip_img)).show();
  }
  
  public final String getDownUrl() {
    return this.downUrl;
  }
  
  public final String getOriginalFilePath() {
    return this.originalFilePath;
  }
  
  public final String getUnzipPath() {
    return this.unzipPath;
  }
  
  public final int getUpdatingProgress() {
    return this.updatingProgress;
  }
  
  public final int getUpgradeCategory() {
    return this.upgradeCategory;
  }
  
  public void initData() {
    ExtensionsKt.finishSpeciallyActivity$default(RDUpdateInfoActivity.class, false, 2, null);
    ExtensionsKt.finishSpeciallyActivity$default(DeviceManage2202Activity.class, false, 2, null);
  }
  
  public void initListener() {
    ((ActUpdatingBinding)getBinding()).include5.ivBack.setOnClickListener(new DFUAndOTAUpdatingActivity$$ExternalSyntheticLambda2(this));
    ((ActUpdatingBinding)getBinding()).tvFinish.setOnClickListener(new DFUAndOTAUpdatingActivity$$ExternalSyntheticLambda3(this));
  }
  
  public void initView() {
    EventBus.getDefault().register(this);
    MyApplication.Companion.getDefault().setIsdfuing(true);
    ((ActUpdatingBinding)getBinding()).include5.tvTitle.setText(getString(R.string.update_device));
    TextView textView = ((ActUpdatingBinding)getBinding()).tvUpdatingContent;
    String str3 = getString(R.string.underway);
    String str1 = getString(R.string.updating_txt_2);
    textView.setText(str3 + str1);
    String str2 = getIntent().getStringExtra("downUrl");
    str1 = str2;
    if (str2 == null)
      str1 = ""; 
    this.downUrl = str1;
    this.upgradeCategory = getIntent().getIntExtra("upgradeCategory", 2);
    BleDevice bleDevice = BleTool.INSTANCE.getMBleDevice();
    Intrinsics.checkNotNull(bleDevice);
    this.sn = bleDevice.getName();
    downloadFile();
    DfuUtils.getInstance().setDfuProgressListener((Context)this, this);
    BleManager.getInstance().notify(BleTool.INSTANCE.getMBleDevice(), BleDefinedUUIDs.Service.NORDIC_UART.toString(), BleDefinedUUIDs.Characteristic.TX_CHARACTERISTIC.toString(), new DFUAndOTAUpdatingActivity$initView$1());
  }
  
  protected void onDestroy() {
    super.onDestroy();
    MyApplication.Companion.getDefault().setIsdfuing(false);
    DfuUtils.getInstance().dispose((Context)this, this);
    EventBus.getDefault().unregister(this);
  }
  
  public void onDeviceConnected(String paramString) {
    Intrinsics.checkNotNullParameter(paramString, "deviceAddress");
  }
  
  public void onDeviceConnecting(String paramString) {
    Intrinsics.checkNotNullParameter(paramString, "deviceAddress");
    TextView textView = ((ActUpdatingBinding)getBinding()).tvUpdatingContent;
    String str = getString(R.string.underway);
    paramString = getString(R.string.updating_txt_3);
    textView.setText(str + paramString);
  }
  
  public void onDeviceDisconnected(String paramString) {
    Intrinsics.checkNotNullParameter(paramString, "deviceAddress");
  }
  
  public void onDeviceDisconnecting(String paramString) {}
  
  public void onDfuAborted(String paramString) {
    Intrinsics.checkNotNullParameter(paramString, "deviceAddress");
    (new Handler(Looper.getMainLooper())).postDelayed(new DFUAndOTAUpdatingActivity$$ExternalSyntheticLambda4(this), 200L);
  }
  
  public void onDfuCompleted(String paramString) {
    Intrinsics.checkNotNullParameter(paramString, "deviceAddress");
    ((ActUpdatingBinding)getBinding()).tvUpdatingContent.setText(getString(R.string.update_finish));
    ((ActUpdatingBinding)getBinding()).ivDfuBanner3.setImageResource(R.drawable.dfu_update_5);
    ((ActUpdatingBinding)getBinding()).ivUpdating3.setImageResource(R.drawable.ic_check);
    ((ActUpdatingBinding)getBinding()).tvUpdating3.setTextColor(getColor(R.color.white));
    deleteUpdateFile();
    ((ActUpdatingBinding)getBinding()).tvFinish.setBackgroundResource(R.drawable.btn_confirm_shape);
    ((ActUpdatingBinding)getBinding()).tvFinish.setText(getString(R.string.update_finish));
    ((ActUpdatingBinding)getBinding()).tvFinish.setEnabled(true);
    MyApplication.Companion.getDefault().setIsdfuing(false);
    ExtensionsKt.finishSpeciallyActivity$default(Detail2202Activity.class, false, 2, null);
    updateEquipmentVersion();
    if (this.resumed)
      (new Handler(Looper.getMainLooper())).postDelayed(new DFUAndOTAUpdatingActivity$$ExternalSyntheticLambda0(this), 200L); 
  }
  
  public void onDfuProcessStarted(String paramString) {
    Intrinsics.checkNotNullParameter(paramString, "deviceAddress");
  }
  
  public void onDfuProcessStarting(String paramString) {
    Intrinsics.checkNotNullParameter(paramString, "deviceAddress");
    TextView textView = ((ActUpdatingBinding)getBinding()).tvUpdatingContent;
    String str1 = getString(R.string.underway);
    String str2 = getString(R.string.updating_txt_4);
    textView.setText(str1 + str2);
    ((ActUpdatingBinding)getBinding()).ivDfuBanner2.setImageResource(R.drawable.dfu_update_3);
    ((ActUpdatingBinding)getBinding()).ivUpdating2.setImageResource(R.drawable.ic_check);
    ((ActUpdatingBinding)getBinding()).tvUpdating2.setTextColor(ContextCompat.getColor((Context)this, R.color.white));
    ((ActUpdatingBinding)getBinding()).ivDfuArrow.setImageResource(R.drawable.dfu_next);
    int i = this.upgradeCategory;
    if (i != 1) {
      if (i == 3) {
        textView = ((ActUpdatingBinding)getBinding()).tvUpdating2;
        str1 = getString(R.string.updating_txt_4);
        textView.setText(str1 + " 50%");
      } 
    } else {
      textView = ((ActUpdatingBinding)getBinding()).tvUpdating2;
      str1 = getString(R.string.updating_txt_4);
      textView.setText(str1 + " 0%");
    } 
  }
  
  public void onEnablingDfuMode(String paramString) {
    Intrinsics.checkNotNullParameter(paramString, "deviceAddress");
  }
  
  public void onError(String paramString1, int paramInt1, int paramInt2, String paramString2) {
    Intrinsics.checkNotNullParameter(paramString1, "deviceAddress");
    ((ActUpdatingBinding)getBinding()).tvUpdating3.setTextColor(getColor(R.color.dfuDark));
    ((ActUpdatingBinding)getBinding()).tvUpdatingContent.setText(getString(R.string.dfu_update_error));
    ((ActUpdatingBinding)getBinding()).tvFinish.setEnabled(true);
    MyApplication.Companion.getDefault().setIsdfuing(false);
    ((ActUpdatingBinding)getBinding()).tvFinish.setBackgroundResource(R.drawable.btn_confirm_shape);
    ((ActUpdatingBinding)getBinding()).tvFinish.setText(getString(R.string.fail));
    CustomDialog.build().setMaskColor(getColor(R.color.dialogMaskColor)).setCustomView(new DFUAndOTAUpdatingActivity$onError$1(paramInt2, paramString2, this, R.layout.dialog_tip_2)).show();
  }
  
  @Subscribe(threadMode = ThreadMode.MAIN)
  public final void onEvent(BleAnswerEvent paramBleAnswerEvent) {
    Intrinsics.checkNotNullParameter(paramBleAnswerEvent, "event");
    if (Intrinsics.areEqual(paramBleAnswerEvent.title, "notify")) {
      Log.e(getClass().getName(), paramBleAnswerEvent.content);
      runOnUiThread(new DFUAndOTAUpdatingActivity$$ExternalSyntheticLambda1(paramBleAnswerEvent.content, InstructChar.getANSWER_HEAD_2501(), this));
    } 
  }
  
  public void onFirmwareValidating(String paramString) {
    Intrinsics.checkNotNullParameter(paramString, "deviceAddress");
  }
  
  public boolean onKeyDown(int paramInt, KeyEvent paramKeyEvent) {
    if (paramInt == 4) {
      Intrinsics.checkNotNull(paramKeyEvent);
      if (paramKeyEvent.getAction() == 0) {
        if (!MyApplication.Companion.getDefault().getIsdfuing()) {
          finish();
        } else {
          showBackDialog();
        } 
        return true;
      } 
    } 
    return super.onKeyDown(paramInt, paramKeyEvent);
  }
  
  protected void onPause() {
    super.onPause();
    this.resumed = false;
  }
  
  public void onProgressChanged(String paramString, int paramInt1, float paramFloat1, float paramFloat2, int paramInt2, int paramInt3) {
    Intrinsics.checkNotNullParameter(paramString, "deviceAddress");
    paramInt2 = this.upgradeCategory;
    if (paramInt2 != 1) {
      if (paramInt2 == 3)
        this.updatingProgress = paramInt1 / 2 + 50; 
    } else {
      this.updatingProgress = paramInt1;
    } 
    TextView textView = ((ActUpdatingBinding)getBinding()).tvUpdating2;
    paramString = getString(R.string.updating_txt_4);
    paramInt1 = this.updatingProgress;
    textView.setText(paramString + " (" + paramInt1 + "%)");
  }
  
  protected void onResume() {
    super.onResume();
    this.resumed = true;
  }
  
  public final void setDownUrl(String paramString) {
    Intrinsics.checkNotNullParameter(paramString, "<set-?>");
    this.downUrl = paramString;
  }
  
  public final void setUpdatingProgress(int paramInt) {
    this.updatingProgress = paramInt;
  }
  
  public final void setUpgradeCategory(int paramInt) {
    this.upgradeCategory = paramInt;
  }
  
  public final void timerCancel() {
    this.timer.cancel();
  }
  
  public final void timerStart() {
    Timer timer = new Timer();
    this.timer = timer;
    timer.schedule(new DFUAndOTAUpdatingActivity$timerStart$1(), 5000L);
  }
  
  public final void updateEquipmentVersion() {
    RetrofitManager.INSTANCE.getService().updateEquipmentVersion(MapsKt.hashMapOf(new Pair[] { TuplesKt.to("snNumber", this.sn) })).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe((Observer)new DFUAndOTAUpdatingActivity$updateEquipmentVersion$1(this));
  }
  
  @Metadata(d1 = {"\000e\n\000\n\002\030\002\n\000\n\002\020\002\n\000\n\002\030\002\n\002\b\002\n\002\020\b\n\000\n\002\020%\n\002\020\016\n\002\020!\n\002\b\005\n\002\030\002\n\000\n\002\030\002\n\000\n\002\030\002\n\002\b\002\n\002\030\002\n\000\n\002\020\013\n\000\n\002\030\002\n\002\b\002\n\002\020\t\n\002\b\004\n\002\030\002\n\000*\001\000\b\n\030\0002\0020\001J\020\020\002\032\0020\0032\006\020\004\032\0020\005H\026J2\020\006\032\0020\0032\006\020\004\032\0020\0052\006\020\007\032\0020\b2\030\020\t\032\024\022\004\022\0020\013\022\n\022\b\022\004\022\0020\0130\f0\nH\026J:\020\r\032\0020\0032\006\020\004\032\0020\0052\006\020\007\032\0020\b2\006\020\016\032\0020\b2\030\020\017\032\024\022\004\022\0020\013\022\n\022\b\022\004\022\0020\0130\f0\nH\026J*\020\020\032\0020\0032\006\020\004\032\0020\0052\006\020\021\032\0020\0222\b\020\023\032\004\030\0010\0242\006\020\025\032\0020\026H\026J(\020\027\032\0020\0032\006\020\004\032\0020\0052\006\020\030\032\0020\0312\006\020\032\032\0020\0332\006\020\034\032\0020\035H\026J(\020\036\032\0020\0032\006\020\004\032\0020\0052\006\020\007\032\0020\b2\006\020\037\032\0020 2\006\020!\032\0020\026H\026J \020\"\032\0020\0032\006\020\004\032\0020\0052\006\020#\032\0020 2\006\020\025\032\0020\026H\026J*\020$\032\0020\0032\006\020\004\032\0020\0052\006\020\007\032\0020\b2\b\020\030\032\004\030\0010%2\006\020!\032\0020\026H\026¨\006&"}, d2 = {"com/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity$downloadFile$1", "Lcom/liulishuo/okdownload/core/listener/DownloadListener4WithSpeed;", "taskStart", "", "task", "Lcom/liulishuo/okdownload/DownloadTask;", "connectStart", "blockIndex", "", "requestHeaderFields", "", "", "", "connectEnd", "responseCode", "responseHeaderFields", "taskEnd", "cause", "Lcom/liulishuo/okdownload/core/cause/EndCause;", "realCause", "Ljava/lang/Exception;", "taskSpeed", "Lcom/liulishuo/okdownload/SpeedCalculator;", "infoReady", "info", "Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;", "fromBreakpoint", "", "model", "Lcom/liulishuo/okdownload/core/listener/assist/Listener4SpeedAssistExtend$Listener4SpeedModel;", "progressBlock", "currentBlockOffset", "", "blockSpeed", "progress", "currentOffset", "blockEnd", "Lcom/liulishuo/okdownload/core/breakpoint/BlockInfo;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class DFUAndOTAUpdatingActivity$downloadFile$1 extends DownloadListener4WithSpeed {
    final DFUAndOTAUpdatingActivity this$0;
    
    public void blockEnd(DownloadTask param1DownloadTask, int param1Int, BlockInfo param1BlockInfo, SpeedCalculator param1SpeedCalculator) {
      Intrinsics.checkNotNullParameter(param1DownloadTask, "task");
      Intrinsics.checkNotNullParameter(param1SpeedCalculator, "blockSpeed");
    }
    
    public void connectEnd(DownloadTask param1DownloadTask, int param1Int1, int param1Int2, Map<String, List<String>> param1Map) {
      Intrinsics.checkNotNullParameter(param1DownloadTask, "task");
      Intrinsics.checkNotNullParameter(param1Map, "responseHeaderFields");
    }
    
    public void connectStart(DownloadTask param1DownloadTask, int param1Int, Map<String, List<String>> param1Map) {
      Intrinsics.checkNotNullParameter(param1DownloadTask, "task");
      Intrinsics.checkNotNullParameter(param1Map, "requestHeaderFields");
    }
    
    public void infoReady(DownloadTask param1DownloadTask, BreakpointInfo param1BreakpointInfo, boolean param1Boolean, Listener4SpeedAssistExtend.Listener4SpeedModel param1Listener4SpeedModel) {
      Intrinsics.checkNotNullParameter(param1DownloadTask, "task");
      Intrinsics.checkNotNullParameter(param1BreakpointInfo, "info");
      Intrinsics.checkNotNullParameter(param1Listener4SpeedModel, "model");
    }
    
    public void progress(DownloadTask param1DownloadTask, long param1Long, SpeedCalculator param1SpeedCalculator) {
      Intrinsics.checkNotNullParameter(param1DownloadTask, "task");
      Intrinsics.checkNotNullParameter(param1SpeedCalculator, "taskSpeed");
    }
    
    public void progressBlock(DownloadTask param1DownloadTask, int param1Int, long param1Long, SpeedCalculator param1SpeedCalculator) {
      Intrinsics.checkNotNullParameter(param1DownloadTask, "task");
      Intrinsics.checkNotNullParameter(param1SpeedCalculator, "blockSpeed");
    }
    
    public void taskEnd(DownloadTask param1DownloadTask, EndCause param1EndCause, Exception param1Exception, SpeedCalculator param1SpeedCalculator) {
      Intrinsics.checkNotNullParameter(param1DownloadTask, "task");
      Intrinsics.checkNotNullParameter(param1EndCause, "cause");
      Intrinsics.checkNotNullParameter(param1SpeedCalculator, "taskSpeed");
      if (param1EndCause == EndCause.COMPLETED) {
        (DFUAndOTAUpdatingActivity.access$getBinding(DFUAndOTAUpdatingActivity.this)).ivUpdating1.setImageResource(R.drawable.ic_check);
        (DFUAndOTAUpdatingActivity.access$getBinding(DFUAndOTAUpdatingActivity.this)).tvUpdating1.setTextColor(ContextCompat.getColor((Context)DFUAndOTAUpdatingActivity.this, R.color.white));
        (DFUAndOTAUpdatingActivity.access$getBinding(DFUAndOTAUpdatingActivity.this)).ivDfuBanner1.setImageResource(R.drawable.dfu_update_1);
        if (FileUtils.createOrExistsDir(DFUAndOTAUpdatingActivity.this.getUnzipPath())) {
          BleTool bleTool;
          List list = ZipUtils.unzipFile(DFUAndOTAUpdatingActivity.this.getOriginalFilePath(), DFUAndOTAUpdatingActivity.this.getUnzipPath());
          DFUAndOTAUpdatingActivity dFUAndOTAUpdatingActivity = DFUAndOTAUpdatingActivity.this;
          Intrinsics.checkNotNull(list);
          for (File file : list) {
            String str = file.getName();
            Intrinsics.checkNotNullExpressionValue(str, "getName(...)");
            if (StringsKt.contains$default(str, ".zip", false, 2, null))
              dFUAndOTAUpdatingActivity.DFUFile = file; 
            str = file.getName();
            Intrinsics.checkNotNullExpressionValue(str, "getName(...)");
            if (StringsKt.contains$default(str, ".bin", false, 2, null))
              dFUAndOTAUpdatingActivity.OTAFile = file; 
          } 
          int i = dFUAndOTAUpdatingActivity.getUpgradeCategory();
          if (i != 1) {
            if ((i == 2 || i == 3) && dFUAndOTAUpdatingActivity.OTAFile != null) {
              bleTool = BleTool.INSTANCE;
              String str1 = InstructChar.getSEND_HEAD_2501();
              String str2 = Command_2501.INSTANCE.getC_22050000000000();
              BleTool.sendInstruct$default(bleTool, str1 + str2, null, null, 6, null);
            } 
          } else if (((DFUAndOTAUpdatingActivity)bleTool).DFUFile != null) {
            DfuUtils dfuUtils = DfuUtils.getInstance();
            Context context = (Context)bleTool;
            BleDevice bleDevice = BleTool.INSTANCE.getMBleDevice();
            Intrinsics.checkNotNull(bleDevice);
            String str2 = bleDevice.getMac();
            String str1 = ((DFUAndOTAUpdatingActivity)bleTool).sn;
            File file = ((DFUAndOTAUpdatingActivity)bleTool).DFUFile;
            Intrinsics.checkNotNull(file);
            dfuUtils.startUpdate(context, str2, str1, file.getAbsolutePath());
          } 
        } 
      } else {
        (DFUAndOTAUpdatingActivity.access$getBinding(DFUAndOTAUpdatingActivity.this)).tvUpdatingContent.setText(DFUAndOTAUpdatingActivity.this.getString(R.string.download_error));
        DFUAndOTAUpdatingActivity dFUAndOTAUpdatingActivity = DFUAndOTAUpdatingActivity.this;
        Context context = (Context)dFUAndOTAUpdatingActivity;
        String str = dFUAndOTAUpdatingActivity.getString(R.string.download_error);
        Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
        ExtensionsKt.showToast(context, str);
        (DFUAndOTAUpdatingActivity.access$getBinding(DFUAndOTAUpdatingActivity.this)).tvFinish.setEnabled(true);
        MyApplication.Companion.getDefault().setIsdfuing(false);
        (DFUAndOTAUpdatingActivity.access$getBinding(DFUAndOTAUpdatingActivity.this)).tvFinish.setBackgroundResource(R.drawable.btn_confirm_shape);
        (DFUAndOTAUpdatingActivity.access$getBinding(DFUAndOTAUpdatingActivity.this)).tvFinish.setText(DFUAndOTAUpdatingActivity.this.getString(R.string.fail));
      } 
    }
    
    public void taskStart(DownloadTask param1DownloadTask) {
      Intrinsics.checkNotNullParameter(param1DownloadTask, "task");
    }
  }
  
  @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity$fdUpdateError$1", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "dialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class DFUAndOTAUpdatingActivity$fdUpdateError$1 extends OnBindView<CustomDialog> {
    final DFUAndOTAUpdatingActivity this$0;
    
    DFUAndOTAUpdatingActivity$fdUpdateError$1(int param1Int) {
      super(param1Int);
    }
    
    private static final void onBind$lambda$1$lambda$0(CustomDialog param1CustomDialog, DFUAndOTAUpdatingActivity param1DFUAndOTAUpdatingActivity, View param1View) {
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
      param1DFUAndOTAUpdatingActivity.finish();
    }
    
    public void onBind(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1View);
      DFUAndOTAUpdatingActivity dFUAndOTAUpdatingActivity = DFUAndOTAUpdatingActivity.this;
      TextView textView = (TextView)param1View.findViewById(R.id.dialog_tip);
      String str = dFUAndOTAUpdatingActivity.getString(R.string.firmware_upgrade_error_tips);
      textView.setText(str + " 0x2204");
      textView.setGravity(8388611);
      ((TextView)param1View.findViewById(R.id.tv_ok)).setOnClickListener(new DFUAndOTAUpdatingActivity$fdUpdateError$1$$ExternalSyntheticLambda0(param1CustomDialog, dFUAndOTAUpdatingActivity));
    }
  }
  
  @Metadata(d1 = {"\000!\n\000\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\002\b\002\n\002\020\022\n\000*\001\000\b\n\030\0002\0020\001J\b\020\002\032\0020\003H\026J\022\020\004\032\0020\0032\b\020\005\032\004\030\0010\006H\026J\022\020\007\032\0020\0032\b\020\b\032\004\030\0010\tH\027¨\006\n"}, d2 = {"com/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity$initView$1", "Lcom/clj/fastble/callback/BleNotifyCallback;", "onNotifySuccess", "", "onNotifyFailure", "exception", "Lcom/clj/fastble/exception/BleException;", "onCharacteristicChanged", "data", "", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class DFUAndOTAUpdatingActivity$initView$1 extends BleNotifyCallback {
    final DFUAndOTAUpdatingActivity this$0;
    
    private static final void onCharacteristicChanged$lambda$0(byte[] param1ArrayOfbyte, DFUAndOTAUpdatingActivity param1DFUAndOTAUpdatingActivity) {
      LogUtils.eTag("onSuccessChar", new Object[] { ByteTransformUtil.bytesToHex(param1ArrayOfbyte) });
      String str1 = ByteTransformUtil.bytesToHex(param1ArrayOfbyte);
      Intrinsics.checkNotNullExpressionValue(str1, "bytesToHex(...)");
      str1 = str1.toUpperCase(Locale.ROOT);
      Intrinsics.checkNotNullExpressionValue(str1, "toUpperCase(...)");
      String str2 = str1;
      if (StringsKt.contains$default(str2, "EEEEEE", false, 2, null)) {
        TipDialog.show(param1DFUAndOTAUpdatingActivity.getString(R.string.password_error), WaitDialog.TYPE.ERROR, 500L).setDialogLifecycleCallback(new DFUAndOTAUpdatingActivity$initView$1$onCharacteristicChanged$1$1());
      } else {
        String str = InstructChar.getANSWER_HEAD_2501();
        if (StringsKt.contains$default(str2, str + "22", false, 2, null)) {
          EventBus.getDefault().post(new BleAnswerEvent("notify", str1));
        } else if (StringsKt.contains$default(str2, str + "23", false, 2, null)) {
          EventBus.getDefault().post(new BleAnswerEvent("notify", str1));
        } 
      } 
    }
    
    public void onCharacteristicChanged(byte[] param1ArrayOfbyte) {
      DFUAndOTAUpdatingActivity dFUAndOTAUpdatingActivity = DFUAndOTAUpdatingActivity.this;
      dFUAndOTAUpdatingActivity.runOnUiThread(new DFUAndOTAUpdatingActivity$initView$1$$ExternalSyntheticLambda0(param1ArrayOfbyte, dFUAndOTAUpdatingActivity));
    }
    
    public void onNotifyFailure(BleException param1BleException) {
      WaitDialog.dismiss();
    }
    
    public void onNotifySuccess() {
      LogUtils.eTag("onSuccess", new Object[] { "notify success" });
    }
    
    @Metadata(d1 = {"\000\027\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\002H\026¨\006\006"}, d2 = {"com/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity$initView$1$onCharacteristicChanged$1$1", "Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;", "Lcom/kongzue/dialogx/dialogs/WaitDialog;", "onDismiss", "", "dialog", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
    public static final class DFUAndOTAUpdatingActivity$initView$1$onCharacteristicChanged$1$1 extends DialogLifecycleCallback<WaitDialog> {
      final DFUAndOTAUpdatingActivity this$0;
      
      public void onDismiss(WaitDialog param1WaitDialog) {
        super.onDismiss((BaseDialog)param1WaitDialog);
        DFUAndOTAUpdatingActivity.this.finish();
      }
    }
  }
  
  @Metadata(d1 = {"\000\027\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\002H\026¨\006\006"}, d2 = {"com/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity$initView$1$onCharacteristicChanged$1$1", "Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;", "Lcom/kongzue/dialogx/dialogs/WaitDialog;", "onDismiss", "", "dialog", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class DFUAndOTAUpdatingActivity$initView$1$onCharacteristicChanged$1$1 extends DialogLifecycleCallback<WaitDialog> {
    final DFUAndOTAUpdatingActivity this$0;
    
    public void onDismiss(WaitDialog param1WaitDialog) {
      super.onDismiss((BaseDialog)param1WaitDialog);
      DFUAndOTAUpdatingActivity.this.finish();
    }
  }
  
  @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity$onError$1", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "dialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class DFUAndOTAUpdatingActivity$onError$1 extends OnBindView<CustomDialog> {
    final int $error;
    
    final int $errorType;
    
    final String $message;
    
    final DFUAndOTAUpdatingActivity this$0;
    
    DFUAndOTAUpdatingActivity$onError$1(int param1Int2, String param1String, DFUAndOTAUpdatingActivity param1DFUAndOTAUpdatingActivity, int param1Int3) {
      super(param1Int3);
    }
    
    private static final void onBind$lambda$1$lambda$0(DFUAndOTAUpdatingActivity param1DFUAndOTAUpdatingActivity, CustomDialog param1CustomDialog, View param1View) {
      param1DFUAndOTAUpdatingActivity.deleteUpdateFile();
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
      param1DFUAndOTAUpdatingActivity.finish();
    }
    
    public void onBind(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1View);
      int i = this.$error;
      int j = this.$errorType;
      String str = this.$message;
      DFUAndOTAUpdatingActivity dFUAndOTAUpdatingActivity = DFUAndOTAUpdatingActivity.this;
      ((TextView)param1View.findViewById(R.id.dialog_title)).setText("Error");
      TextView textView = (TextView)param1View.findViewById(R.id.dialog_tip);
      textView.setText("Error Code:" + i + "\nError Type:" + j + "\nError Content:" + str);
      textView.setGravity(8388611);
      ((TextView)param1View.findViewById(R.id.tv_ok)).setOnClickListener(new DFUAndOTAUpdatingActivity$onError$1$$ExternalSyntheticLambda0(dFUAndOTAUpdatingActivity, param1CustomDialog));
    }
  }
  
  @Metadata(d1 = {"\000'\n\000\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\b\n\002\b\002\n\002\020\022\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\0020\001J \020\002\032\0020\0032\006\020\004\032\0020\0052\006\020\006\032\0020\0052\006\020\007\032\0020\bH\026J\020\020\t\032\0020\0032\006\020\n\032\0020\013H\026¨\006\f"}, d2 = {"com/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity$sendByteInstruct$1", "Lcom/clj/fastble/callback/BleWriteCallback;", "onWriteSuccess", "", "current", "", "total", "justWrite", "", "onWriteFailure", "exception", "Lcom/clj/fastble/exception/BleException;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class DFUAndOTAUpdatingActivity$sendByteInstruct$1 extends BleWriteCallback {
    public void onWriteFailure(BleException param1BleException) {
      Intrinsics.checkNotNullParameter(param1BleException, "exception");
      LogUtils.eTag("onFailureWhite", new Object[] { "Failed to send command" });
    }
    
    public void onWriteSuccess(int param1Int1, int param1Int2, byte[] param1ArrayOfbyte) {
      Intrinsics.checkNotNullParameter(param1ArrayOfbyte, "justWrite");
      LogUtils.eTag("onSuccessWhite", new Object[] { HexUtil.formatHexString(param1ArrayOfbyte, true) });
    }
  }
  
  @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity$showBackDialog$1", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "dialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class DFUAndOTAUpdatingActivity$showBackDialog$1 extends OnBindView<CustomDialog> {
    final DFUAndOTAUpdatingActivity this$0;
    
    DFUAndOTAUpdatingActivity$showBackDialog$1(int param1Int) {
      super(param1Int);
    }
    
    private static final void onBind$lambda$2$lambda$0(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
    }
    
    private static final void onBind$lambda$2$lambda$1(CustomDialog param1CustomDialog, DFUAndOTAUpdatingActivity param1DFUAndOTAUpdatingActivity, View param1View) {
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
      param1DFUAndOTAUpdatingActivity.finish();
    }
    
    public void onBind(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1View);
      DFUAndOTAUpdatingActivity dFUAndOTAUpdatingActivity = DFUAndOTAUpdatingActivity.this;
      TextView textView = (TextView)param1View.findViewById(R.id.dialog_tip);
      textView.setText(dFUAndOTAUpdatingActivity.getString(R.string.upgrade_in_progress_tip));
      textView.setGravity(17);
      ((ImageView)param1View.findViewById(R.id.iv_cancel)).setOnClickListener(new DFUAndOTAUpdatingActivity$showBackDialog$1$$ExternalSyntheticLambda0(param1CustomDialog));
      ((ImageView)param1View.findViewById(R.id.iv_confirm)).setOnClickListener(new DFUAndOTAUpdatingActivity$showBackDialog$1$$ExternalSyntheticLambda1(param1CustomDialog, dFUAndOTAUpdatingActivity));
    }
  }
  
  @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity$showErrorDialog$1", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "dialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class DFUAndOTAUpdatingActivity$showErrorDialog$1 extends OnBindView<CustomDialog> {
    final String $msgType;
    
    final DFUAndOTAUpdatingActivity this$0;
    
    DFUAndOTAUpdatingActivity$showErrorDialog$1(String param1String, int param1Int) {
      super(param1Int);
    }
    
    private static final void onBind$lambda$2$lambda$0(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
      BleTool bleTool = BleTool.INSTANCE;
      String str1 = InstructChar.getSEND_HEAD_2501();
      String str2 = Command_2501.INSTANCE.getC_22050000000000();
      BleTool.sendInstruct$default(bleTool, str1 + str2, null, null, 6, null);
    }
    
    private static final void onBind$lambda$2$lambda$1(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
    }
    
    public void onBind(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1View);
      DFUAndOTAUpdatingActivity dFUAndOTAUpdatingActivity = DFUAndOTAUpdatingActivity.this;
      String str1 = this.$msgType;
      TextView textView = (TextView)param1View.findViewById(R.id.dialog_tip);
      String str2 = dFUAndOTAUpdatingActivity.getString(R.string.firmware_upgrade_error_tips);
      textView.setText(str2 + " " + str1);
      textView.setGravity(8388611);
      ((TextView)param1View.findViewById(R.id.tv_ok)).setOnClickListener(new DFUAndOTAUpdatingActivity$showErrorDialog$1$$ExternalSyntheticLambda0(param1CustomDialog));
      ((TextView)param1View.findViewById(R.id.tv_cancel)).setOnClickListener(new DFUAndOTAUpdatingActivity$showErrorDialog$1$$ExternalSyntheticLambda1(param1CustomDialog));
    }
  }
  
  @Metadata(d1 = {"\000\021\n\000\n\002\030\002\n\000\n\002\020\002\n\000*\001\000\b\n\030\0002\0020\001J\b\020\002\032\0020\003H\026¨\006\004"}, d2 = {"com/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity$timerStart$1", "Ljava/util/TimerTask;", "run", "", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class DFUAndOTAUpdatingActivity$timerStart$1 extends TimerTask {
    final DFUAndOTAUpdatingActivity this$0;
    
    private static final void run$lambda$0(DFUAndOTAUpdatingActivity param1DFUAndOTAUpdatingActivity) {
      if (param1DFUAndOTAUpdatingActivity.filesResendNum < 4) {
        Context context = (Context)param1DFUAndOTAUpdatingActivity;
        int i = param1DFUAndOTAUpdatingActivity.filesResendNum;
        ExtensionsKt.showToast(context, "Retry send attempt: " + i + " times");
        context = param1DFUAndOTAUpdatingActivity.otaArray.get(param1DFUAndOTAUpdatingActivity.sendNum);
        Intrinsics.checkNotNullExpressionValue(context, "get(...)");
        param1DFUAndOTAUpdatingActivity.sendByteInstruct((byte[])context, param1DFUAndOTAUpdatingActivity.address);
        param1DFUAndOTAUpdatingActivity.timerStart();
      } else {
        param1DFUAndOTAUpdatingActivity.timerCancel();
      } 
    }
    
    public void run() {
      int i = DFUAndOTAUpdatingActivity.this.filesResendNum;
      DFUAndOTAUpdatingActivity.this.filesResendNum = i + 1;
      if (DFUAndOTAUpdatingActivity.this.filesResendNum > 3) {
        DFUAndOTAUpdatingActivity.this.filesResendNum = 0;
        DFUAndOTAUpdatingActivity.this.timerCancel();
        DFUAndOTAUpdatingActivity.this.showErrorDialog("0x23");
        return;
      } 
      DFUAndOTAUpdatingActivity dFUAndOTAUpdatingActivity = DFUAndOTAUpdatingActivity.this;
      dFUAndOTAUpdatingActivity.runOnUiThread(new DFUAndOTAUpdatingActivity$timerStart$1$$ExternalSyntheticLambda0(dFUAndOTAUpdatingActivity));
    }
  }
  
  @Metadata(d1 = {"\000%\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\002\b\002\n\002\030\002\n\002\b\003*\001\000\b\n\030\0002\n\022\006\022\004\030\0010\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\006H\024J\020\020\007\032\0020\0042\006\020\b\032\0020\tH\026J\022\020\n\032\0020\0042\b\020\013\032\004\030\0010\002H\025¨\006\f"}, d2 = {"com/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity$updateEquipmentVersion$1", "Lcom/ltwoo/estep/base/RxSubscriber;", "Lcom/ltwoo/estep/base/BaseBean;", "_onError", "", "message", "", "onSubscribe", "d", "Lio/reactivex/rxjava3/disposables/Disposable;", "_onNext", "t", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class DFUAndOTAUpdatingActivity$updateEquipmentVersion$1 extends RxSubscriber<BaseBean> {
    DFUAndOTAUpdatingActivity$updateEquipmentVersion$1(DFUAndOTAUpdatingActivity param1DFUAndOTAUpdatingActivity) {
      super((Context)param1DFUAndOTAUpdatingActivity, true);
    }
    
    protected void _onError(String param1String) {}
    
    protected void _onNext(BaseBean param1BaseBean) {}
    
    public void onSubscribe(Disposable param1Disposable) {
      Intrinsics.checkNotNullParameter(param1Disposable, "d");
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\module\dfu\DFUAndOTAUpdatingActivity.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */