package com.ltwoo.estep.module.device.detail_2606;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.os.Environment;
import android.view.View;
import android.view.animation.Animation;
import android.view.animation.AnimationUtils;
import android.widget.TextView;
import androidx.fragment.app.Fragment;
import androidx.fragment.app.FragmentManager;
import androidx.fragment.app.FragmentStatePagerAdapter;
import androidx.viewbinding.ViewBinding;
import com.angcyo.tablayout.DslTabLayout;
import com.blankj.utilcode.util.ActivityUtils;
import com.blankj.utilcode.util.ClickUtils;
import com.blankj.utilcode.util.LogUtils;
import com.blankj.utilcode.util.PathUtils;
import com.blankj.utilcode.util.ThreadUtils;
import com.clj.fastble.BleManager;
import com.clj.fastble.callback.BleNotifyCallback;
import com.clj.fastble.exception.BleException;
import com.kongzue.dialogx.dialogs.WaitDialog;
import com.ltwoo.estep.R;
import com.ltwoo.estep.base.BaseBindingActivity;
import com.ltwoo.estep.base.BaseBindingFragment;
import com.ltwoo.estep.ble.BleAnswerEvent;
import com.ltwoo.estep.ble.BleDefinedUUIDs;
import com.ltwoo.estep.ble.BleTool;
import com.ltwoo.estep.ble.ByteTransformUtil;
import com.ltwoo.estep.ble.Command_2601;
import com.ltwoo.estep.ble.InstructChar;
import com.ltwoo.estep.databinding.Act2601DeviceDetailBinding;
import com.ltwoo.estep.module.device.detail_2601.event.SetGearEvent;
import com.ltwoo.estep.module.device.find_device.FindDeviceActivity;
import com.ltwoo.estep.utils.ExtensionsKt;
import java.util.Arrays;
import java.util.List;
import java.util.Locale;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;
import org.greenrobot.eventbus.EventBus;
import org.greenrobot.eventbus.Subscribe;
import org.greenrobot.eventbus.ThreadMode;
import pub.devrel.easypermissions.EasyPermissions;

@Metadata(d1 = {"\000F\n\002\030\002\n\002\030\002\n\002\030\002\n\002\b\003\n\002\020\016\n\002\b\006\n\002\020\b\n\000\n\002\020\013\n\002\b\004\n\002\020\021\n\002\b\005\n\002\020\002\n\002\b\003\n\002\020 \n\002\b\004\n\002\030\002\n\002\b\006\030\0002\b\022\004\022\0020\0020\001B\007¢\006\004\b\003\020\004J\b\020\030\032\0020\017H\002J\b\020\031\032\0020\032H\002J\036\020\033\032\0020\0322\006\020\034\032\0020\r2\f\020\035\032\b\022\004\022\0020\0060\036H\026J\b\020\037\032\0020\032H\002J\b\020 \032\0020\032H\002J\020\020!\032\0020\0322\006\020\"\032\0020#H\007J\b\020$\032\0020\032H\027J\b\020%\032\0020\032H\026J\b\020&\032\0020\032H\026J\b\020'\032\0020\032H\024J\b\020(\032\0020\032H\026R\032\020\005\032\0020\006X\016¢\006\016\n\000\032\004\b\007\020\b\"\004\b\t\020\nR\016\020\013\032\0020\006X\016¢\006\002\n\000R\016\020\f\032\0020\rX\016¢\006\002\n\000R\016\020\016\032\0020\017X\016¢\006\002\n\000R\016\020\020\032\0020\006X\016¢\006\002\n\000R\016\020\021\032\0020\017X\016¢\006\002\n\000R\016\020\022\032\0020\rX\016¢\006\002\n\000R\031\020\023\032\b\022\004\022\0020\0060\024¢\006\n\n\002\020\027\032\004\b\025\020\026¨\006)"}, d2 = {"Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;", "Lcom/ltwoo/estep/base/BaseBindingActivity;", "Lcom/ltwoo/estep/databinding/Act2601DeviceDetailBinding;", "<init>", "()V", "titleStr", "", "getTitleStr", "()Ljava/lang/String;", "setTitleStr", "(Ljava/lang/String;)V", "dbcId", "bikeGear", "", "needBinding", "", "dmId", "isBack", "currentGear", "PERMISSION", "", "getPERMISSION", "()[Ljava/lang/String;", "[Ljava/lang/String;", "hasPermission", "checkPermission", "", "onPermissionsDenied", "requestCode", "perms", "", "setLog", "android11CheckExternalStorageManager", "onGetMessage", "event", "Lcom/ltwoo/estep/module/device/detail_2601/event/SetGearEvent;", "initData", "initView", "initListener", "onDestroy", "finish", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
public final class Detail2606Activity extends BaseBindingActivity<Act2601DeviceDetailBinding> {
  private final String[] PERMISSION = new String[] { "android.permission.WRITE_EXTERNAL_STORAGE" };
  
  private int bikeGear;
  
  private int currentGear = 1;
  
  private String dbcId = "";
  
  private String dmId = "";
  
  private boolean isBack = true;
  
  private boolean needBinding;
  
  private String titleStr = "";
  
  private final void android11CheckExternalStorageManager() {
    if (ExtensionsKt.isAndroid11()) {
      if (Environment.isExternalStorageManager())
        setLog(); 
    } else {
      setLog();
    } 
  }
  
  private final void checkPermission() {
    Activity activity = (Activity)this;
    String str = getString(R.string.requires_the_following_permissions);
    String[] arrayOfString = this.PERMISSION;
    EasyPermissions.requestPermissions(activity, str, 0, Arrays.<String>copyOf(arrayOfString, arrayOfString.length));
  }
  
  private final boolean hasPermission() {
    Context context = (Context)this;
    String[] arrayOfString = this.PERMISSION;
    return EasyPermissions.hasPermissions(context, Arrays.<String>copyOf(arrayOfString, arrayOfString.length));
  }
  
  private static final Unit initListener$lambda$0(Detail2606Activity paramDetail2606Activity, int paramInt1, int paramInt2, boolean paramBoolean1, boolean paramBoolean2) {
    if (paramInt1 != -1) {
      if (paramInt2 != 0) {
        if (paramInt2 == 1)
          paramDetail2606Activity.isBack = false; 
      } else {
        paramDetail2606Activity.isBack = true;
      } 
      ((Act2601DeviceDetailBinding)paramDetail2606Activity.getBinding()).vpCtrl.setCurrentItem(paramInt2);
    } 
    return Unit.INSTANCE;
  }
  
  private static final void initListener$lambda$1(Detail2606Activity paramDetail2606Activity, View paramView) {
    Intent intent = (new Intent((Context)paramDetail2606Activity, DeviceManage2606Activity.class)).putExtra("dmId", paramDetail2606Activity.dmId).putExtra("dbcId", paramDetail2606Activity.dbcId).putExtra("bikeGear", paramDetail2606Activity.bikeGear).putExtra("currentGear", paramDetail2606Activity.currentGear);
    String str2 = paramDetail2606Activity.getIntent().getStringExtra("defaultGear");
    String str1 = str2;
    if (str2 == null)
      str1 = ""; 
    paramDetail2606Activity.startActivity(intent.putExtra("defaultGear", str1).putExtra("version", ((Act2601DeviceDetailBinding)paramDetail2606Activity.getBinding()).deviceVersion.getText().toString()));
  }
  
  private static final void initListener$lambda$2(Detail2606Activity paramDetail2606Activity, View paramView) {
    paramDetail2606Activity.finish();
  }
  
  private final void setLog() {
    LogUtils.getConfig().setDir(PathUtils.getExternalStoragePath()).setBorderSwitch(false).setLogHeadSwitch(false).setLog2FileSwitch(true).setSaveDays(3).setConsoleFilter(6);
  }
  
  public void finish() {
    if (WaitDialog.getInstance().isShow())
      WaitDialog.dismiss(); 
    if (ActivityUtils.isActivityExistsInStack(FindDeviceActivity.class))
      ActivityUtils.finishActivity(FindDeviceActivity.class); 
    BleManager.getInstance().clearCharacterCallback(BleTool.INSTANCE.getMBleDevice());
    if (BleManager.getInstance().isConnected(BleTool.INSTANCE.getMBleDevice()))
      BleManager.getInstance().disconnect(BleTool.INSTANCE.getMBleDevice()); 
    BleTool.INSTANCE.reset();
    super.finish();
  }
  
  public final String[] getPERMISSION() {
    return this.PERMISSION;
  }
  
  public final String getTitleStr() {
    return this.titleStr;
  }
  
  public void initData() {
    // Byte code:
    //   0: invokestatic getEnvironment : ()Lcom/ltwoo/estep/AppConfig$EnvironmentEnum;
    //   3: getstatic com/ltwoo/estep/AppConfig$EnvironmentEnum.DEBUG : Lcom/ltwoo/estep/AppConfig$EnvironmentEnum;
    //   6: if_acmpne -> 27
    //   9: aload_0
    //   10: invokespecial hasPermission : ()Z
    //   13: ifne -> 23
    //   16: aload_0
    //   17: invokespecial checkPermission : ()V
    //   20: goto -> 27
    //   23: aload_0
    //   24: invokespecial android11CheckExternalStorageManager : ()V
    //   27: getstatic com/ltwoo/estep/ble/BleTool.INSTANCE : Lcom/ltwoo/estep/ble/BleTool;
    //   30: invokevirtual getMBleDevice : ()Lcom/clj/fastble/data/BleDevice;
    //   33: astore_1
    //   34: aload_1
    //   35: ifnull -> 49
    //   38: aload_1
    //   39: invokevirtual getName : ()Ljava/lang/String;
    //   42: astore_2
    //   43: aload_2
    //   44: astore_1
    //   45: aload_2
    //   46: ifnonnull -> 53
    //   49: ldc_w '000000'
    //   52: astore_1
    //   53: aload_0
    //   54: aload_1
    //   55: putfield titleStr : Ljava/lang/String;
    //   58: aload_0
    //   59: invokevirtual getBinding : ()Landroidx/viewbinding/ViewBinding;
    //   62: checkcast com/ltwoo/estep/databinding/Act2601DeviceDetailBinding
    //   65: getfield include : Lcom/ltwoo/estep/databinding/TopBarBinding;
    //   68: getfield tvTitle : Landroid/widget/TextView;
    //   71: astore_1
    //   72: aload_0
    //   73: getstatic com/ltwoo/estep/R$string.device_detail_title : I
    //   76: invokevirtual getString : (I)Ljava/lang/String;
    //   79: astore_2
    //   80: aload_0
    //   81: getfield titleStr : Ljava/lang/String;
    //   84: astore_3
    //   85: aload_3
    //   86: aload_3
    //   87: invokevirtual length : ()I
    //   90: bipush #6
    //   92: isub
    //   93: aload_0
    //   94: getfield titleStr : Ljava/lang/String;
    //   97: invokevirtual length : ()I
    //   100: invokevirtual substring : (II)Ljava/lang/String;
    //   103: astore_3
    //   104: aload_3
    //   105: ldc_w 'substring(...)'
    //   108: invokestatic checkNotNullExpressionValue : (Ljava/lang/Object;Ljava/lang/String;)V
    //   111: aload_1
    //   112: new java/lang/StringBuilder
    //   115: dup
    //   116: invokespecial <init> : ()V
    //   119: aload_2
    //   120: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   123: ldc_w '-'
    //   126: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   129: aload_3
    //   130: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   133: invokevirtual toString : ()Ljava/lang/String;
    //   136: checkcast java/lang/CharSequence
    //   139: invokevirtual setText : (Ljava/lang/CharSequence;)V
    //   142: aload_0
    //   143: invokevirtual getBinding : ()Landroidx/viewbinding/ViewBinding;
    //   146: checkcast com/ltwoo/estep/databinding/Act2601DeviceDetailBinding
    //   149: getfield deviceName : Landroid/widget/TextView;
    //   152: astore_2
    //   153: aload_0
    //   154: invokevirtual getIntent : ()Landroid/content/Intent;
    //   157: ldc_w 'model'
    //   160: invokevirtual getStringExtra : (Ljava/lang/String;)Ljava/lang/String;
    //   163: astore_1
    //   164: aload_1
    //   165: ifnull -> 171
    //   168: goto -> 175
    //   171: ldc_w 'ES-E6002'
    //   174: astore_1
    //   175: aload_2
    //   176: aload_1
    //   177: checkcast java/lang/CharSequence
    //   180: invokevirtual setText : (Ljava/lang/CharSequence;)V
    //   183: aload_0
    //   184: invokevirtual getIntent : ()Landroid/content/Intent;
    //   187: ldc 'dbcId'
    //   189: invokevirtual getStringExtra : (Ljava/lang/String;)Ljava/lang/String;
    //   192: astore_3
    //   193: ldc_w '0'
    //   196: astore_2
    //   197: aload_3
    //   198: astore_1
    //   199: aload_3
    //   200: ifnonnull -> 207
    //   203: ldc_w '0'
    //   206: astore_1
    //   207: aload_0
    //   208: aload_1
    //   209: putfield dbcId : Ljava/lang/String;
    //   212: aload_0
    //   213: invokevirtual getIntent : ()Landroid/content/Intent;
    //   216: ldc 'dmId'
    //   218: invokevirtual getStringExtra : (Ljava/lang/String;)Ljava/lang/String;
    //   221: astore_1
    //   222: aload_1
    //   223: ifnonnull -> 231
    //   226: aload_2
    //   227: astore_1
    //   228: goto -> 231
    //   231: aload_0
    //   232: aload_1
    //   233: putfield dmId : Ljava/lang/String;
    //   236: aload_0
    //   237: aload_0
    //   238: invokevirtual getIntent : ()Landroid/content/Intent;
    //   241: ldc_w 'needBinding'
    //   244: iconst_0
    //   245: invokevirtual getBooleanExtra : (Ljava/lang/String;Z)Z
    //   248: putfield needBinding : Z
    //   251: aload_0
    //   252: aload_0
    //   253: invokevirtual getIntent : ()Landroid/content/Intent;
    //   256: ldc 'bikeGear'
    //   258: iconst_0
    //   259: invokevirtual getIntExtra : (Ljava/lang/String;I)I
    //   262: putfield bikeGear : I
    //   265: new com/ltwoo/estep/module/device/detail_2606/RearDerailleur2606Fragment
    //   268: dup
    //   269: invokespecial <init> : ()V
    //   272: astore_3
    //   273: new android/os/Bundle
    //   276: dup
    //   277: invokespecial <init> : ()V
    //   280: astore #4
    //   282: aload #4
    //   284: ldc 'bikeGear'
    //   286: aload_0
    //   287: getfield bikeGear : I
    //   290: invokevirtual putInt : (Ljava/lang/String;I)V
    //   293: aload #4
    //   295: ldc 'dbcId'
    //   297: aload_0
    //   298: getfield dbcId : Ljava/lang/String;
    //   301: invokevirtual putString : (Ljava/lang/String;Ljava/lang/String;)V
    //   304: aload_0
    //   305: invokevirtual getIntent : ()Landroid/content/Intent;
    //   308: ldc 'defaultGear'
    //   310: invokevirtual getStringExtra : (Ljava/lang/String;)Ljava/lang/String;
    //   313: astore_2
    //   314: aload_2
    //   315: astore_1
    //   316: aload_2
    //   317: ifnonnull -> 323
    //   320: ldc ''
    //   322: astore_1
    //   323: aload #4
    //   325: ldc 'defaultGear'
    //   327: aload_1
    //   328: invokevirtual putString : (Ljava/lang/String;Ljava/lang/String;)V
    //   331: aload #4
    //   333: ldc_w 'needBinding'
    //   336: aload_0
    //   337: getfield needBinding : Z
    //   340: invokevirtual putBoolean : (Ljava/lang/String;Z)V
    //   343: aload #4
    //   345: ldc 'dmId'
    //   347: aload_0
    //   348: getfield dmId : Ljava/lang/String;
    //   351: invokevirtual putString : (Ljava/lang/String;Ljava/lang/String;)V
    //   354: aload_3
    //   355: aload #4
    //   357: invokevirtual setArguments : (Landroid/os/Bundle;)V
    //   360: iconst_2
    //   361: anewarray com/ltwoo/estep/base/BaseBindingFragment
    //   364: dup
    //   365: iconst_0
    //   366: aload_3
    //   367: aastore
    //   368: dup
    //   369: iconst_1
    //   370: new com/ltwoo/estep/module/device/detail_2606/Shifter2606Fragment
    //   373: dup
    //   374: invokespecial <init> : ()V
    //   377: aastore
    //   378: invokestatic listOf : ([Ljava/lang/Object;)Ljava/util/List;
    //   381: astore_3
    //   382: getstatic com/angcyo/tablayout/delegate/ViewPager1Delegate.Companion : Lcom/angcyo/tablayout/delegate/ViewPager1Delegate$Companion;
    //   385: astore_1
    //   386: aload_0
    //   387: invokevirtual getBinding : ()Landroidx/viewbinding/ViewBinding;
    //   390: checkcast com/ltwoo/estep/databinding/Act2601DeviceDetailBinding
    //   393: getfield vpCtrl : Lcom/ltwoo/estep/view/ViewPagerForScrollView;
    //   396: astore_2
    //   397: aload_2
    //   398: ldc_w 'vpCtrl'
    //   401: invokestatic checkNotNullExpressionValue : (Ljava/lang/Object;Ljava/lang/String;)V
    //   404: aload_1
    //   405: aload_2
    //   406: checkcast androidx/viewpager/widget/ViewPager
    //   409: aload_0
    //   410: invokevirtual getBinding : ()Landroidx/viewbinding/ViewBinding;
    //   413: checkcast com/ltwoo/estep/databinding/Act2601DeviceDetailBinding
    //   416: getfield dslTabLayout : Lcom/angcyo/tablayout/DslTabLayout;
    //   419: aconst_null
    //   420: iconst_4
    //   421: aconst_null
    //   422: invokestatic install$default : (Lcom/angcyo/tablayout/delegate/ViewPager1Delegate$Companion;Landroidx/viewpager/widget/ViewPager;Lcom/angcyo/tablayout/DslTabLayout;Ljava/lang/Boolean;ILjava/lang/Object;)Lcom/angcyo/tablayout/delegate/ViewPager1Delegate;
    //   425: pop
    //   426: aload_0
    //   427: invokevirtual getBinding : ()Landroidx/viewbinding/ViewBinding;
    //   430: checkcast com/ltwoo/estep/databinding/Act2601DeviceDetailBinding
    //   433: getfield vpCtrl : Lcom/ltwoo/estep/view/ViewPagerForScrollView;
    //   436: new com/ltwoo/estep/module/device/detail_2606/Detail2606Activity$initData$1
    //   439: dup
    //   440: aload_3
    //   441: aload_0
    //   442: invokevirtual getSupportFragmentManager : ()Landroidx/fragment/app/FragmentManager;
    //   445: invokespecial <init> : (Ljava/util/List;Landroidx/fragment/app/FragmentManager;)V
    //   448: checkcast androidx/viewpager/widget/PagerAdapter
    //   451: invokevirtual setAdapter : (Landroidx/viewpager/widget/PagerAdapter;)V
    //   454: return
  }
  
  public void initListener() {
    DslTabLayout dslTabLayout = ((Act2601DeviceDetailBinding)getBinding()).dslTabLayout;
    if (dslTabLayout != null)
      DslTabLayout.observeIndexChange$default(dslTabLayout, null, new Detail2606Activity$$ExternalSyntheticLambda0(this), 1, null); 
    ClickUtils.applySingleDebouncing((View)((Act2601DeviceDetailBinding)getBinding()).ivManage, 1000L, new Detail2606Activity$$ExternalSyntheticLambda1(this));
    ((Act2601DeviceDetailBinding)getBinding()).include.ivBack.setOnClickListener(new Detail2606Activity$$ExternalSyntheticLambda2(this));
  }
  
  public void initView() {
    EventBus.getDefault().register(this);
    WaitDialog.show(getString(R.string.loading));
    BleManager.getInstance().notify(BleTool.INSTANCE.getMBleDevice(), BleDefinedUUIDs.Service.NORDIC_UART.toString(), BleDefinedUUIDs.Characteristic.TX_CHARACTERISTIC.toString(), new Detail2606Activity$initView$1());
  }
  
  protected void onDestroy() {
    EventBus.getDefault().unregister(this);
    BleManager.getInstance().destroy();
    super.onDestroy();
  }
  
  @Subscribe(threadMode = ThreadMode.MAIN)
  public final void onGetMessage(SetGearEvent paramSetGearEvent) {
    Intrinsics.checkNotNullParameter(paramSetGearEvent, "event");
    this.bikeGear = paramSetGearEvent.gear;
  }
  
  public void onPermissionsDenied(int paramInt, List<String> paramList) {
    Intrinsics.checkNotNullParameter(paramList, "perms");
  }
  
  public final void setTitleStr(String paramString) {
    Intrinsics.checkNotNullParameter(paramString, "<set-?>");
    this.titleStr = paramString;
  }
  
  @Metadata(d1 = {"\000\031\n\000\n\002\030\002\n\000\n\002\030\002\n\000\n\002\020\b\n\002\b\002*\001\000\b\n\030\0002\0020\001J\020\020\002\032\0020\0032\006\020\004\032\0020\005H\026J\b\020\006\032\0020\005H\026¨\006\007"}, d2 = {"com/ltwoo/estep/module/device/detail_2606/Detail2606Activity$initData$1", "Landroidx/fragment/app/FragmentStatePagerAdapter;", "getItem", "Landroidx/fragment/app/Fragment;", "position", "", "getCount", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class Detail2606Activity$initData$1 extends FragmentStatePagerAdapter {
    final List<BaseBindingFragment<? extends ViewBinding>> $fragmentList;
    
    Detail2606Activity$initData$1(List<? extends BaseBindingFragment<? extends ViewBinding>> param1List, FragmentManager param1FragmentManager) {
      super(param1FragmentManager);
    }
    
    public int getCount() {
      return this.$fragmentList.size();
    }
    
    public Fragment getItem(int param1Int) {
      return (Fragment)this.$fragmentList.get(param1Int);
    }
  }
  
  @Metadata(d1 = {"\000!\n\000\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\002\b\002\n\002\020\022\n\000*\001\000\b\n\030\0002\0020\001J\b\020\002\032\0020\003H\026J\022\020\004\032\0020\0032\b\020\005\032\004\030\0010\006H\026J\022\020\007\032\0020\0032\b\020\b\032\004\030\0010\tH\027¨\006\n"}, d2 = {"com/ltwoo/estep/module/device/detail_2606/Detail2606Activity$initView$1", "Lcom/clj/fastble/callback/BleNotifyCallback;", "onNotifySuccess", "", "onNotifyFailure", "exception", "Lcom/clj/fastble/exception/BleException;", "onCharacteristicChanged", "data", "", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class Detail2606Activity$initView$1 extends BleNotifyCallback {
    final Detail2606Activity this$0;
    
    private static final void onCharacteristicChanged$lambda$4(byte[] param1ArrayOfbyte, Detail2606Activity param1Detail2606Activity) {
      BleTool bleTool;
      String str2;
      LogUtils.eTag("onSuccessChar", new Object[] { ByteTransformUtil.bytesToHex(param1ArrayOfbyte) });
      String str1 = ByteTransformUtil.bytesToHex(param1ArrayOfbyte);
      Intrinsics.checkNotNullExpressionValue(str1, "bytesToHex(...)");
      str1 = str1.toUpperCase(Locale.ROOT);
      Intrinsics.checkNotNullExpressionValue(str1, "toUpperCase(...)");
      String str3 = InstructChar.INSTANCE.getANSWER_FLAG();
      if (StringsKt.startsWith$default(str1, str3 + "464646464646424407", false, 2, null)) {
        str1 = str1.substring(str1.length() - 18, str1.length() - 16);
        Intrinsics.checkNotNullExpressionValue(str1, "substring(...)");
        if (Intrinsics.areEqual(str1, "00")) {
          bleTool = BleTool.INSTANCE;
          str3 = InstructChar.getSEND_HEAD();
          str2 = Command_2601.INSTANCE.getC_47560040BF();
          BleTool.sendInstruct$default(bleTool, str3 + str2, null, null, 6, null);
        } 
      } else {
        str3 = InstructChar.getANSWER_HEAD();
        if (StringsKt.startsWith$default((String)bleTool, str3 + "554201", false, 2, null)) {
          EventBus.getDefault().post(new BleAnswerEvent("notify", (String)bleTool));
        } else {
          String str;
          str3 = InstructChar.getANSWER_HEAD();
          if (StringsKt.startsWith$default((String)bleTool, str3 + "474202", false, 2, null)) {
            str = bleTool.substring(bleTool.length() - 6, bleTool.length() - 4);
            Intrinsics.checkNotNullExpressionValue(str, "substring(...)");
            int i = Integer.parseInt(str, 16);
            (Detail2606Activity.access$getBinding((Detail2606Activity)str2)).batteryTxt.setText(i + "%");
            if (i > 80) {
              (Detail2606Activity.access$getBinding((Detail2606Activity)str2)).ivBattery.setImageResource(R.drawable.ic_battery_100);
            } else if (61 <= i && i < 81) {
              (Detail2606Activity.access$getBinding((Detail2606Activity)str2)).ivBattery.setImageResource(R.drawable.ic_battery_75);
            } else if (31 <= i && i < 61) {
              (Detail2606Activity.access$getBinding((Detail2606Activity)str2)).ivBattery.setImageResource(R.drawable.ic_battery_50);
            } else if (5 <= i && i < 31) {
              (Detail2606Activity.access$getBinding((Detail2606Activity)str2)).ivBattery.setImageResource(R.drawable.ic_battery_30);
              Animation animation = AnimationUtils.loadAnimation((Context)str2, R.anim.big_to_small);
              Intrinsics.checkNotNullExpressionValue(animation, "loadAnimation(...)");
              (Detail2606Activity.access$getBinding((Detail2606Activity)str2)).ivBattery.startAnimation(animation);
            } else if (i >= 0 && i < 6) {
              (Detail2606Activity.access$getBinding((Detail2606Activity)str2)).ivBattery.setImageResource(R.drawable.ic_battery_25);
              Animation animation = AnimationUtils.loadAnimation((Context)str2, R.anim.big_to_small);
              Intrinsics.checkNotNullExpressionValue(animation, "loadAnimation(...)");
              (Detail2606Activity.access$getBinding((Detail2606Activity)str2)).ivBattery.startAnimation(animation);
            } 
            BleTool bleTool1 = BleTool.INSTANCE;
            str = InstructChar.getSEND_HEAD();
            str2 = Command_2601.INSTANCE.getC_474F0040BF();
            BleTool.sendInstruct$default(bleTool1, str + str2, null, null, 6, null);
            ThreadUtils.runOnUiThreadDelayed(new Detail2606Activity$initView$1$$ExternalSyntheticLambda3(), 200L);
          } else {
            str3 = InstructChar.getANSWER_HEAD();
            if (StringsKt.startsWith$default(str, str3 + "475406", false, 2, null)) {
              str3 = str.substring(str.length() - 16, str.length() - 14);
              Intrinsics.checkNotNullExpressionValue(str3, "substring(...)");
              if (((Detail2606Activity)str2).bikeGear == 0)
                ((Detail2606Activity)str2).bikeGear = Integer.parseInt(str3, 16); 
              EventBus.getDefault().post(new BleAnswerEvent("notify", str));
            } else {
              str3 = InstructChar.getANSWER_HEAD();
              if (StringsKt.startsWith$default(str, str3 + "474C07", false, 2, null)) {
                EventBus.getDefault().post(new BleAnswerEvent("notify", str));
              } else {
                str3 = InstructChar.getANSWER_HEAD();
                if (StringsKt.startsWith$default(str, str3 + "4B4507", false, 2, null)) {
                  str3 = str.substring(str.length() - 16, str.length() - 14);
                  Intrinsics.checkNotNullExpressionValue(str3, "substring(...)");
                  ((Detail2606Activity)str2).currentGear = ((Detail2606Activity)str2).bikeGear - Integer.parseInt(str3, 16);
                  EventBus.getDefault().post(new BleAnswerEvent("notify", str));
                } else {
                  TextView textView;
                  str3 = InstructChar.getANSWER_HEAD();
                  str3 = InstructChar.getANSWER_HEAD();
                  if (StringsKt.startsWith$default(str, str3 + "4B5507", false, 2, null) || StringsKt.startsWith$default(str, str3 + "4B4407", false, 2, null)) {
                    BleTool bleTool1 = BleTool.INSTANCE;
                    int i = ((Detail2606Activity)str2).bikeGear;
                    str3 = str.substring(str.length() - 16, str.length() - 14);
                    Intrinsics.checkNotNullExpressionValue(str3, "substring(...)");
                    ((Detail2606Activity)str2).currentGear = bleTool1.changeHardwareGear2ShowGear(i, Integer.parseInt(str3, 16));
                    EventBus.getDefault().post(new BleAnswerEvent("notify", str));
                    return;
                  } 
                  str3 = InstructChar.getANSWER_HEAD();
                  if (StringsKt.startsWith$default(str, str3 + "475606", false, 2, null)) {
                    String str4 = str.substring(str.length() - 12, str.length() - 10);
                    Intrinsics.checkNotNullExpressionValue(str4, "substring(...)");
                    String str5 = str.substring(str.length() - 14, str.length() - 12);
                    Intrinsics.checkNotNullExpressionValue(str5, "substring(...)");
                    str3 = str.substring(str.length() - 16, str.length() - 14);
                    Intrinsics.checkNotNullExpressionValue(str3, "substring(...)");
                    textView = (Detail2606Activity.access$getBinding((Detail2606Activity)str2)).deviceVersion;
                    int j = Integer.parseInt(str3);
                    int i = Integer.parseInt(str5);
                    int k = Integer.parseInt(str4);
                    textView.setText("v" + j + "." + i + "." + k);
                    EventBus.getDefault().post(new BleAnswerEvent("notify", str));
                  } else {
                    str3 = InstructChar.getANSWER_HEAD();
                    if (StringsKt.startsWith$default(str, str3 + "474B01", false, 2, null)) {
                      EventBus.getDefault().post(new BleAnswerEvent("notify", str));
                    } else {
                      str3 = InstructChar.getANSWER_HEAD();
                      if (StringsKt.startsWith$default(str, str3 + "534B04", false, 2, null)) {
                        EventBus.getDefault().post(new BleAnswerEvent("notify", str));
                      } else {
                        str3 = InstructChar.getANSWER_HEAD();
                        if (!StringsKt.startsWith$default(str, str3 + "535406", false, 2, null)) {
                          str3 = InstructChar.getANSWER_HEAD();
                          if (StringsKt.startsWith$default(str, str3 + "474707", false, 2, null)) {
                            EventBus.getDefault().post(new BleAnswerEvent("notify", str));
                          } else {
                            str3 = InstructChar.getANSWER_HEAD();
                            if (!StringsKt.startsWith$default(str, str3 + "4B4307", false, 2, null)) {
                              str3 = InstructChar.getANSWER_HEAD();
                              str3 = InstructChar.getANSWER_HEAD();
                              if (StringsKt.startsWith$default(str, str3 + "434607", false, 2, null) || StringsKt.startsWith$default(str, str3 + "434207", false, 2, null)) {
                                EventBus.getDefault().post(new BleAnswerEvent("notify", str));
                                return;
                              } 
                              str3 = InstructChar.getANSWER_HEAD();
                              if (StringsKt.startsWith$default(str, str3 + "4B5104", false, 2, null)) {
                                EventBus.getDefault().post(new BleAnswerEvent("notify", str));
                              } else {
                                str3 = InstructChar.getANSWER_HEAD();
                                if (StringsKt.startsWith$default(str, str3 + "4B5304", false, 2, null)) {
                                  EventBus.getDefault().post(new BleAnswerEvent("notify", str));
                                } else {
                                  str3 = InstructChar.getANSWER_HEAD();
                                  if (StringsKt.startsWith$default(str, str3 + "524404", false, 2, null)) {
                                    EventBus.getDefault().post(new BleAnswerEvent("notify", str));
                                  } else {
                                    str3 = InstructChar.getANSWER_HEAD();
                                    if (StringsKt.startsWith$default(str, str3 + "4751", false, 2, null)) {
                                      EventBus.getDefault().post(new BleAnswerEvent("notify", str));
                                    } else {
                                      str3 = InstructChar.getANSWER_HEAD();
                                      if (StringsKt.startsWith$default(str, str3 + "4354", false, 2, null)) {
                                        EventBus.getDefault().post(new BleAnswerEvent("notify", str));
                                      } else {
                                        str3 = InstructChar.getANSWER_HEAD();
                                        if (StringsKt.startsWith$default(str, str3 + "474F", false, 2, null)) {
                                          EventBus.getDefault().post(new BleAnswerEvent("notify", str));
                                        } else {
                                          str3 = InstructChar.getANSWER_HEAD();
                                          if (StringsKt.startsWith$default(str, str3 + "5254", false, 2, null)) {
                                            str = str.substring(20, 22);
                                            Intrinsics.checkNotNullExpressionValue(str, "substring(...)");
                                            if (Intrinsics.areEqual(str, "00")) {
                                              WaitDialog.show(textView.getString(R.string.loading));
                                              ThreadUtils.runOnUiThreadDelayed(new Detail2606Activity$initView$1$$ExternalSyntheticLambda4(), 1000L);
                                            } 
                                          } 
                                        } 
                                      } 
                                    } 
                                  } 
                                } 
                              } 
                            } 
                          } 
                        } 
                      } 
                    } 
                  } 
                } 
              } 
            } 
          } 
        } 
      } 
    }
    
    private static final void onCharacteristicChanged$lambda$4$lambda$2() {
      BleTool bleTool = BleTool.INSTANCE;
      String str1 = InstructChar.getSEND_HEAD();
      String str2 = Command_2601.INSTANCE.getC_4B430040BF();
      BleTool.sendInstruct$default(bleTool, str1 + str2, null, null, 6, null);
    }
    
    private static final void onCharacteristicChanged$lambda$4$lambda$3() {
      BleTool bleTool = BleTool.INSTANCE;
      String str2 = InstructChar.getSEND_HEAD();
      String str1 = Command_2601.INSTANCE.getC_4B450040BF();
      BleTool.sendInstruct$default(bleTool, str2 + str1, null, null, 6, null);
    }
    
    private static final void onNotifySuccess$lambda$0() {
      BleTool bleTool = BleTool.INSTANCE;
      String str1 = InstructChar.INSTANCE.getSEND_FLAG();
      String str2 = Command_2601.INSTANCE.getC_4244();
      String str3 = InstructChar.INSTANCE.getCHAR_DEVICE_ID();
      BleTool.sendInstruct$default(bleTool, str1 + "464646464646" + str2 + str3 + "6D76", null, null, 6, null);
    }
    
    private static final void onNotifySuccess$lambda$1() {
      BleTool bleTool = BleTool.INSTANCE;
      String str1 = InstructChar.getSEND_HEAD();
      String str2 = Command_2601.INSTANCE.getC_47560040BF();
      BleTool.sendInstruct$default(bleTool, str1 + str2, null, null, 6, null);
    }
    
    public void onCharacteristicChanged(byte[] param1ArrayOfbyte) {
      Detail2606Activity detail2606Activity = Detail2606Activity.this;
      detail2606Activity.runOnUiThread(new Detail2606Activity$initView$1$$ExternalSyntheticLambda2(param1ArrayOfbyte, detail2606Activity));
    }
    
    public void onNotifyFailure(BleException param1BleException) {}
    
    public void onNotifySuccess() {
      LogUtils.eTag("onSuccess", new Object[] { "notify success" });
      if (Detail2606Activity.this.needBinding) {
        ThreadUtils.runOnUiThreadDelayed(new Detail2606Activity$initView$1$$ExternalSyntheticLambda0(), 100L);
      } else {
        ThreadUtils.runOnUiThreadDelayed(new Detail2606Activity$initView$1$$ExternalSyntheticLambda1(), 100L);
      } 
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\module\device\detail_2606\Detail2606Activity.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */