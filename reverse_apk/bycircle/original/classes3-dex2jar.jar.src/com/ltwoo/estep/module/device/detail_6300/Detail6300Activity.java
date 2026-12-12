package com.ltwoo.estep.module.device.detail_6300;

import android.content.Context;
import android.content.Intent;
import android.view.View;
import android.view.animation.Animation;
import android.view.animation.AnimationUtils;
import android.widget.TextView;
import androidx.appcompat.widget.AppCompatSeekBar;
import androidx.lifecycle.LifecycleOwner;
import androidx.lifecycle.MutableLiveData;
import androidx.lifecycle.Observer;
import com.blankj.utilcode.util.ActivityUtils;
import com.blankj.utilcode.util.LogUtils;
import com.blankj.utilcode.util.ThreadUtils;
import com.clj.fastble.BleManager;
import com.clj.fastble.callback.BleNotifyCallback;
import com.clj.fastble.callback.BleReadCallback;
import com.clj.fastble.exception.BleException;
import com.kongzue.dialogx.dialogs.CustomDialog;
import com.kongzue.dialogx.dialogs.WaitDialog;
import com.kongzue.dialogx.interfaces.OnBindView;
import com.ltwoo.estep.R;
import com.ltwoo.estep.base.BaseBean;
import com.ltwoo.estep.base.BaseBindingActivity;
import com.ltwoo.estep.base.RxSubscriber;
import com.ltwoo.estep.ble.BleDefinedUUIDs;
import com.ltwoo.estep.ble.BleTool;
import com.ltwoo.estep.ble.ByteTransformUtil;
import com.ltwoo.estep.databinding.Act6300DeviceDetailBinding;
import com.ltwoo.estep.module.device.detail_2501.DeviceConfig2501;
import com.ltwoo.estep.module.device.find_device.FindDeviceActivity;
import com.ltwoo.estep.utils.ExtensionsKt;
import com.ltwoo.estep.view.LongClickImageView;
import io.reactivex.rxjava3.disposables.Disposable;
import java.util.Locale;
import kotlin.Function;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.internal.FunctionAdapter;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.CharsKt;
import kotlin.text.Charsets;
import kotlin.text.StringsKt;

@Metadata(d1 = {"\0002\n\002\030\002\n\002\030\002\n\002\030\002\n\002\b\003\n\002\020\013\n\000\n\002\020\007\n\002\b\002\n\002\030\002\n\002\020\b\n\002\b\003\n\002\020\002\n\002\b\b\030\0002\b\022\004\022\0020\0020\001B\007¢\006\004\b\003\020\004J\b\020\017\032\0020\020H\026J\b\020\021\032\0020\020H\026J\b\020\022\032\0020\020H\026J\b\020\023\032\0020\020H\002J\b\020\024\032\0020\020H\002J\b\020\025\032\0020\020H\002J\006\020\026\032\0020\020J\b\020\027\032\0020\020H\026R\016\020\005\032\0020\006X\016¢\006\002\n\000R\016\020\007\032\0020\bX\016¢\006\002\n\000R\016\020\t\032\0020\bX\016¢\006\002\n\000R\027\020\n\032\b\022\004\022\0020\f0\013¢\006\b\n\000\032\004\b\r\020\016¨\006\030"}, d2 = {"Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;", "Lcom/ltwoo/estep/base/BaseBindingActivity;", "Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;", "<init>", "()V", "needBinding", "", "oldNumOfTurns", "", "oldDataTime", "batteryObserve", "Landroidx/lifecycle/MutableLiveData;", "", "getBatteryObserve", "()Landroidx/lifecycle/MutableLiveData;", "initData", "", "initView", "finish", "openPowerNotify", "readAndNotifyBattery", "notifyNordic", "addEquipment", "initListener", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
public final class Detail6300Activity extends BaseBindingActivity<Act6300DeviceDetailBinding> {
  private final MutableLiveData<Integer> batteryObserve = new MutableLiveData();
  
  private boolean needBinding;
  
  private float oldDataTime;
  
  private float oldNumOfTurns;
  
  private static final Unit initListener$lambda$1(Detail6300Activity paramDetail6300Activity, Integer paramInteger) {
    ((Act6300DeviceDetailBinding)paramDetail6300Activity.getBinding()).batteryTxt.setText(paramInteger + "%");
    if (paramInteger.intValue() > 100) {
      ((Act6300DeviceDetailBinding)paramDetail6300Activity.getBinding()).ivBattery.setImageResource(R.drawable.ic_battery_charging);
    } else {
      Intrinsics.checkNotNull(paramInteger);
      int i = paramInteger.intValue();
      if (81 <= i && i < 101) {
        ((Act6300DeviceDetailBinding)paramDetail6300Activity.getBinding()).ivBattery.setImageResource(R.drawable.ic_battery_100);
      } else {
        i = paramInteger.intValue();
        if (61 <= i && i < 81) {
          ((Act6300DeviceDetailBinding)paramDetail6300Activity.getBinding()).ivBattery.setImageResource(R.drawable.ic_battery_75);
        } else {
          i = paramInteger.intValue();
          if (31 <= i && i < 61) {
            ((Act6300DeviceDetailBinding)paramDetail6300Activity.getBinding()).ivBattery.setImageResource(R.drawable.ic_battery_50);
          } else {
            Animation animation;
            i = paramInteger.intValue();
            if (5 <= i && i < 31) {
              ((Act6300DeviceDetailBinding)paramDetail6300Activity.getBinding()).ivBattery.setImageResource(R.drawable.ic_battery_30);
              animation = AnimationUtils.loadAnimation((Context)paramDetail6300Activity, R.anim.big_to_small);
              Intrinsics.checkNotNullExpressionValue(animation, "loadAnimation(...)");
              ((Act6300DeviceDetailBinding)paramDetail6300Activity.getBinding()).ivBattery.startAnimation(animation);
            } else {
              i = animation.intValue();
              if (i >= 0 && i < 6) {
                ((Act6300DeviceDetailBinding)paramDetail6300Activity.getBinding()).ivBattery.setImageResource(R.drawable.ic_battery_25);
                animation = AnimationUtils.loadAnimation((Context)paramDetail6300Activity, R.anim.big_to_small);
                Intrinsics.checkNotNullExpressionValue(animation, "loadAnimation(...)");
                ((Act6300DeviceDetailBinding)paramDetail6300Activity.getBinding()).ivBattery.startAnimation(animation);
              } 
            } 
          } 
        } 
      } 
    } 
    return Unit.INSTANCE;
  }
  
  private static final void initListener$lambda$2(Detail6300Activity paramDetail6300Activity, View paramView) {
    paramDetail6300Activity.startActivity((new Intent((Context)paramDetail6300Activity, DeviceManage6300Activity.class)).putExtra("version", ((Act6300DeviceDetailBinding)paramDetail6300Activity.getBinding()).deviceVersion.getText().toString()));
  }
  
  private static final void initListener$lambda$3(Detail6300Activity paramDetail6300Activity, View paramView) {
    CustomDialog.build().setMaskColor(paramDetail6300Activity.getColor(R.color.dialogMaskColor)).setCustomView(new Detail6300Activity$initListener$3$1(R.layout.dialog_tip_img)).show();
  }
  
  private static final void initListener$lambda$4(Detail6300Activity paramDetail6300Activity, View paramView) {
    CustomDialog.build().setMaskColor(paramDetail6300Activity.getColor(R.color.dialogMaskColor)).setCustomView(new Detail6300Activity$initListener$4$1(R.layout.dialog_gain)).show();
  }
  
  private static final boolean initView$lambda$0(WaitDialog paramWaitDialog) {
    WaitDialog.dismiss();
    return false;
  }
  
  private final void notifyNordic() {
    BleManager.getInstance().notify(BleTool.INSTANCE.getMBleDevice(), BleDefinedUUIDs.Service.NORDIC_UART.toString(), BleDefinedUUIDs.Characteristic.TX_CHARACTERISTIC.toString(), new Detail6300Activity$notifyNordic$1());
  }
  
  private final void openPowerNotify() {
    BleManager.getInstance().notify(BleTool.INSTANCE.getMBleDevice(), BleDefinedUUIDs.Service.T2_kinetic.toString(), BleDefinedUUIDs.Characteristic.T2_kinetic.toString(), new Detail6300Activity$openPowerNotify$1());
  }
  
  private final void readAndNotifyBattery() {
    BleManager.getInstance().read(BleTool.INSTANCE.getMBleDevice(), BleDefinedUUIDs.Service.BATTERY.toString(), BleDefinedUUIDs.Characteristic.BATTERY.toString(), new Detail6300Activity$readAndNotifyBattery$1());
  }
  
  public final void addEquipment() {
    // Byte code:
    //   0: new java/util/HashMap
    //   3: dup
    //   4: invokespecial <init> : ()V
    //   7: astore #4
    //   9: aload #4
    //   11: checkcast java/util/Map
    //   14: astore_3
    //   15: getstatic com/ltwoo/estep/ble/BleTool.INSTANCE : Lcom/ltwoo/estep/ble/BleTool;
    //   18: invokevirtual getMBleDevice : ()Lcom/clj/fastble/data/BleDevice;
    //   21: astore_1
    //   22: aload_1
    //   23: invokestatic checkNotNull : (Ljava/lang/Object;)V
    //   26: aload_3
    //   27: ldc_w 'snNumber'
    //   30: aload_1
    //   31: invokevirtual getName : ()Ljava/lang/String;
    //   34: invokeinterface put : (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    //   39: pop
    //   40: aload_3
    //   41: ldc_w 'name'
    //   44: aload_0
    //   45: invokevirtual getBinding : ()Landroidx/viewbinding/ViewBinding;
    //   48: checkcast com/ltwoo/estep/databinding/Act6300DeviceDetailBinding
    //   51: getfield deviceName : Landroid/widget/TextView;
    //   54: invokevirtual getText : ()Ljava/lang/CharSequence;
    //   57: invokevirtual toString : ()Ljava/lang/String;
    //   60: invokeinterface put : (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    //   65: pop
    //   66: aload_3
    //   67: ldc 'version'
    //   69: aload_0
    //   70: invokevirtual getBinding : ()Landroidx/viewbinding/ViewBinding;
    //   73: checkcast com/ltwoo/estep/databinding/Act6300DeviceDetailBinding
    //   76: getfield deviceVersion : Landroid/widget/TextView;
    //   79: invokevirtual getText : ()Ljava/lang/CharSequence;
    //   82: invokevirtual toString : ()Ljava/lang/String;
    //   85: invokeinterface put : (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    //   90: pop
    //   91: aload_3
    //   92: ldc_w 'deviceId'
    //   95: getstatic com/ltwoo/estep/ble/InstructChar.INSTANCE : Lcom/ltwoo/estep/ble/InstructChar;
    //   98: invokevirtual getCHAR_DEVICE_ID : ()Ljava/lang/String;
    //   101: invokeinterface put : (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    //   106: pop
    //   107: getstatic com/ltwoo/estep/ble/BleTool.INSTANCE : Lcom/ltwoo/estep/ble/BleTool;
    //   110: invokevirtual getMBleDevice : ()Lcom/clj/fastble/data/BleDevice;
    //   113: astore_1
    //   114: aload_1
    //   115: ifnull -> 129
    //   118: aload_1
    //   119: invokevirtual getMac : ()Ljava/lang/String;
    //   122: astore_2
    //   123: aload_2
    //   124: astore_1
    //   125: aload_2
    //   126: ifnonnull -> 133
    //   129: ldc_w ''
    //   132: astore_1
    //   133: aload_3
    //   134: ldc_w 'mac'
    //   137: aload_1
    //   138: invokeinterface put : (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    //   143: pop
    //   144: getstatic com/ltwoo/estep/api/RetrofitManager.INSTANCE : Lcom/ltwoo/estep/api/RetrofitManager;
    //   147: invokevirtual getService : ()Lcom/ltwoo/estep/api/ApiService;
    //   150: aload #4
    //   152: invokeinterface addEquipment : (Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
    //   157: invokestatic io : ()Lio/reactivex/rxjava3/core/Scheduler;
    //   160: invokevirtual subscribeOn : (Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    //   163: invokestatic mainThread : ()Lio/reactivex/rxjava3/core/Scheduler;
    //   166: invokevirtual observeOn : (Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    //   169: new com/ltwoo/estep/module/device/detail_6300/Detail6300Activity$addEquipment$1
    //   172: dup
    //   173: aload_0
    //   174: invokespecial <init> : (Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;)V
    //   177: checkcast io/reactivex/rxjava3/core/Observer
    //   180: invokevirtual subscribe : (Lio/reactivex/rxjava3/core/Observer;)V
    //   183: return
  }
  
  public void finish() {
    if (WaitDialog.getInstance().isShow())
      WaitDialog.dismiss(); 
    if (this.needBinding)
      ActivityUtils.finishActivity(FindDeviceActivity.class); 
    BleManager.getInstance().clearCharacterCallback(BleTool.INSTANCE.getMBleDevice());
    if (BleManager.getInstance().isConnected(BleTool.INSTANCE.getMBleDevice()))
      BleManager.getInstance().disconnect(BleTool.INSTANCE.getMBleDevice()); 
    DeviceConfig2501.INSTANCE.reset();
    BleTool.INSTANCE.reset();
    super.finish();
  }
  
  public final MutableLiveData<Integer> getBatteryObserve() {
    return this.batteryObserve;
  }
  
  public void initData() {
    this.needBinding = getIntent().getBooleanExtra("needBinding", false);
  }
  
  public void initListener() {
    this.batteryObserve.observe((LifecycleOwner)this, new Detail6300Activity$sam$androidx_lifecycle_Observer$0(new Detail6300Activity$$ExternalSyntheticLambda1(this)));
    ((Act6300DeviceDetailBinding)getBinding()).ivManage.setOnClickListener(new Detail6300Activity$$ExternalSyntheticLambda2(this));
    ((Act6300DeviceDetailBinding)getBinding()).tvCalibration.setOnClickListener(new Detail6300Activity$$ExternalSyntheticLambda3(this));
    ((Act6300DeviceDetailBinding)getBinding()).llGain.setOnClickListener(new Detail6300Activity$$ExternalSyntheticLambda4(this));
  }
  
  public void initView() {
    WaitDialog.show(getString(R.string.loading)).setOnBackPressedListener(new Detail6300Activity$$ExternalSyntheticLambda0());
    openPowerNotify();
    Thread.sleep(200L);
    BleManager.getInstance().read(BleTool.INSTANCE.getMBleDevice(), BleDefinedUUIDs.Service.DEVICE_INFO.toString(), BleDefinedUUIDs.Characteristic.FIRMWARE_REVISION.toString(), new Detail6300Activity$initView$2());
  }
  
  @Metadata(d1 = {"\000%\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\002\b\002\n\002\030\002\n\002\b\003*\001\000\b\n\030\0002\n\022\006\022\004\030\0010\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\006H\024J\020\020\007\032\0020\0042\006\020\b\032\0020\tH\026J\022\020\n\032\0020\0042\b\020\013\032\004\030\0010\002H\025¨\006\f"}, d2 = {"com/ltwoo/estep/module/device/detail_6300/Detail6300Activity$addEquipment$1", "Lcom/ltwoo/estep/base/RxSubscriber;", "Lcom/ltwoo/estep/base/BaseBean;", "_onError", "", "message", "", "onSubscribe", "d", "Lio/reactivex/rxjava3/disposables/Disposable;", "_onNext", "t", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class Detail6300Activity$addEquipment$1 extends RxSubscriber<BaseBean> {
    final Detail6300Activity this$0;
    
    Detail6300Activity$addEquipment$1() {
      super((Context)param1Detail6300Activity, false);
    }
    
    protected void _onError(String param1String) {}
    
    protected void _onNext(BaseBean param1BaseBean) {
      if (param1BaseBean != null) {
        Context context;
        Detail6300Activity detail6300Activity = Detail6300Activity.this;
        int i = param1BaseBean.code;
        if (i != 200) {
          Context context1;
          String str;
          if (i != 202) {
            context1 = (Context)detail6300Activity;
            str = detail6300Activity.getString(R.string.binding_device_failed_hint);
            Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
            ExtensionsKt.showToast(context1, str);
          } else {
            context = (Context)str;
            String str1 = ((BaseBean)context1).msg;
            Intrinsics.checkNotNullExpressionValue(str1, "msg");
            ExtensionsKt.showToast(context, str1);
          } 
        } else {
          Context context1 = context;
          String str = context.getString(R.string.binding_device_succeeded);
          Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
          ExtensionsKt.showToast(context1, str);
          BleTool.INSTANCE.setBind(true);
        } 
      } 
    }
    
    public void onSubscribe(Disposable param1Disposable) {
      Intrinsics.checkNotNullParameter(param1Disposable, "d");
    }
  }
  
  @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/module/device/detail_6300/Detail6300Activity$initListener$3$1", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "dialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class Detail6300Activity$initListener$3$1 extends OnBindView<CustomDialog> {
    final Detail6300Activity this$0;
    
    Detail6300Activity$initListener$3$1(int param1Int) {
      super(param1Int);
    }
    
    private static final void onBind$lambda$3$lambda$1(Detail6300Activity param1Detail6300Activity, CustomDialog param1CustomDialog, View param1View) {
      BleTool.sendTxt$default(BleTool.INSTANCE, "ca", null, 2, null);
      ThreadUtils.runOnUiThreadDelayed(new Detail6300Activity$initListener$3$1$$ExternalSyntheticLambda2(param1Detail6300Activity, param1CustomDialog), 200L);
    }
    
    private static final void onBind$lambda$3$lambda$1$lambda$0(Detail6300Activity param1Detail6300Activity, CustomDialog param1CustomDialog) {
      BleTool.sendTxt$default(BleTool.INSTANCE, "cg", null, 2, null);
      ExtensionsKt.showToast((Context)param1Detail6300Activity, "Calibration complete!");
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
    }
    
    private static final void onBind$lambda$3$lambda$2(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
    }
    
    public void onBind(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1View);
      Detail6300Activity detail6300Activity = Detail6300Activity.this;
      TextView textView = (TextView)param1View.findViewById(R.id.dialog_tip);
      textView.setText("Ensure no load, then tap confirm to start calibration");
      textView.setGravity(8388611);
      ((TextView)param1View.findViewById(R.id.tv_ok)).setOnClickListener(new Detail6300Activity$initListener$3$1$$ExternalSyntheticLambda0(detail6300Activity, param1CustomDialog));
      ((TextView)param1View.findViewById(R.id.tv_cancel)).setOnClickListener(new Detail6300Activity$initListener$3$1$$ExternalSyntheticLambda1(param1CustomDialog));
    }
  }
  
  @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/module/device/detail_6300/Detail6300Activity$initListener$4$1", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "dialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class Detail6300Activity$initListener$4$1 extends OnBindView<CustomDialog> {
    final Detail6300Activity this$0;
    
    Detail6300Activity$initListener$4$1(int param1Int) {
      super(param1Int);
    }
    
    private static final void onBind$lambda$4$lambda$0(AppCompatSeekBar param1AppCompatSeekBar, TextView param1TextView, View param1View) {
      param1AppCompatSeekBar.setProgress(param1AppCompatSeekBar.getProgress() - 1);
      int i = param1AppCompatSeekBar.getProgress();
      param1TextView.setText("Power output: " + i + "%");
    }
    
    private static final void onBind$lambda$4$lambda$1(AppCompatSeekBar param1AppCompatSeekBar, TextView param1TextView, View param1View) {
      param1AppCompatSeekBar.setProgress(param1AppCompatSeekBar.getProgress() + 1);
      int i = param1AppCompatSeekBar.getProgress();
      param1TextView.setText("Power output: " + i + "%");
    }
    
    private static final void onBind$lambda$4$lambda$2(AppCompatSeekBar param1AppCompatSeekBar, CustomDialog param1CustomDialog, View param1View) {
      BleTool bleTool = BleTool.INSTANCE;
      int i = param1AppCompatSeekBar.getProgress();
      BleTool.sendTxt$default(bleTool, "cp:" + (i - 100), null, 2, null);
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
    }
    
    private static final void onBind$lambda$4$lambda$3(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
    }
    
    public void onBind(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1View);
      Detail6300Activity detail6300Activity = Detail6300Activity.this;
      LongClickImageView longClickImageView2 = (LongClickImageView)param1View.findViewById(R.id.iv_reduce);
      LongClickImageView longClickImageView1 = (LongClickImageView)param1View.findViewById(R.id.iv_add);
      AppCompatSeekBar appCompatSeekBar = (AppCompatSeekBar)param1View.findViewById(R.id.sb_power);
      TextView textView = (TextView)param1View.findViewById(R.id.tv_power_output);
      appCompatSeekBar.setEnabled(false);
      appCompatSeekBar.setProgress(Integer.parseInt(StringsKt.replace$default((Detail6300Activity.access$getBinding(detail6300Activity)).tvGain.getText().toString(), "%", "", false, 4, null)));
      int i = appCompatSeekBar.getProgress();
      textView.setText("Power output: " + i + "%");
      longClickImageView2.setOnClickListener(new Detail6300Activity$initListener$4$1$$ExternalSyntheticLambda0(appCompatSeekBar, textView));
      longClickImageView1.setOnClickListener(new Detail6300Activity$initListener$4$1$$ExternalSyntheticLambda1(appCompatSeekBar, textView));
      ((TextView)param1View.findViewById(R.id.tv_ok)).setOnClickListener(new Detail6300Activity$initListener$4$1$$ExternalSyntheticLambda2(appCompatSeekBar, param1CustomDialog));
      ((TextView)param1View.findViewById(R.id.tv_cancel)).setOnClickListener(new Detail6300Activity$initListener$4$1$$ExternalSyntheticLambda3(param1CustomDialog));
    }
  }
  
  @Metadata(d1 = {"\000\037\n\000\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\022\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\0020\001J\022\020\002\032\0020\0032\b\020\004\032\004\030\0010\005H\026J\022\020\006\032\0020\0032\b\020\007\032\004\030\0010\bH\026¨\006\t"}, d2 = {"com/ltwoo/estep/module/device/detail_6300/Detail6300Activity$initView$2", "Lcom/clj/fastble/callback/BleReadCallback;", "onReadSuccess", "", "data", "", "onReadFailure", "exception", "Lcom/clj/fastble/exception/BleException;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class Detail6300Activity$initView$2 extends BleReadCallback {
    final Detail6300Activity this$0;
    
    private static final void onReadSuccess$lambda$0(Detail6300Activity param1Detail6300Activity) {
      param1Detail6300Activity.readAndNotifyBattery();
    }
    
    public void onReadFailure(BleException param1BleException) {}
    
    public void onReadSuccess(byte[] param1ArrayOfbyte) {
      TextView textView = (Detail6300Activity.access$getBinding(Detail6300Activity.this)).deviceVersion;
      Intrinsics.checkNotNull(param1ArrayOfbyte);
      textView.setText("v".concat(new String(param1ArrayOfbyte, Charsets.UTF_8)));
      if (Detail6300Activity.this.needBinding)
        Detail6300Activity.this.addEquipment(); 
      ThreadUtils.runOnUiThreadDelayed(new Detail6300Activity$initView$2$$ExternalSyntheticLambda0(Detail6300Activity.this), 200L);
    }
  }
  
  @Metadata(d1 = {"\000!\n\000\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\002\b\002\n\002\020\022\n\000*\001\000\b\n\030\0002\0020\001J\b\020\002\032\0020\003H\026J\022\020\004\032\0020\0032\b\020\005\032\004\030\0010\006H\026J\022\020\007\032\0020\0032\b\020\b\032\004\030\0010\tH\027¨\006\n"}, d2 = {"com/ltwoo/estep/module/device/detail_6300/Detail6300Activity$notifyNordic$1", "Lcom/clj/fastble/callback/BleNotifyCallback;", "onNotifySuccess", "", "onNotifyFailure", "exception", "Lcom/clj/fastble/exception/BleException;", "onCharacteristicChanged", "data", "", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class Detail6300Activity$notifyNordic$1 extends BleNotifyCallback {
    final Detail6300Activity this$0;
    
    private static final void onCharacteristicChanged$lambda$1(byte[] param1ArrayOfbyte, Detail6300Activity param1Detail6300Activity) {
      LogUtils.eTag("onSuccessChar", new Object[] { ByteTransformUtil.bytesToHex(param1ArrayOfbyte) });
      String str1 = ByteTransformUtil.bytesToHex(param1ArrayOfbyte);
      Intrinsics.checkNotNullExpressionValue(str1, "bytesToHex(...)");
      str1 = str1.toUpperCase(Locale.ROOT);
      Intrinsics.checkNotNullExpressionValue(str1, "toUpperCase(...)");
      str1 = ExtensionsKt.hexToUtf8(StringsKt.replace$default(str1, " ", "", false, 4, null));
      String str2 = str1;
      if (StringsKt.contains$default(str2, "cp:", false, 2, null)) {
        ExtensionsKt.showToast((Context)param1Detail6300Activity, "Gain set successfully");
        BleTool.sendTxt$default(BleTool.INSTANCE, "gp", null, 2, null);
      } else if (StringsKt.contains$default(str2, "gp:", false, 2, null)) {
        TextView textView = (Detail6300Activity.access$getBinding(param1Detail6300Activity)).tvGain;
        int i = Integer.parseInt(StringsKt.replace$default(str1, "gp:", "", false, 4, null));
        textView.setText((i + 100) + "%");
      } 
    }
    
    private static final void onNotifySuccess$lambda$0() {
      BleTool.sendTxt$default(BleTool.INSTANCE, "gp", null, 2, null);
    }
    
    public void onCharacteristicChanged(byte[] param1ArrayOfbyte) {
      Detail6300Activity detail6300Activity = Detail6300Activity.this;
      detail6300Activity.runOnUiThread(new Detail6300Activity$notifyNordic$1$$ExternalSyntheticLambda0(param1ArrayOfbyte, detail6300Activity));
    }
    
    public void onNotifyFailure(BleException param1BleException) {}
    
    public void onNotifySuccess() {
      LogUtils.eTag("onSuccess", new Object[] { "NORDIC notify success" });
      ThreadUtils.runOnUiThreadDelayed(new Detail6300Activity$notifyNordic$1$$ExternalSyntheticLambda1(), 200L);
    }
  }
  
  @Metadata(d1 = {"\000!\n\000\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\002\b\002\n\002\020\022\n\000*\001\000\b\n\030\0002\0020\001J\b\020\002\032\0020\003H\026J\022\020\004\032\0020\0032\b\020\005\032\004\030\0010\006H\026J\022\020\007\032\0020\0032\b\020\b\032\004\030\0010\tH\027¨\006\n"}, d2 = {"com/ltwoo/estep/module/device/detail_6300/Detail6300Activity$openPowerNotify$1", "Lcom/clj/fastble/callback/BleNotifyCallback;", "onNotifySuccess", "", "onNotifyFailure", "exception", "Lcom/clj/fastble/exception/BleException;", "onCharacteristicChanged", "data", "", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class Detail6300Activity$openPowerNotify$1 extends BleNotifyCallback {
    final Detail6300Activity this$0;
    
    private static final void onCharacteristicChanged$lambda$1(byte[] param1ArrayOfbyte, Detail6300Activity param1Detail6300Activity) {
      boolean bool1;
      LogUtils.eTag("onSuccessChar", new Object[] { ByteTransformUtil.bytesToHex(param1ArrayOfbyte) });
      String str1 = ByteTransformUtil.bytesToHex(param1ArrayOfbyte);
      Intrinsics.checkNotNullExpressionValue(str1, "bytesToHex(...)");
      str1 = str1.toUpperCase(Locale.ROOT);
      Intrinsics.checkNotNullExpressionValue(str1, "toUpperCase(...)");
      BleTool bleTool2 = BleTool.INSTANCE;
      String str2 = str1.substring(4, 8);
      Intrinsics.checkNotNullExpressionValue(str2, "substring(...)");
      str2 = bleTool2.getRealData(ExtensionsKt.toBigEndian(str2));
      BleTool bleTool3 = BleTool.INSTANCE;
      String str3 = str1.substring(8, 12);
      Intrinsics.checkNotNullExpressionValue(str3, "substring(...)");
      float f2 = Float.parseFloat(bleTool3.getRealData(ExtensionsKt.toBigEndian(str3)));
      BleTool bleTool1 = BleTool.INSTANCE;
      str1 = str1.substring(12, 16);
      Intrinsics.checkNotNullExpressionValue(str1, "substring(...)");
      float f1 = Float.parseFloat(bleTool1.getRealData(ExtensionsKt.toBigEndian(str1)));
      float f3 = param1Detail6300Activity.oldDataTime;
      boolean bool2 = true;
      if (f1 < f3) {
        f1 += '￿';
        bool1 = true;
      } else {
        bool1 = false;
      } 
      if (f2 < param1Detail6300Activity.oldNumOfTurns) {
        f2 += '￿';
      } else {
        bool2 = false;
      } 
      f3 = (f2 - param1Detail6300Activity.oldNumOfTurns) / (f1 - param1Detail6300Activity.oldDataTime);
      (Detail6300Activity.access$getBinding(param1Detail6300Activity)).tvPower.setText(str2 + " w");
      TextView textView = (Detail6300Activity.access$getBinding(param1Detail6300Activity)).tvRpm;
      int i = (int)(f3 * 'Ѐ' * 60);
      textView.setText(i + " rpm");
      f3 = f1;
      if (bool1)
        f3 = f1 - '￿'; 
      f1 = f2;
      if (bool2)
        f1 = f2 - '￿'; 
      param1Detail6300Activity.oldNumOfTurns = f1;
      param1Detail6300Activity.oldDataTime = f3;
    }
    
    private static final void onNotifySuccess$lambda$0(Detail6300Activity param1Detail6300Activity) {
      param1Detail6300Activity.notifyNordic();
    }
    
    public void onCharacteristicChanged(byte[] param1ArrayOfbyte) {
      Detail6300Activity detail6300Activity = Detail6300Activity.this;
      detail6300Activity.runOnUiThread(new Detail6300Activity$openPowerNotify$1$$ExternalSyntheticLambda1(param1ArrayOfbyte, detail6300Activity));
    }
    
    public void onNotifyFailure(BleException param1BleException) {}
    
    public void onNotifySuccess() {
      WaitDialog.dismiss();
      LogUtils.eTag("onSuccess", new Object[] { "notify success" });
      ThreadUtils.runOnUiThreadDelayed(new Detail6300Activity$openPowerNotify$1$$ExternalSyntheticLambda0(Detail6300Activity.this), 100L);
    }
  }
  
  @Metadata(d1 = {"\000\037\n\000\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\022\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\0020\001J\022\020\002\032\0020\0032\b\020\004\032\004\030\0010\005H\026J\022\020\006\032\0020\0032\b\020\007\032\004\030\0010\bH\026¨\006\t"}, d2 = {"com/ltwoo/estep/module/device/detail_6300/Detail6300Activity$readAndNotifyBattery$1", "Lcom/clj/fastble/callback/BleReadCallback;", "onReadSuccess", "", "data", "", "onReadFailure", "exception", "Lcom/clj/fastble/exception/BleException;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class Detail6300Activity$readAndNotifyBattery$1 extends BleReadCallback {
    final Detail6300Activity this$0;
    
    public void onReadFailure(BleException param1BleException) {}
    
    public void onReadSuccess(byte[] param1ArrayOfbyte) {
      WaitDialog.dismiss();
      String str = ByteTransformUtil.bytesToHex(param1ArrayOfbyte);
      Intrinsics.checkNotNullExpressionValue(str, "bytesToHex(...)");
      str = str.toUpperCase(Locale.ROOT);
      Intrinsics.checkNotNullExpressionValue(str, "toUpperCase(...)");
      Detail6300Activity.this.getBatteryObserve().postValue(Integer.valueOf(Integer.parseInt(str, CharsKt.checkRadix(16))));
      BleManager.getInstance().notify(BleTool.INSTANCE.getMBleDevice(), BleDefinedUUIDs.Service.BATTERY.toString(), BleDefinedUUIDs.Characteristic.BATTERY.toString(), new Detail6300Activity$readAndNotifyBattery$1$onReadSuccess$1());
    }
    
    @Metadata(d1 = {"\000!\n\000\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\002\b\002\n\002\020\022\n\000*\001\000\b\n\030\0002\0020\001J\b\020\002\032\0020\003H\026J\022\020\004\032\0020\0032\b\020\005\032\004\030\0010\006H\026J\022\020\007\032\0020\0032\b\020\b\032\004\030\0010\tH\027¨\006\n"}, d2 = {"com/ltwoo/estep/module/device/detail_6300/Detail6300Activity$readAndNotifyBattery$1$onReadSuccess$1", "Lcom/clj/fastble/callback/BleNotifyCallback;", "onNotifySuccess", "", "onNotifyFailure", "exception", "Lcom/clj/fastble/exception/BleException;", "onCharacteristicChanged", "data", "", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
    public static final class Detail6300Activity$readAndNotifyBattery$1$onReadSuccess$1 extends BleNotifyCallback {
      final Detail6300Activity this$0;
      
      private static final void onCharacteristicChanged$lambda$0(byte[] param1ArrayOfbyte, Detail6300Activity param1Detail6300Activity) {
        LogUtils.eTag("onSuccessChar", new Object[] { ByteTransformUtil.bytesToHex(param1ArrayOfbyte) });
        String str = ByteTransformUtil.bytesToHex(param1ArrayOfbyte);
        Intrinsics.checkNotNullExpressionValue(str, "bytesToHex(...)");
        str = str.toUpperCase(Locale.ROOT);
        Intrinsics.checkNotNullExpressionValue(str, "toUpperCase(...)");
        param1Detail6300Activity.getBatteryObserve().postValue(Integer.valueOf(Integer.parseInt(str, CharsKt.checkRadix(16))));
      }
      
      public void onCharacteristicChanged(byte[] param1ArrayOfbyte) {
        Detail6300Activity detail6300Activity = Detail6300Activity.this;
        detail6300Activity.runOnUiThread(new Detail6300Activity$readAndNotifyBattery$1$onReadSuccess$1$$ExternalSyntheticLambda0(param1ArrayOfbyte, detail6300Activity));
      }
      
      public void onNotifyFailure(BleException param1BleException) {}
      
      public void onNotifySuccess() {
        LogUtils.eTag("onSuccess", new Object[] { "notify success" });
      }
    }
  }
  
  @Metadata(d1 = {"\000!\n\000\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\002\b\002\n\002\020\022\n\000*\001\000\b\n\030\0002\0020\001J\b\020\002\032\0020\003H\026J\022\020\004\032\0020\0032\b\020\005\032\004\030\0010\006H\026J\022\020\007\032\0020\0032\b\020\b\032\004\030\0010\tH\027¨\006\n"}, d2 = {"com/ltwoo/estep/module/device/detail_6300/Detail6300Activity$readAndNotifyBattery$1$onReadSuccess$1", "Lcom/clj/fastble/callback/BleNotifyCallback;", "onNotifySuccess", "", "onNotifyFailure", "exception", "Lcom/clj/fastble/exception/BleException;", "onCharacteristicChanged", "data", "", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class Detail6300Activity$readAndNotifyBattery$1$onReadSuccess$1 extends BleNotifyCallback {
    final Detail6300Activity this$0;
    
    private static final void onCharacteristicChanged$lambda$0(byte[] param1ArrayOfbyte, Detail6300Activity param1Detail6300Activity) {
      LogUtils.eTag("onSuccessChar", new Object[] { ByteTransformUtil.bytesToHex(param1ArrayOfbyte) });
      String str = ByteTransformUtil.bytesToHex(param1ArrayOfbyte);
      Intrinsics.checkNotNullExpressionValue(str, "bytesToHex(...)");
      str = str.toUpperCase(Locale.ROOT);
      Intrinsics.checkNotNullExpressionValue(str, "toUpperCase(...)");
      param1Detail6300Activity.getBatteryObserve().postValue(Integer.valueOf(Integer.parseInt(str, CharsKt.checkRadix(16))));
    }
    
    public void onCharacteristicChanged(byte[] param1ArrayOfbyte) {
      Detail6300Activity detail6300Activity = Detail6300Activity.this;
      detail6300Activity.runOnUiThread(new Detail6300Activity$readAndNotifyBattery$1$onReadSuccess$1$$ExternalSyntheticLambda0(param1ArrayOfbyte, detail6300Activity));
    }
    
    public void onNotifyFailure(BleException param1BleException) {}
    
    public void onNotifySuccess() {
      LogUtils.eTag("onSuccess", new Object[] { "notify success" });
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\module\device\detail_6300\Detail6300Activity.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */