package com.ltwoo.estep.module.dfu;

import android.content.Context;
import android.content.Intent;
import android.view.View;
import android.widget.TextView;
import androidx.fragment.app.FragmentActivity;
import com.bumptech.glide.Glide;
import com.clj.fastble.BleManager;
import com.kongzue.dialogx.dialogs.CustomDialog;
import com.kongzue.dialogx.interfaces.OnBindView;
import com.ltwoo.estep.AppConfig;
import com.ltwoo.estep.R;
import com.ltwoo.estep.base.BaseBindingActivity;
import com.ltwoo.estep.ble.BleTool;
import com.ltwoo.estep.ble.DeviceType;
import com.ltwoo.estep.databinding.ActDeviceUpdateInfoBinding;
import com.ltwoo.estep.module.device.detail_2501.DeviceConfig2501;
import com.ltwoo.estep.module.device.detail_2501.manage.SearchShifterActivity;
import com.ltwoo.estep.utils.ExtensionsKt;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;

@Metadata(d1 = {"\000.\n\002\030\002\n\002\030\002\n\002\030\002\n\002\b\003\n\002\020\016\n\002\b\002\n\002\020\b\n\002\b\005\n\002\020\013\n\000\n\002\020\002\n\002\b\007\030\0002\b\022\004\022\0020\0020\001B\007¢\006\004\b\003\020\004J\b\020\020\032\0020\021H\026J\b\020\022\032\0020\021H\026J\b\020\023\032\0020\021H\026J\b\020\024\032\0020\021H\026J\b\020\025\032\0020\021H\002J\b\020\026\032\0020\021H\002J\b\020\027\032\0020\021H\002R\016\020\005\032\0020\006X\016¢\006\002\n\000R\016\020\007\032\0020\006X\016¢\006\002\n\000R\016\020\b\032\0020\tX\016¢\006\002\n\000R\016\020\n\032\0020\006X\016¢\006\002\n\000R\016\020\013\032\0020\006X\016¢\006\002\n\000R\016\020\f\032\0020\006X\016¢\006\002\n\000R\016\020\r\032\0020\tX\016¢\006\002\n\000R\016\020\016\032\0020\017X\016¢\006\002\n\000¨\006\030"}, d2 = {"Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity;", "Lcom/ltwoo/estep/base/BaseBindingActivity;", "Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;", "<init>", "()V", "updateContent", "", "downUrl", "updateType", "", "oldVersion", "newVersion", "childVersion", "upgradeCategory", "isFromHome", "", "initData", "", "initView", "initListener", "onBackPressed", "showShifterTipsDialog", "showRdUpdateTipsDialog", "gotoUpdateRD", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
public final class RDUpdateInfoActivity extends BaseBindingActivity<ActDeviceUpdateInfoBinding> {
  private String childVersion = "";
  
  private String downUrl = "";
  
  private boolean isFromHome;
  
  private String newVersion = "";
  
  private String oldVersion = "";
  
  private String updateContent = "";
  
  private int updateType;
  
  private int upgradeCategory;
  
  private final void gotoUpdateRD() {
    if (BleTool.INSTANCE.getDeviceType() == DeviceType.TYPE_2202) {
      startActivity((new Intent((Context)this, DFUAndOTAUpdatingActivity.class)).putExtra("downUrl", this.downUrl).putExtra("upgradeCategory", this.upgradeCategory));
    } else {
      startActivity((new Intent((Context)this, UpdatingActivity.class)).putExtra("downUrl", this.downUrl));
    } 
  }
  
  private static final void initListener$lambda$0(RDUpdateInfoActivity paramRDUpdateInfoActivity, View paramView) {
    if (paramRDUpdateInfoActivity.isFromHome)
      BleManager.getInstance().disconnectAllDevice(); 
    paramRDUpdateInfoActivity.finish();
  }
  
  private static final void initListener$lambda$1(RDUpdateInfoActivity paramRDUpdateInfoActivity, View paramView) {
    if (BleTool.INSTANCE.getDeviceType() == DeviceType.TYPE_2503) {
      int i = Integer.parseInt(StringsKt.replace$default(StringsKt.replace$default(paramRDUpdateInfoActivity.oldVersion, "v", "", false, 4, null), ".", "", false, 4, null));
      DeviceConfig2501.INSTANCE.setFirmware_version(String.valueOf(i));
      if (i <= 8) {
        if (AppConfig.getAppState() == AppConfig.AppStateEnum.ONLINE_LOGIN || AppConfig.getAppState() == AppConfig.AppStateEnum.ONLINE_NOT_LOGIN) {
          CustomDialog.build().setMaskColor(paramRDUpdateInfoActivity.getColor(R.color.dialogMaskColor)).setCustomView(new RDUpdateInfoActivity$initListener$2$1(R.layout.dialog_shifter_update)).show();
          return;
        } 
        ExtensionsKt.showMenuTipDialog$default((Context)paramRDUpdateInfoActivity, null, 1, null);
        return;
      } 
    } 
    paramRDUpdateInfoActivity.gotoUpdateRD();
  }
  
  private final void showRdUpdateTipsDialog() {
    CustomDialog.build().setMaskColor(getColor(R.color.dialogMaskColor)).setCustomView(new RDUpdateInfoActivity$showRdUpdateTipsDialog$1(R.layout.dialog_shifter_tip_2)).show();
  }
  
  private final void showShifterTipsDialog() {
    CustomDialog.build().setMaskColor(getColor(R.color.dialogMaskColor)).setCustomView(new RDUpdateInfoActivity$showShifterTipsDialog$1(R.layout.dialog_tip_2)).show();
  }
  
  public void initData() {
    ((ActDeviceUpdateInfoBinding)getBinding()).include4.tvTitle.setText(getString(R.string.update_device));
    this.updateType = getIntent().getIntExtra("updateType", 0);
    String str1 = getIntent().getStringExtra("updateContent");
    Intrinsics.checkNotNull(str1);
    this.updateContent = str1;
    str1 = getIntent().getStringExtra("downUrl");
    Intrinsics.checkNotNull(str1);
    this.downUrl = str1;
    str1 = getIntent().getStringExtra("oldVersion");
    Intrinsics.checkNotNull(str1);
    this.oldVersion = str1;
    str1 = getIntent().getStringExtra("newVersion");
    Intrinsics.checkNotNull(str1);
    this.newVersion = str1;
    this.isFromHome = getIntent().getBooleanExtra("isFromHome", false);
    String str2 = getIntent().getStringExtra("childVersion");
    str1 = str2;
    if (str2 == null)
      str1 = ""; 
    this.childVersion = str1;
    int i = getIntent().getIntExtra("upgradeCategory", 0);
    this.upgradeCategory = i;
    if (i == 2) {
      str1 = this.childVersion;
    } else {
      str1 = this.oldVersion;
    } 
    TextView textView = ((ActDeviceUpdateInfoBinding)getBinding()).tvOldVersion;
    str2 = getString(R.string.current_version);
    textView.setText(str2 + ": " + str1);
    textView = ((ActDeviceUpdateInfoBinding)getBinding()).tvNewVersion;
    str2 = getString(R.string.latest_version);
    str1 = this.newVersion;
    textView.setText(str2 + ": " + str1);
    ((ActDeviceUpdateInfoBinding)getBinding()).tvUpdateContent.setText(ExtensionsKt.replaceBr(this.updateContent));
    if (this.updateType == 0) {
      ((ActDeviceUpdateInfoBinding)getBinding()).llContent.setVisibility(8);
      ((ActDeviceUpdateInfoBinding)getBinding()).tvNewVersion.setVisibility(8);
      ((ActDeviceUpdateInfoBinding)getBinding()).tvUpdate.setVisibility(8);
      ((ActDeviceUpdateInfoBinding)getBinding()).tvVersionTitle.setText(getString(R.string.currently_the_latest_version));
      Glide.with((FragmentActivity)this).load(Integer.valueOf(R.drawable.newest)).into(((ActDeviceUpdateInfoBinding)getBinding()).firmwareUpdateIcon);
    } else {
      ((ActDeviceUpdateInfoBinding)getBinding()).llContent.setVisibility(0);
      ((ActDeviceUpdateInfoBinding)getBinding()).tvNewVersion.setVisibility(0);
      ((ActDeviceUpdateInfoBinding)getBinding()).tvUpdate.setVisibility(0);
      ((ActDeviceUpdateInfoBinding)getBinding()).tvVersionTitle.setText(getString(R.string.new_version_found));
      Glide.with((FragmentActivity)this).load(Integer.valueOf(R.drawable.need_update)).into(((ActDeviceUpdateInfoBinding)getBinding()).firmwareUpdateIcon);
    } 
  }
  
  public void initListener() {
    ((ActDeviceUpdateInfoBinding)getBinding()).include4.ivBack.setOnClickListener(new RDUpdateInfoActivity$$ExternalSyntheticLambda0(this));
    ((ActDeviceUpdateInfoBinding)getBinding()).tvUpdate.setOnClickListener(new RDUpdateInfoActivity$$ExternalSyntheticLambda1(this));
  }
  
  public void initView() {}
  
  public void onBackPressed() {
    super.onBackPressed();
    if (this.isFromHome)
      BleManager.getInstance().disconnectAllDevice(); 
  }
  
  @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/module/dfu/RDUpdateInfoActivity$initListener$2$1", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "dialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class RDUpdateInfoActivity$initListener$2$1 extends OnBindView<CustomDialog> {
    final RDUpdateInfoActivity this$0;
    
    RDUpdateInfoActivity$initListener$2$1(int param1Int) {
      super(param1Int);
    }
    
    private static final void onBind$lambda$2$lambda$0(RDUpdateInfoActivity param1RDUpdateInfoActivity, View param1View) {
      param1RDUpdateInfoActivity.showShifterTipsDialog();
    }
    
    private static final void onBind$lambda$2$lambda$1(RDUpdateInfoActivity param1RDUpdateInfoActivity, View param1View) {
      param1RDUpdateInfoActivity.showRdUpdateTipsDialog();
    }
    
    public void onBind(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1View);
      RDUpdateInfoActivity rDUpdateInfoActivity = RDUpdateInfoActivity.this;
      ((TextView)param1View.findViewById(R.id.tv_update_shifter)).setOnClickListener(new RDUpdateInfoActivity$initListener$2$1$$ExternalSyntheticLambda0(rDUpdateInfoActivity));
      ((TextView)param1View.findViewById(R.id.tv_update_rd)).setOnClickListener(new RDUpdateInfoActivity$initListener$2$1$$ExternalSyntheticLambda1(rDUpdateInfoActivity));
    }
  }
  
  @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/module/dfu/RDUpdateInfoActivity$showRdUpdateTipsDialog$1", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "dialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class RDUpdateInfoActivity$showRdUpdateTipsDialog$1 extends OnBindView<CustomDialog> {
    final RDUpdateInfoActivity this$0;
    
    RDUpdateInfoActivity$showRdUpdateTipsDialog$1(int param1Int) {
      super(param1Int);
    }
    
    private static final void onBind$lambda$2$lambda$0(CustomDialog param1CustomDialog, RDUpdateInfoActivity param1RDUpdateInfoActivity, View param1View) {
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
      param1RDUpdateInfoActivity.gotoUpdateRD();
    }
    
    private static final void onBind$lambda$2$lambda$1(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
    }
    
    public void onBind(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1View);
      RDUpdateInfoActivity rDUpdateInfoActivity = RDUpdateInfoActivity.this;
      ((TextView)param1View.findViewById(R.id.tv_ok)).setOnClickListener(new RDUpdateInfoActivity$showRdUpdateTipsDialog$1$$ExternalSyntheticLambda0(param1CustomDialog, rDUpdateInfoActivity));
      ((TextView)param1View.findViewById(R.id.tv_cancel)).setOnClickListener(new RDUpdateInfoActivity$showRdUpdateTipsDialog$1$$ExternalSyntheticLambda1(param1CustomDialog));
    }
  }
  
  @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/module/dfu/RDUpdateInfoActivity$showShifterTipsDialog$1", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "dialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class RDUpdateInfoActivity$showShifterTipsDialog$1 extends OnBindView<CustomDialog> {
    final RDUpdateInfoActivity this$0;
    
    RDUpdateInfoActivity$showShifterTipsDialog$1(int param1Int) {
      super(param1Int);
    }
    
    private static final void onBind$lambda$1$lambda$0(RDUpdateInfoActivity param1RDUpdateInfoActivity, CustomDialog param1CustomDialog, View param1View) {
      ExtensionsKt.startActivity((Context)param1RDUpdateInfoActivity, SearchShifterActivity.class);
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
    }
    
    public void onBind(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1View);
      RDUpdateInfoActivity rDUpdateInfoActivity = RDUpdateInfoActivity.this;
      ((TextView)param1View.findViewById(R.id.dialog_tip)).setText(rDUpdateInfoActivity.getString(R.string.wake_up_to_enter_bluetooth_mode));
      ((TextView)param1View.findViewById(R.id.tv_ok)).setOnClickListener(new RDUpdateInfoActivity$showShifterTipsDialog$1$$ExternalSyntheticLambda0(rDUpdateInfoActivity, param1CustomDialog));
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\module\dfu\RDUpdateInfoActivity.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */