package com.ltwoo.estep.module.dfu;

import android.app.Activity;
import android.content.Context;
import android.util.Log;
import android.view.View;
import android.widget.ImageView;
import android.widget.TextView;
import androidx.core.content.ContextCompat;
import androidx.lifecycle.LifecycleOwner;
import androidx.lifecycle.LifecycleOwnerKt;
import com.blankj.utilcode.util.ActivityUtils;
import com.blankj.utilcode.util.FileUtils;
import com.blankj.utilcode.util.LogUtils;
import com.clj.fastble.callback.BleWriteCallback;
import com.clj.fastble.exception.BleException;
import com.clj.fastble.utils.HexUtil;
import com.kongzue.dialogx.dialogs.CustomDialog;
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
import com.ltwoo.estep.app.MyApplication;
import com.ltwoo.estep.base.BaseBindingActivity;
import com.ltwoo.estep.ble.BleAnswerEvent;
import com.ltwoo.estep.ble.BleTool;
import com.ltwoo.estep.ble.Command_2501;
import com.ltwoo.estep.ble.DeviceType;
import com.ltwoo.estep.ble.InstructChar;
import com.ltwoo.estep.databinding.ActUpdatingBinding;
import com.ltwoo.estep.module.device.detail_2501.Detail2501Activity;
import com.ltwoo.estep.module.device.detail_2501.manage.DeviceManage2501Activity;
import com.ltwoo.estep.module.device.detail_2501.manage.SearchShifterActivity;
import com.ltwoo.estep.utils.DownLoadUtil;
import com.ltwoo.estep.utils.ExtensionsKt;
import java.io.File;
import java.nio.ByteBuffer;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Timer;
import java.util.TimerTask;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.collections.ArraysKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.io.FilesKt;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.CharsKt;
import kotlin.text.StringsKt;
import kotlin.text.UStringsKt;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.CoroutineScope;
import org.greenrobot.eventbus.EventBus;
import org.greenrobot.eventbus.Subscribe;
import org.greenrobot.eventbus.ThreadMode;

@Metadata(d1 = {"\000\\\n\002\030\002\n\002\030\002\n\002\030\002\n\002\b\003\n\002\020\016\n\000\n\002\030\002\n\002\020\022\n\002\030\002\n\000\n\002\020\b\n\002\b\002\n\002\030\002\n\000\n\002\030\002\n\002\b\007\n\002\020\002\n\000\n\002\020\013\n\002\b\005\n\002\030\002\n\002\b\005\n\002\030\002\n\002\030\002\n\002\b\f\030\0002\b\022\004\022\0020\0020\001B\007¢\006\004\b\003\020\004J\b\020\030\032\0020\031H\026J\020\020\037\032\0020\0312\006\020 \032\0020!H\007J\020\020\"\032\0020\0312\006\020#\032\0020\006H\002J\b\020$\032\0020\031H\026J\030\020%\032\0020\0312\020\020&\032\f\022\b\b\001\022\004\030\0010(0'J\b\020)\032\0020\031H\026J\b\020*\032\0020\031H\002J\b\020+\032\0020\031H\026J\b\020,\032\0020\031H\002J\b\020-\032\0020\031H\002J\006\020.\032\0020\031J\006\020/\032\0020\031J\b\0200\032\0020\031H\002J\b\0201\032\0020\031H\024J\030\0202\032\0020\0312\006\0203\032\0020\t2\006\020\013\032\0020\fH\002R\016\020\005\032\0020\006XD¢\006\002\n\000R\036\020\007\032\022\022\004\022\0020\t0\bj\b\022\004\022\0020\t`\nX\016¢\006\002\n\000R\016\020\013\032\0020\fX\016¢\006\002\n\000R\016\020\r\032\0020\fX\016¢\006\002\n\000R\020\020\016\032\004\030\0010\017X\016¢\006\002\n\000R\016\020\020\032\0020\021X\016¢\006\002\n\000R\016\020\022\032\0020\fX\016¢\006\002\n\000R\032\020\023\032\0020\006X\016¢\006\016\n\000\032\004\b\024\020\025\"\004\b\026\020\027R\032\020\032\032\0020\033X\016¢\006\016\n\000\032\004\b\032\020\034\"\004\b\035\020\036¨\0064"}, d2 = {"Lcom/ltwoo/estep/module/dfu/Shifter2900UpdatingActivity;", "Lcom/ltwoo/estep/base/BaseBindingActivity;", "Lcom/ltwoo/estep/databinding/ActUpdatingBinding;", "<init>", "()V", "TAG", "", "otaArray", "Ljava/util/ArrayList;", "", "Lkotlin/collections/ArrayList;", "address", "", "sendNum", "OTAFile", "Ljava/io/File;", "timer", "Ljava/util/Timer;", "filesResendNum", "downUrl", "getDownUrl", "()Ljava/lang/String;", "setDownUrl", "(Ljava/lang/String;)V", "initView", "", "isReceive", "", "()Z", "setReceive", "(Z)V", "onEvent", "event", "Lcom/ltwoo/estep/ble/BleAnswerEvent;", "showErrorDialog", "msgType", "initData", "finishSpeciallyActivity", "clz", "Ljava/lang/Class;", "Landroid/app/Activity;", "onBackPressed", "showBackDialog", "initListener", "downloadFile", "fdUpdateError", "timerCancel", "timerStart", "updateFinish", "onDestroy", "sendByteInstruct", "instruct", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
public final class Shifter2900UpdatingActivity extends BaseBindingActivity<ActUpdatingBinding> {
  private File OTAFile;
  
  private final String TAG = "Shifter2900UpdatingActivity";
  
  private int address;
  
  private String downUrl = "";
  
  private int filesResendNum;
  
  private boolean isReceive;
  
  private ArrayList<byte[]> otaArray = (ArrayList)new ArrayList<>();
  
  private int sendNum;
  
  private Timer timer = new Timer();
  
  private final void downloadFile() {
    DownLoadUtil.INSTANCE.createDownloadTask(this.downUrl, AppConfig.getUpdateFilePath(), AppConfig.getUpdateShifterFileName()).enqueue((DownloadListener)new Shifter2900UpdatingActivity$downloadFile$1());
  }
  
  private final void fdUpdateError() {
    ((ActUpdatingBinding)getBinding()).tvUpdating3.setTextColor(getColor(R.color.dfuDark));
    ((ActUpdatingBinding)getBinding()).tvUpdatingContent.setText(getString(R.string.dfu_update_error));
    ((ActUpdatingBinding)getBinding()).tvFinish.setEnabled(true);
    MyApplication.Companion.getDefault().setIsdfuing(false);
    ((ActUpdatingBinding)getBinding()).tvFinish.setBackgroundResource(R.drawable.btn_confirm_shape);
    ((ActUpdatingBinding)getBinding()).tvFinish.setText(getString(R.string.retry));
    CustomDialog.build().setMaskColor(getColor(R.color.dialogMaskColor)).setCustomView(new Shifter2900UpdatingActivity$fdUpdateError$1(R.layout.dialog_tip_2)).show();
  }
  
  private static final void initListener$lambda$1(Shifter2900UpdatingActivity paramShifter2900UpdatingActivity, View paramView) {
    if (!MyApplication.Companion.getDefault().getIsdfuing()) {
      paramShifter2900UpdatingActivity.finish();
    } else {
      paramShifter2900UpdatingActivity.showBackDialog();
    } 
  }
  
  private static final void initListener$lambda$2(Shifter2900UpdatingActivity paramShifter2900UpdatingActivity, View paramView) {
    paramShifter2900UpdatingActivity.finish();
  }
  
  private static final void onEvent$lambda$0(String paramString1, String paramString2, Shifter2900UpdatingActivity paramShifter2900UpdatingActivity) {
    String str1;
    BleTool bleTool1;
    BleTool bleTool2;
    Intrinsics.checkNotNull(paramString1);
    String str4 = paramString1;
    String str5 = paramString2 + "2FFF";
    String str2 = null;
    File file = null;
    String str3 = null;
    if (StringsKt.contains$default(str4, str5, false, 2, null))
      CustomDialog.build().setMaskColor(paramShifter2900UpdatingActivity.getColor(R.color.dialogMaskColor)).setCustomView(new Shifter2900UpdatingActivity$onEvent$1$1(R.layout.dialog_tip_2)).show(); 
    if (StringsKt.contains$default(str4, paramString2 + "2C", false, 2, null)) {
      BleTool bleTool;
      String str7;
      TextView textView;
      String str6;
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
              paramShifter2900UpdatingActivity.timerCancel();
              Log.e(paramShifter2900UpdatingActivity.TAG, "Shifter firmware update: jumped to application successfully");
              paramShifter2900UpdatingActivity.updateFinish();
            } else {
              paramShifter2900UpdatingActivity.fdUpdateError();
            } 
          } 
        case 1539:
          if (paramString2.equals("03")) {
            byte[] arrayOfByte;
            file = paramShifter2900UpdatingActivity.OTAFile;
            paramString2 = str3;
            if (file != null)
              arrayOfByte = FilesKt.readBytes(file); 
            if (arrayOfByte != null) {
              short s = BleTool.INSTANCE.calculateCRC16-BwKQO78(arrayOfByte);
              paramString1 = paramString1.substring(20, 24);
              Intrinsics.checkNotNullExpressionValue(paramString1, "substring(...)");
              if (s == UStringsKt.toUShort(paramString1, 16)) {
                Log.e(paramShifter2900UpdatingActivity.TAG, "CRC verification succeeded");
                bleTool = BleTool.INSTANCE;
                str7 = InstructChar.getSEND_HEAD_2501();
                BleTool.sendInstruct$default(bleTool, str7 + "2C050400000000", null, null, 6, null);
                paramShifter2900UpdatingActivity.timerStart();
              } else {
                Log.e(paramShifter2900UpdatingActivity.TAG, "File verification failed");
                paramShifter2900UpdatingActivity.showErrorDialog("0x2C03");
              } 
            } 
          } 
        case 1538:
          if (str7.equals("02")) {
            str1 = bleTool.substring(20, 22);
            Intrinsics.checkNotNullExpressionValue(str1, "substring(...)");
            if (Intrinsics.areEqual(str1, "00")) {
              byte[] arrayOfByte;
              Log.e(paramShifter2900UpdatingActivity.TAG, "Shifter firmware: Flash erased successfully");
              ((ActUpdatingBinding)paramShifter2900UpdatingActivity.getBinding()).tvUpdating2.setTextColor(ContextCompat.getColor((Context)paramShifter2900UpdatingActivity, R.color.white));
              ((ActUpdatingBinding)paramShifter2900UpdatingActivity.getBinding()).ivDfuArrow.setImageResource(R.drawable.dfu_next);
              File file1 = paramShifter2900UpdatingActivity.OTAFile;
              str1 = str2;
              if (file1 != null)
                arrayOfByte = FilesKt.readBytes(file1); 
              ArrayList<byte[]> arrayList = new ArrayList();
              int i = 0;
              while (true) {
                Intrinsics.checkNotNull(arrayOfByte);
                if (i < arrayOfByte.length) {
                  int k;
                  int j = i + 128;
                  if (j > arrayOfByte.length) {
                    k = arrayOfByte.length;
                  } else {
                    k = j;
                  } 
                  arrayList.add(ArraysKt.copyOfRange(arrayOfByte, i, k));
                  i = j;
                  continue;
                } 
                paramShifter2900UpdatingActivity.otaArray.clear();
                for (byte[] arrayOfByte1 : arrayList)
                  paramShifter2900UpdatingActivity.otaArray.add(arrayOfByte1); 
                Log.e(paramShifter2900UpdatingActivity.TAG, String.valueOf(paramShifter2900UpdatingActivity.otaArray.size()));
                textView = ((ActUpdatingBinding)paramShifter2900UpdatingActivity.getBinding()).tvUpdating2;
                str1 = paramShifter2900UpdatingActivity.getString(R.string.updating_txt_4);
                textView.setText(str1 + " (0%)");
                if (!paramShifter2900UpdatingActivity.isReceive) {
                  str1 = (String)paramShifter2900UpdatingActivity.otaArray.get(0);
                  Intrinsics.checkNotNullExpressionValue(str1, "get(...)");
                  paramShifter2900UpdatingActivity.sendByteInstruct((byte[])str1, paramShifter2900UpdatingActivity.address);
                  paramShifter2900UpdatingActivity.isReceive = true;
                } 
                break;
              } 
            } else {
              paramShifter2900UpdatingActivity.showErrorDialog("0x2C02");
            } 
          } 
        case 1537:
          if (textView.equals("01")) {
            str1 = str1.substring(20, 22);
            Intrinsics.checkNotNullExpressionValue(str1, "substring(...)");
            if (Intrinsics.areEqual(str1, "00")) {
              String str;
              Log.e(paramShifter2900UpdatingActivity.TAG, "Firmware update handshake succeeded");
              File file2 = paramShifter2900UpdatingActivity.OTAFile;
              File file1 = file;
              if (file2 != null) {
                str6 = Integer.toString((int)file2.length(), CharsKt.checkRadix(16));
                Intrinsics.checkNotNullExpressionValue(str6, "toString(...)");
                file1 = file;
                if (str6 != null) {
                  str = str6.toUpperCase(Locale.ROOT);
                  Intrinsics.checkNotNullExpressionValue(str, "toUpperCase(...)");
                } 
              } 
              if (str != null) {
                bleTool2 = BleTool.INSTANCE;
                str6 = InstructChar.getSEND_HEAD_2501();
                str = ExtensionsKt.addZeroForNum(str, 8);
                BleTool.sendInstruct$default(bleTool2, str6 + "2C0502" + str, null, null, 6, null);
              } 
            } else {
              bleTool2.showErrorDialog("0x2C01");
            } 
          } 
        case 1536:
          break;
      } 
      if (!str6.equals("00"));
      Log.e(((Shifter2900UpdatingActivity)bleTool2).TAG, "Shifter OTA started successfully");
      bleTool1 = BleTool.INSTANCE;
      str1 = InstructChar.getSEND_HEAD_2501();
      BleTool.sendInstruct$default(bleTool1, str1 + "2C050100000000", null, null, 6, null);
    } 
    if (StringsKt.contains$default(str4, bleTool1 + "2D", false, 2, null)) {
      str1 = str1.substring(18, 20);
      Intrinsics.checkNotNullExpressionValue(str1, "substring(...)");
      if (Intrinsics.areEqual(str1, "00")) {
        int i = ((Shifter2900UpdatingActivity)bleTool2).sendNum + 1;
        ((Shifter2900UpdatingActivity)bleTool2).sendNum = i;
        float f2 = i / ((Shifter2900UpdatingActivity)bleTool2).otaArray.size();
        float f1 = 100;
        TextView textView = ((ActUpdatingBinding)bleTool2.getBinding()).tvUpdating2;
        String str = bleTool2.getString(R.string.updating_txt_4);
        i = (int)(f2 * f1);
        textView.setText(str + " (" + i + "%)");
        if (((Shifter2900UpdatingActivity)bleTool2).sendNum <= ((Shifter2900UpdatingActivity)bleTool2).otaArray.size() - 1) {
          ((Shifter2900UpdatingActivity)bleTool2).address += 128;
          textView = (TextView)((Shifter2900UpdatingActivity)bleTool2).otaArray.get(((Shifter2900UpdatingActivity)bleTool2).sendNum);
          Intrinsics.checkNotNullExpressionValue(textView, "get(...)");
          bleTool2.sendByteInstruct((byte[])textView, ((Shifter2900UpdatingActivity)bleTool2).address);
        } 
        BleTool bleTool = BleTool.INSTANCE;
        str = InstructChar.getSEND_HEAD_2501();
        BleTool.sendInstruct$default(bleTool, str + "2C050300000000", null, null, 6, null);
      } 
    } 
  }
  
  private final void sendByteInstruct(byte[] paramArrayOfbyte, int paramInt) {
    byte[] arrayOfByte = ByteBuffer.allocate(4).putInt(paramInt).array();
    BleTool bleTool = BleTool.INSTANCE;
    Intrinsics.checkNotNull(arrayOfByte);
    bleTool.sendByteShifterInstruct(paramArrayOfbyte, arrayOfByte, new Shifter2900UpdatingActivity$sendByteInstruct$1());
  }
  
  private final void showBackDialog() {
    CustomDialog.build().setMaskColor(getColor(R.color.dialogMaskColor)).setCustomView(new Shifter2900UpdatingActivity$showBackDialog$1(R.layout.dialog_tip)).show();
  }
  
  private final void showErrorDialog(String paramString) {
    CustomDialog.build().setMaskColor(getColor(R.color.dialogMaskColor)).setCustomView(new Shifter2900UpdatingActivity$showErrorDialog$1(paramString, R.layout.dialog_tip_img)).show();
  }
  
  private final void updateFinish() {
    ((ActUpdatingBinding)getBinding()).ivDfuBanner3.setImageResource(R.drawable.dfu_update_5);
    ((ActUpdatingBinding)getBinding()).ivUpdating3.setImageResource(R.drawable.ic_check);
    ((ActUpdatingBinding)getBinding()).tvUpdating3.setTextColor(getColor(R.color.white));
    finishSpeciallyActivity((Class)SearchShifterActivity.class);
    finishSpeciallyActivity((Class)Detail2501Activity.class);
    ((ActUpdatingBinding)getBinding()).tvFinish.setBackgroundResource(R.drawable.btn_confirm_shape);
    ((ActUpdatingBinding)getBinding()).tvFinish.setText(getString(R.string.update_finish));
    ((ActUpdatingBinding)getBinding()).tvFinish.setEnabled(true);
    MyApplication.Companion.getDefault().setIsdfuing(false);
    String str1 = AppConfig.getUpdateFilePath();
    String str2 = AppConfig.getUpdateShifterFileName();
    FileUtils.delete(str1 + "/" + str2);
    Context context = (Context)this;
    str1 = getString(R.string.update_finish);
    Intrinsics.checkNotNullExpressionValue(str1, "getString(...)");
    ExtensionsKt.showToast(context, str1);
  }
  
  public final void finishSpeciallyActivity(Class<? extends Activity> paramClass) {
    Intrinsics.checkNotNullParameter(paramClass, "clz");
    if (ActivityUtils.isActivityExistsInStack(paramClass))
      ActivityUtils.finishActivity(paramClass); 
  }
  
  public final String getDownUrl() {
    return this.downUrl;
  }
  
  public void initData() {
    int i;
    DeviceType deviceType = BleTool.INSTANCE.getDeviceType();
    if (deviceType == null) {
      i = -1;
    } else {
      i = WhenMappings.$EnumSwitchMapping$0[deviceType.ordinal()];
    } 
    if (i == 1 || i == 2 || i == 3 || i == 4 || i == 5) {
      finishSpeciallyActivity((Class)ShifterUpdateInfoActivity.class);
      finishSpeciallyActivity((Class)DeviceManage2501Activity.class);
    } 
  }
  
  public void initListener() {
    ((ActUpdatingBinding)getBinding()).include5.ivBack.setOnClickListener(new Shifter2900UpdatingActivity$$ExternalSyntheticLambda1(this));
    ((ActUpdatingBinding)getBinding()).tvFinish.setOnClickListener(new Shifter2900UpdatingActivity$$ExternalSyntheticLambda2(this));
  }
  
  public void initView() {
    EventBus.getDefault().register(this);
    MyApplication.Companion.getDefault().setIsdfuing(true);
    ((ActUpdatingBinding)getBinding()).include5.tvTitle.setText(getString(R.string.update_device));
    TextView textView = ((ActUpdatingBinding)getBinding()).tvUpdatingContent;
    String str1 = getString(R.string.underway);
    String str3 = getString(R.string.updating_txt_2);
    textView.setText(str1 + str3);
    String str2 = getIntent().getStringExtra("downUrl");
    str1 = str2;
    if (str2 == null)
      str1 = ""; 
    this.downUrl = str1;
    downloadFile();
  }
  
  public final boolean isReceive() {
    return this.isReceive;
  }
  
  public void onBackPressed() {
    if (!MyApplication.Companion.getDefault().getIsdfuing()) {
      finish();
      super.onBackPressed();
    } else {
      showBackDialog();
    } 
  }
  
  protected void onDestroy() {
    super.onDestroy();
    timerCancel();
    EventBus.getDefault().unregister(this);
    MyApplication.Companion.getDefault().setIsdfuing(false);
  }
  
  @Subscribe(threadMode = ThreadMode.MAIN)
  public final void onEvent(BleAnswerEvent paramBleAnswerEvent) {
    Intrinsics.checkNotNullParameter(paramBleAnswerEvent, "event");
    if (Intrinsics.areEqual(paramBleAnswerEvent.title, "notify")) {
      Log.e(getClass().getName(), paramBleAnswerEvent.content);
      runOnUiThread(new Shifter2900UpdatingActivity$$ExternalSyntheticLambda0(paramBleAnswerEvent.content, InstructChar.getANSWER_HEAD_2501(), this));
    } 
  }
  
  public final void setDownUrl(String paramString) {
    Intrinsics.checkNotNullParameter(paramString, "<set-?>");
    this.downUrl = paramString;
  }
  
  public final void setReceive(boolean paramBoolean) {
    this.isReceive = paramBoolean;
  }
  
  public final void timerCancel() {
    this.timer.cancel();
  }
  
  public final void timerStart() {
    BuildersKt.launch$default((CoroutineScope)LifecycleOwnerKt.getLifecycleScope((LifecycleOwner)this), null, null, new Shifter2900UpdatingActivity$timerStart$1(null), 3, null);
  }
  
  @Metadata(d1 = {"\000i\n\000\n\002\030\002\n\000\n\002\020\002\n\000\n\002\030\002\n\002\b\002\n\002\020\b\n\000\n\002\020%\n\002\020\016\n\002\020!\n\002\b\005\n\002\030\002\n\000\n\002\030\002\n\002\030\002\n\000\n\002\030\002\n\002\b\002\n\002\030\002\n\000\n\002\020\013\n\000\n\002\030\002\n\002\b\002\n\002\020\t\n\002\b\004\n\002\030\002\n\000*\001\000\b\n\030\0002\0020\001J\020\020\002\032\0020\0032\006\020\004\032\0020\005H\026J2\020\006\032\0020\0032\006\020\004\032\0020\0052\006\020\007\032\0020\b2\030\020\t\032\024\022\004\022\0020\013\022\n\022\b\022\004\022\0020\0130\f0\nH\026J:\020\r\032\0020\0032\006\020\004\032\0020\0052\006\020\007\032\0020\b2\006\020\016\032\0020\b2\030\020\017\032\024\022\004\022\0020\013\022\n\022\b\022\004\022\0020\0130\f0\nH\026J0\020\020\032\0020\0032\006\020\004\032\0020\0052\006\020\021\032\0020\0222\016\020\023\032\n\030\0010\024j\004\030\001`\0252\006\020\026\032\0020\027H\026J(\020\030\032\0020\0032\006\020\004\032\0020\0052\006\020\031\032\0020\0322\006\020\033\032\0020\0342\006\020\035\032\0020\036H\026J(\020\037\032\0020\0032\006\020\004\032\0020\0052\006\020\007\032\0020\b2\006\020 \032\0020!2\006\020\"\032\0020\027H\026J \020#\032\0020\0032\006\020\004\032\0020\0052\006\020$\032\0020!2\006\020\026\032\0020\027H\026J*\020%\032\0020\0032\006\020\004\032\0020\0052\006\020\007\032\0020\b2\b\020\031\032\004\030\0010&2\006\020\"\032\0020\027H\026¨\006'"}, d2 = {"com/ltwoo/estep/module/dfu/Shifter2900UpdatingActivity$downloadFile$1", "Lcom/liulishuo/okdownload/core/listener/DownloadListener4WithSpeed;", "taskStart", "", "task", "Lcom/liulishuo/okdownload/DownloadTask;", "connectStart", "blockIndex", "", "requestHeaderFields", "", "", "", "connectEnd", "responseCode", "responseHeaderFields", "taskEnd", "cause", "Lcom/liulishuo/okdownload/core/cause/EndCause;", "realCause", "Ljava/lang/Exception;", "Lkotlin/Exception;", "taskSpeed", "Lcom/liulishuo/okdownload/SpeedCalculator;", "infoReady", "info", "Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;", "fromBreakpoint", "", "model", "Lcom/liulishuo/okdownload/core/listener/assist/Listener4SpeedAssistExtend$Listener4SpeedModel;", "progressBlock", "currentBlockOffset", "", "blockSpeed", "progress", "currentOffset", "blockEnd", "Lcom/liulishuo/okdownload/core/breakpoint/BlockInfo;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class Shifter2900UpdatingActivity$downloadFile$1 extends DownloadListener4WithSpeed {
    final Shifter2900UpdatingActivity this$0;
    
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
        (Shifter2900UpdatingActivity.access$getBinding(Shifter2900UpdatingActivity.this)).ivUpdating1.setImageResource(R.drawable.ic_check);
        (Shifter2900UpdatingActivity.access$getBinding(Shifter2900UpdatingActivity.this)).tvUpdating1.setTextColor(ContextCompat.getColor((Context)Shifter2900UpdatingActivity.this, R.color.white));
        (Shifter2900UpdatingActivity.access$getBinding(Shifter2900UpdatingActivity.this)).ivDfuBanner1.setImageResource(R.drawable.dfu_update_1);
        TextView textView = (Shifter2900UpdatingActivity.access$getBinding(Shifter2900UpdatingActivity.this)).tvUpdatingContent;
        String str1 = Shifter2900UpdatingActivity.this.getString(R.string.underway);
        String str2 = Shifter2900UpdatingActivity.this.getString(R.string.updating_txt_4);
        textView.setText(str1 + str2);
        (Shifter2900UpdatingActivity.access$getBinding(Shifter2900UpdatingActivity.this)).ivDfuBanner2.setImageResource(R.drawable.dfu_update_3);
        (Shifter2900UpdatingActivity.access$getBinding(Shifter2900UpdatingActivity.this)).ivUpdating2.setImageResource(R.drawable.ic_check);
        str2 = AppConfig.getUpdateFilePath();
        str1 = AppConfig.getUpdateShifterFileName();
        if (FileUtils.isFileExists(str2 + "/" + str1)) {
          Shifter2900UpdatingActivity shifter2900UpdatingActivity = Shifter2900UpdatingActivity.this;
          str2 = AppConfig.getUpdateFilePath();
          str1 = AppConfig.getUpdateShifterFileName();
          shifter2900UpdatingActivity.OTAFile = new File(str2 + "/" + str1);
          BleTool bleTool = BleTool.INSTANCE;
          str2 = InstructChar.getSEND_HEAD_2501();
          BleTool.sendInstruct$default(bleTool, str2 + "2C050000000000", null, null, 6, null);
        } 
      } else {
        (Shifter2900UpdatingActivity.access$getBinding(Shifter2900UpdatingActivity.this)).tvUpdatingContent.setText(Shifter2900UpdatingActivity.this.getString(R.string.download_error));
        Shifter2900UpdatingActivity shifter2900UpdatingActivity = Shifter2900UpdatingActivity.this;
        Context context = (Context)shifter2900UpdatingActivity;
        String str = shifter2900UpdatingActivity.getString(R.string.download_error);
        Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
        ExtensionsKt.showToast(context, str);
        (Shifter2900UpdatingActivity.access$getBinding(Shifter2900UpdatingActivity.this)).tvFinish.setEnabled(true);
        MyApplication.Companion.getDefault().setIsdfuing(false);
        (Shifter2900UpdatingActivity.access$getBinding(Shifter2900UpdatingActivity.this)).tvFinish.setBackgroundResource(R.drawable.btn_confirm_shape);
        (Shifter2900UpdatingActivity.access$getBinding(Shifter2900UpdatingActivity.this)).tvFinish.setText(Shifter2900UpdatingActivity.this.getString(R.string.retry));
      } 
    }
    
    public void taskStart(DownloadTask param1DownloadTask) {
      Intrinsics.checkNotNullParameter(param1DownloadTask, "task");
    }
  }
  
  @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/module/dfu/Shifter2900UpdatingActivity$fdUpdateError$1", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "dialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class Shifter2900UpdatingActivity$fdUpdateError$1 extends OnBindView<CustomDialog> {
    final Shifter2900UpdatingActivity this$0;
    
    Shifter2900UpdatingActivity$fdUpdateError$1(int param1Int) {
      super(param1Int);
    }
    
    private static final void onBind$lambda$1$lambda$0(CustomDialog param1CustomDialog, Shifter2900UpdatingActivity param1Shifter2900UpdatingActivity, View param1View) {
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
      param1Shifter2900UpdatingActivity.finish();
    }
    
    public void onBind(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1View);
      Shifter2900UpdatingActivity shifter2900UpdatingActivity = Shifter2900UpdatingActivity.this;
      TextView textView = (TextView)param1View.findViewById(R.id.dialog_tip);
      String str = shifter2900UpdatingActivity.getString(R.string.firmware_upgrade_error_tips);
      textView.setText(str + " 0x2204");
      textView.setGravity(8388611);
      ((TextView)param1View.findViewById(R.id.tv_ok)).setOnClickListener(new Shifter2900UpdatingActivity$fdUpdateError$1$$ExternalSyntheticLambda0(param1CustomDialog, shifter2900UpdatingActivity));
    }
  }
  
  @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/module/dfu/Shifter2900UpdatingActivity$onEvent$1$1", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "dialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class Shifter2900UpdatingActivity$onEvent$1$1 extends OnBindView<CustomDialog> {
    final Shifter2900UpdatingActivity this$0;
    
    Shifter2900UpdatingActivity$onEvent$1$1(int param1Int) {
      super(param1Int);
    }
    
    private static final void onBind$lambda$1$lambda$0(CustomDialog param1CustomDialog, Shifter2900UpdatingActivity param1Shifter2900UpdatingActivity, View param1View) {
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
      param1Shifter2900UpdatingActivity.finish();
    }
    
    public void onBind(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1View);
      Shifter2900UpdatingActivity shifter2900UpdatingActivity = Shifter2900UpdatingActivity.this;
      TextView textView = (TextView)param1View.findViewById(R.id.dialog_tip);
      textView.setText(shifter2900UpdatingActivity.getString(R.string.upgrade_timed_out));
      textView.setGravity(8388611);
      ((TextView)param1View.findViewById(R.id.tv_ok)).setOnClickListener(new Shifter2900UpdatingActivity$onEvent$1$1$$ExternalSyntheticLambda0(param1CustomDialog, shifter2900UpdatingActivity));
    }
  }
  
  @Metadata(d1 = {"\000'\n\000\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\b\n\002\b\002\n\002\020\022\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\0020\001J \020\002\032\0020\0032\006\020\004\032\0020\0052\006\020\006\032\0020\0052\006\020\007\032\0020\bH\026J\020\020\t\032\0020\0032\006\020\n\032\0020\013H\026¨\006\f"}, d2 = {"com/ltwoo/estep/module/dfu/Shifter2900UpdatingActivity$sendByteInstruct$1", "Lcom/clj/fastble/callback/BleWriteCallback;", "onWriteSuccess", "", "current", "", "total", "justWrite", "", "onWriteFailure", "exception", "Lcom/clj/fastble/exception/BleException;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class Shifter2900UpdatingActivity$sendByteInstruct$1 extends BleWriteCallback {
    public void onWriteFailure(BleException param1BleException) {
      Intrinsics.checkNotNullParameter(param1BleException, "exception");
      LogUtils.eTag("onFailureWhite", new Object[] { "Failed to send command" });
    }
    
    public void onWriteSuccess(int param1Int1, int param1Int2, byte[] param1ArrayOfbyte) {
      Intrinsics.checkNotNullParameter(param1ArrayOfbyte, "justWrite");
      LogUtils.eTag("onSuccessWhite", new Object[] { HexUtil.formatHexString(param1ArrayOfbyte, true) });
    }
  }
  
  @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/module/dfu/Shifter2900UpdatingActivity$showBackDialog$1", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "dialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class Shifter2900UpdatingActivity$showBackDialog$1 extends OnBindView<CustomDialog> {
    final Shifter2900UpdatingActivity this$0;
    
    Shifter2900UpdatingActivity$showBackDialog$1(int param1Int) {
      super(param1Int);
    }
    
    private static final void onBind$lambda$2$lambda$0(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
    }
    
    private static final void onBind$lambda$2$lambda$1(CustomDialog param1CustomDialog, Shifter2900UpdatingActivity param1Shifter2900UpdatingActivity, View param1View) {
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
      param1Shifter2900UpdatingActivity.finish();
    }
    
    public void onBind(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1View);
      Shifter2900UpdatingActivity shifter2900UpdatingActivity = Shifter2900UpdatingActivity.this;
      TextView textView = (TextView)param1View.findViewById(R.id.dialog_tip);
      textView.setText(shifter2900UpdatingActivity.getString(R.string.upgrade_in_progress_tip));
      textView.setGravity(17);
      ((ImageView)param1View.findViewById(R.id.iv_cancel)).setOnClickListener(new Shifter2900UpdatingActivity$showBackDialog$1$$ExternalSyntheticLambda0(param1CustomDialog));
      ((ImageView)param1View.findViewById(R.id.iv_confirm)).setOnClickListener(new Shifter2900UpdatingActivity$showBackDialog$1$$ExternalSyntheticLambda1(param1CustomDialog, shifter2900UpdatingActivity));
    }
  }
  
  @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/module/dfu/Shifter2900UpdatingActivity$showErrorDialog$1", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "dialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class Shifter2900UpdatingActivity$showErrorDialog$1 extends OnBindView<CustomDialog> {
    final String $msgType;
    
    final Shifter2900UpdatingActivity this$0;
    
    Shifter2900UpdatingActivity$showErrorDialog$1(String param1String, int param1Int) {
      super(param1Int);
    }
    
    private static final void onBind$lambda$2$lambda$0(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
      BleTool bleTool = BleTool.INSTANCE;
      String str2 = InstructChar.getSEND_HEAD_2501();
      String str1 = Command_2501.INSTANCE.getC_22050000000000();
      BleTool.sendInstruct$default(bleTool, str2 + str1, null, null, 6, null);
    }
    
    private static final void onBind$lambda$2$lambda$1(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
    }
    
    public void onBind(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1View);
      Shifter2900UpdatingActivity shifter2900UpdatingActivity = Shifter2900UpdatingActivity.this;
      String str1 = this.$msgType;
      TextView textView = (TextView)param1View.findViewById(R.id.dialog_tip);
      String str2 = shifter2900UpdatingActivity.getString(R.string.firmware_upgrade_error_tips);
      textView.setText(str2 + " " + str1);
      textView.setGravity(8388611);
      ((TextView)param1View.findViewById(R.id.tv_ok)).setOnClickListener(new Shifter2900UpdatingActivity$showErrorDialog$1$$ExternalSyntheticLambda0(param1CustomDialog));
      ((TextView)param1View.findViewById(R.id.tv_cancel)).setOnClickListener(new Shifter2900UpdatingActivity$showErrorDialog$1$$ExternalSyntheticLambda1(param1CustomDialog));
    }
  }
  
  @Metadata(d1 = {"\000\n\n\000\n\002\020\002\n\002\030\002\020\000\032\0020\001*\0020\002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
  @DebugMetadata(c = "com.ltwoo.estep.module.dfu.Shifter2900UpdatingActivity$timerStart$1", f = "Shifter2900UpdatingActivity.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
  static final class Shifter2900UpdatingActivity$timerStart$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
    int label;
    
    final Shifter2900UpdatingActivity this$0;
    
    Shifter2900UpdatingActivity$timerStart$1(Continuation<? super Shifter2900UpdatingActivity$timerStart$1> param1Continuation) {
      super(2, param1Continuation);
    }
    
    public final Continuation<Unit> create(Object param1Object, Continuation<?> param1Continuation) {
      return (Continuation<Unit>)new Shifter2900UpdatingActivity$timerStart$1((Continuation)param1Continuation);
    }
    
    public final Object invoke(CoroutineScope param1CoroutineScope, Continuation<? super Unit> param1Continuation) {
      return ((Shifter2900UpdatingActivity$timerStart$1)create(param1CoroutineScope, param1Continuation)).invokeSuspend(Unit.INSTANCE);
    }
    
    public final Object invokeSuspend(Object param1Object) {
      IntrinsicsKt.getCOROUTINE_SUSPENDED();
      if (this.label == 0) {
        ResultKt.throwOnFailure(param1Object);
        Shifter2900UpdatingActivity.this.timer = new Timer();
        Shifter2900UpdatingActivity.this.timer.schedule(new TimerTask() {
              final Shifter2900UpdatingActivity this$0;
              
              private static final void run$lambda$0(Shifter2900UpdatingActivity param1Shifter2900UpdatingActivity) {
                param1Shifter2900UpdatingActivity.updateFinish();
              }
              
              public void run() {
                Log.e(Shifter2900UpdatingActivity.this.TAG, "Timeout: auto jump to application succeeded");
                Shifter2900UpdatingActivity shifter2900UpdatingActivity = Shifter2900UpdatingActivity.this;
                shifter2900UpdatingActivity.runOnUiThread(new Shifter2900UpdatingActivity$timerStart$1$1$$ExternalSyntheticLambda0(shifter2900UpdatingActivity));
              }
            }4000L);
        return Unit.INSTANCE;
      } 
      throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
    }
  }
  
  @Metadata(d1 = {"\000\021\n\000\n\002\030\002\n\000\n\002\020\002\n\000*\001\000\b\n\030\0002\0020\001J\b\020\002\032\0020\003H\026¨\006\004"}, d2 = {"com/ltwoo/estep/module/dfu/Shifter2900UpdatingActivity$timerStart$1$1", "Ljava/util/TimerTask;", "run", "", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class null extends TimerTask {
    final Shifter2900UpdatingActivity this$0;
    
    private static final void run$lambda$0(Shifter2900UpdatingActivity param1Shifter2900UpdatingActivity) {
      param1Shifter2900UpdatingActivity.updateFinish();
    }
    
    public void run() {
      Log.e(Shifter2900UpdatingActivity.this.TAG, "Timeout: auto jump to application succeeded");
      Shifter2900UpdatingActivity shifter2900UpdatingActivity = Shifter2900UpdatingActivity.this;
      shifter2900UpdatingActivity.runOnUiThread(new Shifter2900UpdatingActivity$timerStart$1$1$$ExternalSyntheticLambda0(shifter2900UpdatingActivity));
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\module\dfu\Shifter2900UpdatingActivity.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */