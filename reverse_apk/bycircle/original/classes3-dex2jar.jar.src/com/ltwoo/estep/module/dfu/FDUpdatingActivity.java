package com.ltwoo.estep.module.dfu;

import android.app.Activity;
import android.content.Context;
import android.util.Log;
import android.view.View;
import android.widget.ImageView;
import android.widget.TextView;
import androidx.core.content.ContextCompat;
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
import com.ltwoo.estep.ble.InstructChar;
import com.ltwoo.estep.databinding.ActUpdatingBinding;
import com.ltwoo.estep.module.device.detail_2501.Detail2501Activity;
import com.ltwoo.estep.module.device.detail_2501.manage.DeviceManage2501Activity;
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
import kotlin.collections.ArraysKt;
import kotlin.io.FilesKt;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.CharsKt;
import kotlin.text.StringsKt;
import kotlin.text.UStringsKt;
import org.greenrobot.eventbus.EventBus;
import org.greenrobot.eventbus.Subscribe;
import org.greenrobot.eventbus.ThreadMode;

@Metadata(d1 = {"\000V\n\002\030\002\n\002\030\002\n\002\030\002\n\002\b\003\n\002\020\016\n\000\n\002\030\002\n\002\020\022\n\002\030\002\n\000\n\002\020\b\n\002\b\002\n\002\030\002\n\000\n\002\030\002\n\002\b\007\n\002\020\002\n\002\b\002\n\002\030\002\n\002\b\005\n\002\030\002\n\002\030\002\n\002\b\013\030\0002\b\022\004\022\0020\0020\001B\007¢\006\004\b\003\020\004J\b\020\030\032\0020\031H\026J\020\020\032\032\0020\0312\006\020\033\032\0020\034H\007J\020\020\035\032\0020\0312\006\020\036\032\0020\006H\002J\b\020\037\032\0020\031H\026J\030\020 \032\0020\0312\020\020!\032\f\022\b\b\001\022\004\030\0010#0\"J\b\020$\032\0020\031H\026J\b\020%\032\0020\031H\002J\b\020&\032\0020\031H\026J\b\020'\032\0020\031H\002J\b\020(\032\0020\031H\002J\006\020)\032\0020\031J\006\020*\032\0020\031J\b\020+\032\0020\031H\024J\030\020,\032\0020\0312\006\020-\032\0020\t2\006\020\013\032\0020\fH\002R\016\020\005\032\0020\006XD¢\006\002\n\000R\036\020\007\032\022\022\004\022\0020\t0\bj\b\022\004\022\0020\t`\nX\016¢\006\002\n\000R\016\020\013\032\0020\fX\016¢\006\002\n\000R\016\020\r\032\0020\fX\016¢\006\002\n\000R\020\020\016\032\004\030\0010\017X\016¢\006\002\n\000R\016\020\020\032\0020\021X\016¢\006\002\n\000R\016\020\022\032\0020\fX\016¢\006\002\n\000R\032\020\023\032\0020\006X\016¢\006\016\n\000\032\004\b\024\020\025\"\004\b\026\020\027¨\006."}, d2 = {"Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;", "Lcom/ltwoo/estep/base/BaseBindingActivity;", "Lcom/ltwoo/estep/databinding/ActUpdatingBinding;", "<init>", "()V", "TAG", "", "otaArray", "Ljava/util/ArrayList;", "", "Lkotlin/collections/ArrayList;", "address", "", "sendNum", "OTAFile", "Ljava/io/File;", "timer", "Ljava/util/Timer;", "filesResendNum", "downUrl", "getDownUrl", "()Ljava/lang/String;", "setDownUrl", "(Ljava/lang/String;)V", "initView", "", "onEvent", "event", "Lcom/ltwoo/estep/ble/BleAnswerEvent;", "showErrorDialog", "msgType", "initData", "finishSpeciallyActivity", "clz", "Ljava/lang/Class;", "Landroid/app/Activity;", "onBackPressed", "showBackDialog", "initListener", "downloadFile", "fdUpdateError", "timerCancel", "timerStart", "onDestroy", "sendByteInstruct", "instruct", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
public final class FDUpdatingActivity extends BaseBindingActivity<ActUpdatingBinding> {
  private File OTAFile;
  
  private final String TAG = "FDUpdatingActivity";
  
  private int address = 4096;
  
  private String downUrl = "";
  
  private int filesResendNum;
  
  private ArrayList<byte[]> otaArray = (ArrayList)new ArrayList<>();
  
  private int sendNum;
  
  private Timer timer = new Timer();
  
  private final void downloadFile() {
    DownLoadUtil.INSTANCE.createDownloadTask(this.downUrl, AppConfig.getUpdateFilePath(), AppConfig.getUpdateFDFileName()).enqueue((DownloadListener)new FDUpdatingActivity$downloadFile$1());
  }
  
  private final void fdUpdateError() {
    ((ActUpdatingBinding)getBinding()).tvUpdating3.setTextColor(getColor(R.color.dfuDark));
    ((ActUpdatingBinding)getBinding()).tvUpdatingContent.setText(getString(R.string.dfu_update_error));
    ((ActUpdatingBinding)getBinding()).tvFinish.setEnabled(true);
    MyApplication.Companion.getDefault().setIsdfuing(false);
    ((ActUpdatingBinding)getBinding()).tvFinish.setBackgroundResource(R.drawable.btn_confirm_shape);
    ((ActUpdatingBinding)getBinding()).tvFinish.setText(getString(R.string.retry));
    CustomDialog.build().setMaskColor(getColor(R.color.dialogMaskColor)).setCustomView(new FDUpdatingActivity$fdUpdateError$1(R.layout.dialog_tip_2)).show();
  }
  
  private static final void initListener$lambda$1(FDUpdatingActivity paramFDUpdatingActivity, View paramView) {
    if (!MyApplication.Companion.getDefault().getIsdfuing()) {
      paramFDUpdatingActivity.finish();
    } else {
      paramFDUpdatingActivity.showBackDialog();
    } 
  }
  
  private static final void initListener$lambda$2(FDUpdatingActivity paramFDUpdatingActivity, View paramView) {
    paramFDUpdatingActivity.finish();
  }
  
  private static final void onEvent$lambda$0(String paramString1, String paramString2, FDUpdatingActivity paramFDUpdatingActivity) {
    String str1;
    BleTool bleTool;
    String str2;
    Intrinsics.checkNotNull(paramString1);
    String str4 = paramString1;
    String str5 = paramString2 + "22";
    File file = null;
    TextView textView = null;
    String str3 = null;
    if (StringsKt.contains$default(str4, str5, false, 2, null)) {
      Context context;
      String str6;
      TextView textView1;
      String str7;
      BleTool bleTool1;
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
              Log.e(paramFDUpdatingActivity.TAG, "Front derailleur firmware update: jumped to application successfully");
              ((ActUpdatingBinding)paramFDUpdatingActivity.getBinding()).ivDfuBanner3.setImageResource(R.drawable.dfu_update_5);
              ((ActUpdatingBinding)paramFDUpdatingActivity.getBinding()).ivUpdating3.setImageResource(R.drawable.ic_check);
              ((ActUpdatingBinding)paramFDUpdatingActivity.getBinding()).tvUpdating3.setTextColor(paramFDUpdatingActivity.getColor(R.color.white));
              paramFDUpdatingActivity.finishSpeciallyActivity((Class)Detail2501Activity.class);
              ((ActUpdatingBinding)paramFDUpdatingActivity.getBinding()).tvFinish.setBackgroundResource(R.drawable.btn_confirm_shape);
              ((ActUpdatingBinding)paramFDUpdatingActivity.getBinding()).tvFinish.setText(paramFDUpdatingActivity.getString(R.string.update_finish));
              ((ActUpdatingBinding)paramFDUpdatingActivity.getBinding()).tvFinish.setEnabled(true);
              MyApplication.Companion.getDefault().setIsdfuing(false);
              paramString1 = AppConfig.getUpdateFilePath();
              paramString2 = AppConfig.getUpdateFDFileName();
              FileUtils.delete(paramString1 + "/" + paramString2);
              context = (Context)paramFDUpdatingActivity;
              paramString2 = paramFDUpdatingActivity.getString(R.string.update_finish);
              Intrinsics.checkNotNullExpressionValue(paramString2, "getString(...)");
              ExtensionsKt.showToast(context, paramString2);
            } else {
              paramFDUpdatingActivity.fdUpdateError();
            } 
          } 
        case 1539:
          if (paramString2.equals("03")) {
            byte[] arrayOfByte;
            file = paramFDUpdatingActivity.OTAFile;
            paramString2 = str3;
            if (file != null)
              arrayOfByte = FilesKt.readBytes(file); 
            if (arrayOfByte != null) {
              short s = BleTool.INSTANCE.calculateCRC16-BwKQO78(arrayOfByte);
              str6 = context.substring(20, 24);
              Intrinsics.checkNotNullExpressionValue(str6, "substring(...)");
              if (s == UStringsKt.toUShort(str6, 16)) {
                Log.e(paramFDUpdatingActivity.TAG, "CRC verification succeeded");
                bleTool1 = BleTool.INSTANCE;
                str6 = InstructChar.getSEND_HEAD_2501();
                str7 = Command_2501.INSTANCE.getC_22050400000000();
                BleTool.sendInstruct$default(bleTool1, str6 + str7, null, null, 6, null);
              } else {
                Log.e(((FDUpdatingActivity)bleTool1).TAG, "File verification failed");
                bleTool1.showErrorDialog("0x2203");
              } 
            } 
          } 
        case 1538:
          if (str7.equals("02")) {
            str6 = str6.substring(20, 22);
            Intrinsics.checkNotNullExpressionValue(str6, "substring(...)");
            if (Intrinsics.areEqual(str6, "00")) {
              byte[] arrayOfByte;
              Log.e(((FDUpdatingActivity)bleTool1).TAG, "Front derailleur firmware: Flash erased successfully");
              textView = ((ActUpdatingBinding)bleTool1.getBinding()).tvUpdatingContent;
              str7 = bleTool1.getString(R.string.underway);
              str6 = bleTool1.getString(R.string.updating_txt_4);
              textView.setText(str7 + str6);
              ((ActUpdatingBinding)bleTool1.getBinding()).ivDfuBanner2.setImageResource(R.drawable.dfu_update_3);
              ((ActUpdatingBinding)bleTool1.getBinding()).ivUpdating2.setImageResource(R.drawable.ic_check);
              ((ActUpdatingBinding)bleTool1.getBinding()).tvUpdating2.setTextColor(ContextCompat.getColor((Context)bleTool1, R.color.white));
              ((ActUpdatingBinding)bleTool1.getBinding()).ivDfuArrow.setImageResource(R.drawable.dfu_next);
              File file2 = ((FDUpdatingActivity)bleTool1).OTAFile;
              File file1 = file;
              if (file2 != null)
                arrayOfByte = FilesKt.readBytes(file2); 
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
                for (byte[] arrayOfByte1 : arrayList)
                  ((FDUpdatingActivity)bleTool1).otaArray.add(arrayOfByte1); 
                Log.e(((FDUpdatingActivity)bleTool1).TAG, String.valueOf(((FDUpdatingActivity)bleTool1).otaArray.size()));
                textView1 = ((ActUpdatingBinding)bleTool1.getBinding()).tvUpdating2;
                str7 = bleTool1.getString(R.string.updating_txt_4);
                textView1.setText(str7 + " (0%)");
                textView1 = (TextView)((FDUpdatingActivity)bleTool1).otaArray.get(0);
                Intrinsics.checkNotNullExpressionValue(textView1, "get(...)");
                bleTool1.sendByteInstruct((byte[])textView1, ((FDUpdatingActivity)bleTool1).address);
                break;
              } 
            } else {
              bleTool1.showErrorDialog("0x2202");
            } 
          } 
        case 1537:
          if (str7.equals("01")) {
            str1 = textView1.substring(20, 22);
            Intrinsics.checkNotNullExpressionValue(str1, "substring(...)");
            if (Intrinsics.areEqual(str1, "00")) {
              Log.e(((FDUpdatingActivity)bleTool1).TAG, "Firmware update handshake succeeded");
              File file1 = ((FDUpdatingActivity)bleTool1).OTAFile;
              TextView textView2 = textView;
              if (file1 != null) {
                String str = Integer.toString((int)file1.length(), CharsKt.checkRadix(16));
                Intrinsics.checkNotNullExpressionValue(str, "toString(...)");
                textView2 = textView;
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
        Log.e(((FDUpdatingActivity)str2).TAG, "Front derailleur OTA started successfully");
        bleTool = BleTool.INSTANCE;
        str1 = InstructChar.getSEND_HEAD_2501();
        str2 = Command_2501.INSTANCE.getC_22050100000000();
        BleTool.sendInstruct$default(bleTool, str1 + str2, null, null, 6, null);
      } 
      str2.showErrorDialog("0x2200");
    } 
    if (StringsKt.contains$default(str4, bleTool + "23", false, 2, null)) {
      str2.timerCancel();
      str1 = str1.substring(18, 20);
      Intrinsics.checkNotNullExpressionValue(str1, "substring(...)");
      if (Intrinsics.areEqual(str1, "00")) {
        int i = ((FDUpdatingActivity)str2).sendNum + 1;
        ((FDUpdatingActivity)str2).sendNum = i;
        float f1 = i / ((FDUpdatingActivity)str2).otaArray.size();
        float f2 = 100;
        TextView textView1 = ((ActUpdatingBinding)str2.getBinding()).tvUpdating2;
        String str = str2.getString(R.string.updating_txt_4);
        i = (int)(f1 * f2);
        textView1.setText(str + " (" + i + "%)");
        if (((FDUpdatingActivity)str2).sendNum <= ((FDUpdatingActivity)str2).otaArray.size() - 1) {
          ((FDUpdatingActivity)str2).address += 230;
          textView1 = (TextView)((FDUpdatingActivity)str2).otaArray.get(((FDUpdatingActivity)str2).sendNum);
          Intrinsics.checkNotNullExpressionValue(textView1, "get(...)");
          str2.sendByteInstruct((byte[])textView1, ((FDUpdatingActivity)str2).address);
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
    bleTool.sendByteInstruct(paramArrayOfbyte, arrayOfByte, new FDUpdatingActivity$sendByteInstruct$1());
  }
  
  private final void showBackDialog() {
    CustomDialog.build().setMaskColor(getColor(R.color.dialogMaskColor)).setCustomView(new FDUpdatingActivity$showBackDialog$1(R.layout.dialog_tip)).show();
  }
  
  private final void showErrorDialog(String paramString) {
    CustomDialog.build().setMaskColor(getColor(R.color.dialogMaskColor)).setCustomView(new FDUpdatingActivity$showErrorDialog$1(paramString, R.layout.dialog_tip_img)).show();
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
    finishSpeciallyActivity((Class)FDUpdateInfoActivity.class);
    finishSpeciallyActivity((Class)DeviceManage2501Activity.class);
  }
  
  public void initListener() {
    ((ActUpdatingBinding)getBinding()).include5.ivBack.setOnClickListener(new FDUpdatingActivity$$ExternalSyntheticLambda1(this));
    ((ActUpdatingBinding)getBinding()).tvFinish.setOnClickListener(new FDUpdatingActivity$$ExternalSyntheticLambda2(this));
  }
  
  public void initView() {
    EventBus.getDefault().register(this);
    MyApplication.Companion.getDefault().setIsdfuing(true);
    ((ActUpdatingBinding)getBinding()).include5.tvTitle.setText(getString(R.string.update_device));
    TextView textView = ((ActUpdatingBinding)getBinding()).tvUpdatingContent;
    String str2 = getString(R.string.underway);
    String str3 = getString(R.string.updating_txt_2);
    textView.setText(str2 + str3);
    str2 = getIntent().getStringExtra("downUrl");
    String str1 = str2;
    if (str2 == null)
      str1 = ""; 
    this.downUrl = str1;
    downloadFile();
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
      runOnUiThread(new FDUpdatingActivity$$ExternalSyntheticLambda0(paramBleAnswerEvent.content, InstructChar.getANSWER_HEAD_2501(), this));
    } 
  }
  
  public final void setDownUrl(String paramString) {
    Intrinsics.checkNotNullParameter(paramString, "<set-?>");
    this.downUrl = paramString;
  }
  
  public final void timerCancel() {
    this.timer.cancel();
  }
  
  public final void timerStart() {
    Timer timer = new Timer();
    this.timer = timer;
    timer.schedule(new FDUpdatingActivity$timerStart$1(), 5000L);
  }
  
  @Metadata(d1 = {"\000e\n\000\n\002\030\002\n\000\n\002\020\002\n\000\n\002\030\002\n\002\b\002\n\002\020\b\n\000\n\002\020%\n\002\020\016\n\002\020!\n\002\b\005\n\002\030\002\n\000\n\002\030\002\n\000\n\002\030\002\n\002\b\002\n\002\030\002\n\000\n\002\020\013\n\000\n\002\030\002\n\002\b\002\n\002\020\t\n\002\b\004\n\002\030\002\n\000*\001\000\b\n\030\0002\0020\001J\020\020\002\032\0020\0032\006\020\004\032\0020\005H\026J2\020\006\032\0020\0032\006\020\004\032\0020\0052\006\020\007\032\0020\b2\030\020\t\032\024\022\004\022\0020\013\022\n\022\b\022\004\022\0020\0130\f0\nH\026J:\020\r\032\0020\0032\006\020\004\032\0020\0052\006\020\007\032\0020\b2\006\020\016\032\0020\b2\030\020\017\032\024\022\004\022\0020\013\022\n\022\b\022\004\022\0020\0130\f0\nH\026J*\020\020\032\0020\0032\006\020\004\032\0020\0052\006\020\021\032\0020\0222\b\020\023\032\004\030\0010\0242\006\020\025\032\0020\026H\026J(\020\027\032\0020\0032\006\020\004\032\0020\0052\006\020\030\032\0020\0312\006\020\032\032\0020\0332\006\020\034\032\0020\035H\026J(\020\036\032\0020\0032\006\020\004\032\0020\0052\006\020\007\032\0020\b2\006\020\037\032\0020 2\006\020!\032\0020\026H\026J \020\"\032\0020\0032\006\020\004\032\0020\0052\006\020#\032\0020 2\006\020\025\032\0020\026H\026J*\020$\032\0020\0032\006\020\004\032\0020\0052\006\020\007\032\0020\b2\b\020\030\032\004\030\0010%2\006\020!\032\0020\026H\026¨\006&"}, d2 = {"com/ltwoo/estep/module/dfu/FDUpdatingActivity$downloadFile$1", "Lcom/liulishuo/okdownload/core/listener/DownloadListener4WithSpeed;", "taskStart", "", "task", "Lcom/liulishuo/okdownload/DownloadTask;", "connectStart", "blockIndex", "", "requestHeaderFields", "", "", "", "connectEnd", "responseCode", "responseHeaderFields", "taskEnd", "cause", "Lcom/liulishuo/okdownload/core/cause/EndCause;", "realCause", "Ljava/lang/Exception;", "taskSpeed", "Lcom/liulishuo/okdownload/SpeedCalculator;", "infoReady", "info", "Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;", "fromBreakpoint", "", "model", "Lcom/liulishuo/okdownload/core/listener/assist/Listener4SpeedAssistExtend$Listener4SpeedModel;", "progressBlock", "currentBlockOffset", "", "blockSpeed", "progress", "currentOffset", "blockEnd", "Lcom/liulishuo/okdownload/core/breakpoint/BlockInfo;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class FDUpdatingActivity$downloadFile$1 extends DownloadListener4WithSpeed {
    final FDUpdatingActivity this$0;
    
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
        (FDUpdatingActivity.access$getBinding(FDUpdatingActivity.this)).ivUpdating1.setImageResource(R.drawable.ic_check);
        (FDUpdatingActivity.access$getBinding(FDUpdatingActivity.this)).tvUpdating1.setTextColor(ContextCompat.getColor((Context)FDUpdatingActivity.this, R.color.white));
        (FDUpdatingActivity.access$getBinding(FDUpdatingActivity.this)).ivDfuBanner1.setImageResource(R.drawable.dfu_update_1);
        String str2 = AppConfig.getUpdateFilePath();
        String str1 = AppConfig.getUpdateFDFileName();
        if (FileUtils.isFileExists(str2 + "/" + str1)) {
          FDUpdatingActivity fDUpdatingActivity = FDUpdatingActivity.this;
          str1 = AppConfig.getUpdateFilePath();
          String str4 = AppConfig.getUpdateFDFileName();
          fDUpdatingActivity.OTAFile = new File(str1 + "/" + str4);
          BleTool bleTool = BleTool.INSTANCE;
          str4 = InstructChar.getSEND_HEAD_2501();
          String str3 = Command_2501.INSTANCE.getC_22050000000000();
          BleTool.sendInstruct$default(bleTool, str4 + str3, null, null, 6, null);
        } 
      } else {
        (FDUpdatingActivity.access$getBinding(FDUpdatingActivity.this)).tvUpdatingContent.setText(FDUpdatingActivity.this.getString(R.string.download_error));
        FDUpdatingActivity fDUpdatingActivity = FDUpdatingActivity.this;
        Context context = (Context)fDUpdatingActivity;
        String str = fDUpdatingActivity.getString(R.string.download_error);
        Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
        ExtensionsKt.showToast(context, str);
        (FDUpdatingActivity.access$getBinding(FDUpdatingActivity.this)).tvFinish.setEnabled(true);
        MyApplication.Companion.getDefault().setIsdfuing(false);
        (FDUpdatingActivity.access$getBinding(FDUpdatingActivity.this)).tvFinish.setBackgroundResource(R.drawable.btn_confirm_shape);
        (FDUpdatingActivity.access$getBinding(FDUpdatingActivity.this)).tvFinish.setText(FDUpdatingActivity.this.getString(R.string.retry));
      } 
    }
    
    public void taskStart(DownloadTask param1DownloadTask) {
      Intrinsics.checkNotNullParameter(param1DownloadTask, "task");
    }
  }
  
  @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/module/dfu/FDUpdatingActivity$fdUpdateError$1", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "dialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class FDUpdatingActivity$fdUpdateError$1 extends OnBindView<CustomDialog> {
    final FDUpdatingActivity this$0;
    
    FDUpdatingActivity$fdUpdateError$1(int param1Int) {
      super(param1Int);
    }
    
    private static final void onBind$lambda$1$lambda$0(CustomDialog param1CustomDialog, FDUpdatingActivity param1FDUpdatingActivity, View param1View) {
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
      param1FDUpdatingActivity.finish();
    }
    
    public void onBind(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1View);
      FDUpdatingActivity fDUpdatingActivity = FDUpdatingActivity.this;
      TextView textView = (TextView)param1View.findViewById(R.id.dialog_tip);
      String str = fDUpdatingActivity.getString(R.string.firmware_upgrade_error_tips);
      textView.setText(str + " 0x2204");
      textView.setGravity(8388611);
      ((TextView)param1View.findViewById(R.id.tv_ok)).setOnClickListener(new FDUpdatingActivity$fdUpdateError$1$$ExternalSyntheticLambda0(param1CustomDialog, fDUpdatingActivity));
    }
  }
  
  @Metadata(d1 = {"\000'\n\000\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\b\n\002\b\002\n\002\020\022\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\0020\001J \020\002\032\0020\0032\006\020\004\032\0020\0052\006\020\006\032\0020\0052\006\020\007\032\0020\bH\026J\020\020\t\032\0020\0032\006\020\n\032\0020\013H\026¨\006\f"}, d2 = {"com/ltwoo/estep/module/dfu/FDUpdatingActivity$sendByteInstruct$1", "Lcom/clj/fastble/callback/BleWriteCallback;", "onWriteSuccess", "", "current", "", "total", "justWrite", "", "onWriteFailure", "exception", "Lcom/clj/fastble/exception/BleException;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class FDUpdatingActivity$sendByteInstruct$1 extends BleWriteCallback {
    public void onWriteFailure(BleException param1BleException) {
      Intrinsics.checkNotNullParameter(param1BleException, "exception");
      LogUtils.eTag("onFailureWhite", new Object[] { "Failed to send command" });
    }
    
    public void onWriteSuccess(int param1Int1, int param1Int2, byte[] param1ArrayOfbyte) {
      Intrinsics.checkNotNullParameter(param1ArrayOfbyte, "justWrite");
      LogUtils.eTag("onSuccessWhite", new Object[] { HexUtil.formatHexString(param1ArrayOfbyte, true) });
    }
  }
  
  @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/module/dfu/FDUpdatingActivity$showBackDialog$1", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "dialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class FDUpdatingActivity$showBackDialog$1 extends OnBindView<CustomDialog> {
    final FDUpdatingActivity this$0;
    
    FDUpdatingActivity$showBackDialog$1(int param1Int) {
      super(param1Int);
    }
    
    private static final void onBind$lambda$2$lambda$0(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
    }
    
    private static final void onBind$lambda$2$lambda$1(CustomDialog param1CustomDialog, FDUpdatingActivity param1FDUpdatingActivity, View param1View) {
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
      param1FDUpdatingActivity.finish();
    }
    
    public void onBind(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1View);
      FDUpdatingActivity fDUpdatingActivity = FDUpdatingActivity.this;
      TextView textView = (TextView)param1View.findViewById(R.id.dialog_tip);
      textView.setText(fDUpdatingActivity.getString(R.string.upgrade_in_progress_tip));
      textView.setGravity(17);
      ((ImageView)param1View.findViewById(R.id.iv_cancel)).setOnClickListener(new FDUpdatingActivity$showBackDialog$1$$ExternalSyntheticLambda0(param1CustomDialog));
      ((ImageView)param1View.findViewById(R.id.iv_confirm)).setOnClickListener(new FDUpdatingActivity$showBackDialog$1$$ExternalSyntheticLambda1(param1CustomDialog, fDUpdatingActivity));
    }
  }
  
  @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/module/dfu/FDUpdatingActivity$showErrorDialog$1", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "dialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class FDUpdatingActivity$showErrorDialog$1 extends OnBindView<CustomDialog> {
    final String $msgType;
    
    final FDUpdatingActivity this$0;
    
    FDUpdatingActivity$showErrorDialog$1(String param1String, int param1Int) {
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
      FDUpdatingActivity fDUpdatingActivity = FDUpdatingActivity.this;
      String str2 = this.$msgType;
      TextView textView = (TextView)param1View.findViewById(R.id.dialog_tip);
      String str1 = fDUpdatingActivity.getString(R.string.firmware_upgrade_error_tips);
      textView.setText(str1 + " " + str2);
      textView.setGravity(8388611);
      textView = (TextView)param1View.findViewById(R.id.tv_ok);
      textView.setText(fDUpdatingActivity.getString(R.string.retry));
      textView.setOnClickListener(new FDUpdatingActivity$showErrorDialog$1$$ExternalSyntheticLambda0(param1CustomDialog));
      ((TextView)param1View.findViewById(R.id.tv_cancel)).setOnClickListener(new FDUpdatingActivity$showErrorDialog$1$$ExternalSyntheticLambda1(param1CustomDialog));
    }
  }
  
  @Metadata(d1 = {"\000\021\n\000\n\002\030\002\n\000\n\002\020\002\n\000*\001\000\b\n\030\0002\0020\001J\b\020\002\032\0020\003H\026¨\006\004"}, d2 = {"com/ltwoo/estep/module/dfu/FDUpdatingActivity$timerStart$1", "Ljava/util/TimerTask;", "run", "", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class FDUpdatingActivity$timerStart$1 extends TimerTask {
    final FDUpdatingActivity this$0;
    
    private static final void run$lambda$0(FDUpdatingActivity param1FDUpdatingActivity) {
      if (param1FDUpdatingActivity.filesResendNum < 4) {
        Context context = (Context)param1FDUpdatingActivity;
        int i = param1FDUpdatingActivity.filesResendNum;
        ExtensionsKt.showToast(context, "Retry send attempt: " + i + " times");
        context = param1FDUpdatingActivity.otaArray.get(param1FDUpdatingActivity.sendNum);
        Intrinsics.checkNotNullExpressionValue(context, "get(...)");
        param1FDUpdatingActivity.sendByteInstruct((byte[])context, param1FDUpdatingActivity.address);
        param1FDUpdatingActivity.timerStart();
      } else {
        param1FDUpdatingActivity.timerCancel();
      } 
    }
    
    public void run() {
      int i = FDUpdatingActivity.this.filesResendNum;
      FDUpdatingActivity.this.filesResendNum = i + 1;
      if (FDUpdatingActivity.this.filesResendNum > 3) {
        FDUpdatingActivity.this.filesResendNum = 0;
        FDUpdatingActivity.this.timerCancel();
        FDUpdatingActivity.this.showErrorDialog("0x23");
        return;
      } 
      FDUpdatingActivity fDUpdatingActivity = FDUpdatingActivity.this;
      fDUpdatingActivity.runOnUiThread(new FDUpdatingActivity$timerStart$1$$ExternalSyntheticLambda0(fDUpdatingActivity));
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\module\dfu\FDUpdatingActivity.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */