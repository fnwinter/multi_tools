package com.ltwoo.estep.module.mine.verify_device;

import android.content.Context;
import android.location.Location;
import android.view.View;
import android.widget.TextView;
import com.blankj.utilcode.util.TimeUtils;
import com.kongzue.dialogx.dialogs.CustomDialog;
import com.kongzue.dialogx.interfaces.OnBindView;
import com.ltwoo.estep.R;
import com.ltwoo.estep.api.RetrofitManager;
import com.ltwoo.estep.base.BaseBean;
import com.ltwoo.estep.base.BaseBindingActivity;
import com.ltwoo.estep.base.RxSubscriber;
import com.ltwoo.estep.databinding.ActAuthVerificationBinding;
import com.ltwoo.estep.utils.ExtensionsKt;
import com.ltwoo.estep.utils.LocationHelper;
import io.reactivex.rxjava3.android.schedulers.AndroidSchedulers;
import io.reactivex.rxjava3.core.Observer;
import io.reactivex.rxjava3.disposables.Disposable;
import io.reactivex.rxjava3.schedulers.Schedulers;
import kotlin.Metadata;
import kotlin.Pair;
import kotlin.TuplesKt;
import kotlin.Unit;
import kotlin.collections.MapsKt;
import kotlin.concurrent.ThreadsKt;
import kotlin.jvm.internal.Intrinsics;

@Metadata(d1 = {"\000 \n\002\030\002\n\002\030\002\n\002\030\002\n\002\b\003\n\002\020\016\n\002\b\003\n\002\020\002\n\002\b\006\030\0002\b\022\004\022\0020\0020\001B\007¢\006\004\b\003\020\004J\b\020\t\032\0020\nH\026J\b\020\013\032\0020\nH\026J\016\020\f\032\0020\n2\006\020\r\032\0020\006J\016\020\016\032\0020\n2\006\020\r\032\0020\006J\b\020\017\032\0020\nH\026R\016\020\005\032\0020\006X\016¢\006\002\n\000R\016\020\007\032\0020\006X\016¢\006\002\n\000R\016\020\b\032\0020\006X\016¢\006\002\n\000¨\006\020"}, d2 = {"Lcom/ltwoo/estep/module/mine/verify_device/AuthenticityVerificationActivity;", "Lcom/ltwoo/estep/base/BaseBindingActivity;", "Lcom/ltwoo/estep/databinding/ActAuthVerificationBinding;", "<init>", "()V", "longitude", "", "latitude", "externalIP", "initData", "", "initView", "getInfo", "serialNumber", "activateEquipment", "initListener", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
public final class AuthenticityVerificationActivity extends BaseBindingActivity<ActAuthVerificationBinding> {
  private String externalIP = "";
  
  private String latitude = "";
  
  private String longitude = "";
  
  private static final Unit initData$lambda$0(AuthenticityVerificationActivity paramAuthenticityVerificationActivity) {
    String str = ExtensionsKt.getExternalIP();
    Intrinsics.checkNotNull(str);
    paramAuthenticityVerificationActivity.externalIP = str;
    return Unit.INSTANCE;
  }
  
  private static final Unit initData$lambda$1(AuthenticityVerificationActivity paramAuthenticityVerificationActivity, Location paramLocation) {
    if (paramLocation != null) {
      paramAuthenticityVerificationActivity.longitude = String.valueOf(paramLocation.getLongitude());
      paramAuthenticityVerificationActivity.latitude = String.valueOf(paramLocation.getLatitude());
    } 
    return Unit.INSTANCE;
  }
  
  private static final void initListener$lambda$2(AuthenticityVerificationActivity paramAuthenticityVerificationActivity, View paramView) {
    paramAuthenticityVerificationActivity.finish();
  }
  
  public final void activateEquipment(String paramString) {
    Intrinsics.checkNotNullParameter(paramString, "serialNumber");
    RetrofitManager.INSTANCE.getService().activateEquipment(MapsKt.hashMapOf(new Pair[] { TuplesKt.to("serialNumber", paramString), TuplesKt.to("ipStr", this.externalIP), TuplesKt.to("longitude", this.longitude), TuplesKt.to("latitude", this.latitude) })).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe((Observer)new AuthenticityVerificationActivity$activateEquipment$1(paramString));
  }
  
  public final void getInfo(String paramString) {
    Intrinsics.checkNotNullParameter(paramString, "serialNumber");
    RetrofitManager.INSTANCE.getService().getAntiCounterfeitInfo(MapsKt.hashMapOf(new Pair[] { TuplesKt.to("serialNumber", paramString) })).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe((Observer)new AuthenticityVerificationActivity$getInfo$1());
  }
  
  public void initData() {
    ThreadsKt.thread$default(false, false, null, null, 0, new AuthenticityVerificationActivity$$ExternalSyntheticLambda0(this), 31, null);
    LocationHelper.INSTANCE.getLocation((Context)this, new AuthenticityVerificationActivity$$ExternalSyntheticLambda1(this));
  }
  
  public void initListener() {
    ((ActAuthVerificationBinding)getBinding()).include.ivBack.setOnClickListener(new AuthenticityVerificationActivity$$ExternalSyntheticLambda2(this));
  }
  
  public void initView() {
    ((ActAuthVerificationBinding)getBinding()).include.tvTitle.setText(getString(R.string.anti_counterfeiting_scanning));
    String str = getIntent().getStringExtra("result");
    Intrinsics.checkNotNull(str);
    getInfo(str);
  }
  
  @Metadata(d1 = {"\000%\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\002\b\002\n\002\030\002\n\002\b\003*\001\000\b\n\030\0002\n\022\006\022\004\030\0010\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\006H\024J\020\020\007\032\0020\0042\006\020\b\032\0020\tH\026J\022\020\n\032\0020\0042\b\020\013\032\004\030\0010\002H\025¨\006\f"}, d2 = {"com/ltwoo/estep/module/mine/verify_device/AuthenticityVerificationActivity$activateEquipment$1", "Lcom/ltwoo/estep/base/RxSubscriber;", "Lcom/ltwoo/estep/base/BaseBean;", "_onError", "", "message", "", "onSubscribe", "d", "Lio/reactivex/rxjava3/disposables/Disposable;", "_onNext", "t", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class AuthenticityVerificationActivity$activateEquipment$1 extends RxSubscriber<BaseBean> {
    final String $serialNumber;
    
    final AuthenticityVerificationActivity this$0;
    
    AuthenticityVerificationActivity$activateEquipment$1(String param1String) {
      super((Context)param1AuthenticityVerificationActivity, true);
    }
    
    protected void _onError(String param1String) {}
    
    protected void _onNext(BaseBean param1BaseBean) {
      if (param1BaseBean != null) {
        AuthenticityVerificationActivity authenticityVerificationActivity = AuthenticityVerificationActivity.this;
        String str = this.$serialNumber;
        if (param1BaseBean.code == 200) {
          Context context = (Context)authenticityVerificationActivity;
          String str1 = authenticityVerificationActivity.getString(R.string.activated);
          Intrinsics.checkNotNullExpressionValue(str1, "getString(...)");
          ExtensionsKt.showToast(context, str1);
          authenticityVerificationActivity.getInfo(str);
        } 
      } 
    }
    
    public void onSubscribe(Disposable param1Disposable) {
      Intrinsics.checkNotNullParameter(param1Disposable, "d");
    }
  }
  
  @Metadata(d1 = {"\000%\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\002\b\002\n\002\030\002\n\002\b\003*\001\000\b\n\030\0002\n\022\006\022\004\030\0010\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\006H\024J\020\020\007\032\0020\0042\006\020\b\032\0020\tH\026J\022\020\n\032\0020\0042\b\020\013\032\004\030\0010\002H\025¨\006\f"}, d2 = {"com/ltwoo/estep/module/mine/verify_device/AuthenticityVerificationActivity$getInfo$1", "Lcom/ltwoo/estep/base/RxSubscriber;", "Lcom/ltwoo/estep/module/mine/verify_device/AntiCounterfeitInfoBean;", "_onError", "", "message", "", "onSubscribe", "d", "Lio/reactivex/rxjava3/disposables/Disposable;", "_onNext", "t", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class AuthenticityVerificationActivity$getInfo$1 extends RxSubscriber<AntiCounterfeitInfoBean> {
    final AuthenticityVerificationActivity this$0;
    
    AuthenticityVerificationActivity$getInfo$1() {
      super((Context)param1AuthenticityVerificationActivity, true);
    }
    
    private static final void _onNext$lambda$1$lambda$0(AuthenticityVerificationActivity param1AuthenticityVerificationActivity, View param1View) {
      CustomDialog.build().setMaskColor(param1AuthenticityVerificationActivity.getColor(R.color.dialogMaskColor)).setCustomView(new AuthenticityVerificationActivity$getInfo$1$_onNext$1$1$1(R.layout.dialog_activate)).show();
    }
    
    protected void _onError(String param1String) {}
    
    protected void _onNext(AntiCounterfeitInfoBean param1AntiCounterfeitInfoBean) {
      if (param1AntiCounterfeitInfoBean != null) {
        AntiCounterfeitInfoBean.DataBean dataBean;
        TextView textView;
        AuthenticityVerificationActivity authenticityVerificationActivity = AuthenticityVerificationActivity.this;
        if (param1AntiCounterfeitInfoBean.code == 200) {
          if (param1AntiCounterfeitInfoBean.data != null) {
            if (param1AntiCounterfeitInfoBean.data.activateState == 0) {
              (AuthenticityVerificationActivity.access$getBinding(authenticityVerificationActivity)).llTime.setVisibility(8);
              (AuthenticityVerificationActivity.access$getBinding(authenticityVerificationActivity)).llLocation.setVisibility(8);
              (AuthenticityVerificationActivity.access$getBinding(authenticityVerificationActivity)).tvActivateStatus.setText(authenticityVerificationActivity.getString(R.string.not_activated));
              (AuthenticityVerificationActivity.access$getBinding(authenticityVerificationActivity)).llActivate.setOnClickListener(new AuthenticityVerificationActivity$getInfo$1$$ExternalSyntheticLambda0(authenticityVerificationActivity));
            } else {
              (AuthenticityVerificationActivity.access$getBinding(authenticityVerificationActivity)).llTime.setVisibility(0);
              (AuthenticityVerificationActivity.access$getBinding(authenticityVerificationActivity)).llLocation.setVisibility(0);
              (AuthenticityVerificationActivity.access$getBinding(authenticityVerificationActivity)).tvActivateStatus.setText(authenticityVerificationActivity.getString(R.string.activated));
              (AuthenticityVerificationActivity.access$getBinding(authenticityVerificationActivity)).llActivate.setEnabled(false);
              (AuthenticityVerificationActivity.access$getBinding(authenticityVerificationActivity)).ivArrow.setVisibility(8);
            } 
            TextView textView3 = (AuthenticityVerificationActivity.access$getBinding(authenticityVerificationActivity)).tvTime;
            AntiCounterfeitInfoBean.DataBean dataBean2 = param1AntiCounterfeitInfoBean.data;
            Intrinsics.checkNotNull(dataBean2);
            textView3.setText(TimeUtils.millis2String(dataBean2.activateTime * 1000L, "yyyy-MM-dd HH:mm"));
            TextView textView1 = (AuthenticityVerificationActivity.access$getBinding(authenticityVerificationActivity)).tvLocation;
            AntiCounterfeitInfoBean.DataBean dataBean3 = param1AntiCounterfeitInfoBean.data;
            Intrinsics.checkNotNull(dataBean3);
            textView1.setText(dataBean3.region);
            textView1 = (AuthenticityVerificationActivity.access$getBinding(authenticityVerificationActivity)).tvSn;
            dataBean3 = param1AntiCounterfeitInfoBean.data;
            Intrinsics.checkNotNull(dataBean3);
            textView1.setText(dataBean3.snNumber);
            TextView textView2 = (AuthenticityVerificationActivity.access$getBinding(authenticityVerificationActivity)).tvSerialNum;
            AntiCounterfeitInfoBean.DataBean dataBean1 = param1AntiCounterfeitInfoBean.data;
            Intrinsics.checkNotNull(dataBean1);
            textView2.setText(dataBean1.serialNumber);
            textView2 = (AuthenticityVerificationActivity.access$getBinding(authenticityVerificationActivity)).tvSellChannel;
            dataBean1 = param1AntiCounterfeitInfoBean.data;
            Intrinsics.checkNotNull(dataBean1);
            textView2.setText(dataBean1.sellChannelName);
            textView = (AuthenticityVerificationActivity.access$getBinding(authenticityVerificationActivity)).tvSellType;
            dataBean = param1AntiCounterfeitInfoBean.data;
            Intrinsics.checkNotNull(dataBean);
            textView.setText(dataBean.sellType);
          } 
        } else {
          Context context = (Context)textView;
          String str = ((AntiCounterfeitInfoBean)dataBean).msg;
          Intrinsics.checkNotNullExpressionValue(str, "msg");
          ExtensionsKt.showToast(context, str);
          textView.finish();
        } 
      } 
    }
    
    public void onSubscribe(Disposable param1Disposable) {
      Intrinsics.checkNotNullParameter(param1Disposable, "d");
    }
    
    @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/module/mine/verify_device/AuthenticityVerificationActivity$getInfo$1$_onNext$1$1$1", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "dialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
    public static final class AuthenticityVerificationActivity$getInfo$1$_onNext$1$1$1 extends OnBindView<CustomDialog> {
      final AuthenticityVerificationActivity this$0;
      
      AuthenticityVerificationActivity$getInfo$1$_onNext$1$1$1(int param1Int) {
        super(param1Int);
      }
      
      private static final void onBind$lambda$2$lambda$0(CustomDialog param1CustomDialog, AuthenticityVerificationActivity param1AuthenticityVerificationActivity, View param1View) {
        Intrinsics.checkNotNull(param1CustomDialog);
        param1CustomDialog.dismiss();
        String str = param1AuthenticityVerificationActivity.getIntent().getStringExtra("result");
        Intrinsics.checkNotNull(str);
        param1AuthenticityVerificationActivity.activateEquipment(str);
      }
      
      private static final void onBind$lambda$2$lambda$1(CustomDialog param1CustomDialog, View param1View) {
        Intrinsics.checkNotNull(param1CustomDialog);
        param1CustomDialog.dismiss();
      }
      
      public void onBind(CustomDialog param1CustomDialog, View param1View) {
        Intrinsics.checkNotNull(param1View);
        AuthenticityVerificationActivity authenticityVerificationActivity = AuthenticityVerificationActivity.this;
        ((TextView)param1View.findViewById(R.id.tv_ok)).setOnClickListener(new AuthenticityVerificationActivity$getInfo$1$_onNext$1$1$1$$ExternalSyntheticLambda0(param1CustomDialog, authenticityVerificationActivity));
        ((TextView)param1View.findViewById(R.id.tv_cancel)).setOnClickListener(new AuthenticityVerificationActivity$getInfo$1$_onNext$1$1$1$$ExternalSyntheticLambda1(param1CustomDialog));
      }
    }
  }
  
  @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/module/mine/verify_device/AuthenticityVerificationActivity$getInfo$1$_onNext$1$1$1", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "dialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class AuthenticityVerificationActivity$getInfo$1$_onNext$1$1$1 extends OnBindView<CustomDialog> {
    final AuthenticityVerificationActivity this$0;
    
    AuthenticityVerificationActivity$getInfo$1$_onNext$1$1$1(int param1Int) {
      super(param1Int);
    }
    
    private static final void onBind$lambda$2$lambda$0(CustomDialog param1CustomDialog, AuthenticityVerificationActivity param1AuthenticityVerificationActivity, View param1View) {
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
      String str = param1AuthenticityVerificationActivity.getIntent().getStringExtra("result");
      Intrinsics.checkNotNull(str);
      param1AuthenticityVerificationActivity.activateEquipment(str);
    }
    
    private static final void onBind$lambda$2$lambda$1(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
    }
    
    public void onBind(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1View);
      AuthenticityVerificationActivity authenticityVerificationActivity = AuthenticityVerificationActivity.this;
      ((TextView)param1View.findViewById(R.id.tv_ok)).setOnClickListener(new AuthenticityVerificationActivity$getInfo$1$_onNext$1$1$1$$ExternalSyntheticLambda0(param1CustomDialog, authenticityVerificationActivity));
      ((TextView)param1View.findViewById(R.id.tv_cancel)).setOnClickListener(new AuthenticityVerificationActivity$getInfo$1$_onNext$1$1$1$$ExternalSyntheticLambda1(param1CustomDialog));
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\module\mine\verify_device\AuthenticityVerificationActivity.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */