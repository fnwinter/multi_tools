package com.ltwoo.estep.module.about;

import android.content.Context;
import android.content.Intent;
import android.view.View;
import android.widget.TextView;
import androidx.fragment.app.FragmentActivity;
import com.blankj.utilcode.util.AppUtils;
import com.blankj.utilcode.util.ClickUtils;
import com.bumptech.glide.Glide;
import com.ltwoo.estep.AppConfig;
import com.ltwoo.estep.R;
import com.ltwoo.estep.api.RetrofitManager;
import com.ltwoo.estep.base.BaseBindingActivity;
import com.ltwoo.estep.base.RxSubscriber;
import com.ltwoo.estep.databinding.ActAboutBinding;
import com.ltwoo.estep.module.app_update.AppVersionInfoBean;
import com.ltwoo.estep.module.main.WebViewActivity;
import com.ltwoo.estep.utils.DownLoadUtil;
import com.ltwoo.estep.utils.ExtensionsKt;
import io.reactivex.rxjava3.android.schedulers.AndroidSchedulers;
import io.reactivex.rxjava3.core.Observer;
import io.reactivex.rxjava3.disposables.Disposable;
import io.reactivex.rxjava3.schedulers.Schedulers;
import java.util.HashMap;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

@Metadata(d1 = {"\000\030\n\002\030\002\n\002\030\002\n\002\030\002\n\002\b\003\n\002\020\002\n\002\b\004\030\0002\b\022\004\022\0020\0020\001B\007¢\006\004\b\003\020\004J\b\020\005\032\0020\006H\026J\b\020\007\032\0020\006H\026J\b\020\b\032\0020\006H\026J\b\020\t\032\0020\006H\002¨\006\n"}, d2 = {"Lcom/ltwoo/estep/module/about/AboutActivity;", "Lcom/ltwoo/estep/base/BaseBindingActivity;", "Lcom/ltwoo/estep/databinding/ActAboutBinding;", "<init>", "()V", "initData", "", "initView", "initListener", "getAppVersionInfo", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
public final class AboutActivity extends BaseBindingActivity<ActAboutBinding> {
  private final void getAppVersionInfo() {
    RetrofitManager.INSTANCE.getService().getAppVersionInfo(new HashMap<>()).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe((Observer)new AboutActivity$getAppVersionInfo$1());
  }
  
  private static final void initListener$lambda$0(AboutActivity paramAboutActivity, View paramView) {
    paramAboutActivity.getAppVersionInfo();
  }
  
  private static final void initListener$lambda$1(AboutActivity paramAboutActivity, View paramView) {
    paramAboutActivity.finish();
  }
  
  private static final void initListener$lambda$2(AboutActivity paramAboutActivity, View paramView) {
    paramAboutActivity.startActivity((new Intent((Context)paramAboutActivity, WebViewActivity.class)).putExtra("title", paramAboutActivity.getString(R.string.privacy_policy_title)).putExtra("url", AppConfig.getTerm_2_html_url()));
  }
  
  public void initData() {
    ((ActAboutBinding)getBinding()).include7.tvTitle.setText(getString(R.string.menu_about));
    TextView textView = ((ActAboutBinding)getBinding()).tvVersion;
    String str2 = getString(R.string.app_name);
    String str1 = AppUtils.getAppVersionName();
    textView.setText(str2 + " v" + str1);
    Glide.with((FragmentActivity)this).load(Integer.valueOf(R.drawable.ic_logo)).into(((ActAboutBinding)getBinding()).imageView6);
  }
  
  public void initListener() {
    ClickUtils.applySingleDebouncing((View)((ActAboutBinding)getBinding()).llVersion, 1000L, new AboutActivity$$ExternalSyntheticLambda0(this));
    ((ActAboutBinding)getBinding()).include7.ivBack.setOnClickListener(new AboutActivity$$ExternalSyntheticLambda1(this));
    ((ActAboutBinding)getBinding()).llPolicy.setOnClickListener(new AboutActivity$$ExternalSyntheticLambda2(this));
  }
  
  public void initView() {
    if (AppConfig.getEnvironment() == AppConfig.EnvironmentEnum.GOOGLE)
      ((ActAboutBinding)getBinding()).llVersion.setVisibility(8); 
  }
  
  @Metadata(d1 = {"\000%\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\002\b\002\n\002\030\002\n\002\b\003*\001\000\b\n\030\0002\n\022\006\022\004\030\0010\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\006H\024J\020\020\007\032\0020\0042\006\020\b\032\0020\tH\026J\022\020\n\032\0020\0042\b\020\013\032\004\030\0010\002H\025¨\006\f"}, d2 = {"com/ltwoo/estep/module/about/AboutActivity$getAppVersionInfo$1", "Lcom/ltwoo/estep/base/RxSubscriber;", "Lcom/ltwoo/estep/module/app_update/AppVersionInfoBean;", "_onError", "", "message", "", "onSubscribe", "d", "Lio/reactivex/rxjava3/disposables/Disposable;", "_onNext", "t", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class AboutActivity$getAppVersionInfo$1 extends RxSubscriber<AppVersionInfoBean> {
    final AboutActivity this$0;
    
    AboutActivity$getAppVersionInfo$1() {
      super((Context)param1AboutActivity, false);
    }
    
    protected void _onError(String param1String) {}
    
    protected void _onNext(AppVersionInfoBean param1AppVersionInfoBean) {
      if (param1AppVersionInfoBean != null) {
        AboutActivity aboutActivity = AboutActivity.this;
        if (param1AppVersionInfoBean.code == 202) {
          Context context = (Context)aboutActivity;
          String str = param1AppVersionInfoBean.msg;
          Intrinsics.checkNotNullExpressionValue(str, "msg");
          ExtensionsKt.showToast(context, str);
        } 
        if (param1AppVersionInfoBean.code == 200) {
          String str;
          if (param1AppVersionInfoBean.data != null) {
            Context context;
            if (AppUtils.getAppVersionCode() < param1AppVersionInfoBean.data.versionNum) {
              DownLoadUtil downLoadUtil = DownLoadUtil.INSTANCE;
              context = (Context)aboutActivity;
              AppVersionInfoBean.DataBean dataBean = param1AppVersionInfoBean.data;
              Intrinsics.checkNotNullExpressionValue(dataBean, "data");
              downLoadUtil.showUpdateDialog(context, dataBean);
            } else {
              Context context1 = context;
              str = context.getString(R.string.currently_the_latest_version);
              Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
              ExtensionsKt.showToast(context1, str);
            } 
          } else {
            Context context = (Context)str;
            str = str.getString(R.string.currently_the_latest_version);
            Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
            ExtensionsKt.showToast(context, str);
          } 
        } 
      } 
    }
    
    public void onSubscribe(Disposable param1Disposable) {
      Intrinsics.checkNotNullParameter(param1Disposable, "d");
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\module\about\AboutActivity.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */