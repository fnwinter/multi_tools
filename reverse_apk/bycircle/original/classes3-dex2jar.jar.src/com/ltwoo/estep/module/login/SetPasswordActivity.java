package com.ltwoo.estep.module.login;

import android.content.Context;
import android.view.View;
import com.blankj.utilcode.util.ActivityUtils;
import com.blankj.utilcode.util.EncryptUtils;
import com.ltwoo.estep.R;
import com.ltwoo.estep.api.RetrofitManager;
import com.ltwoo.estep.base.BaseBean;
import com.ltwoo.estep.base.BaseBindingActivity;
import com.ltwoo.estep.base.RxSubscriber;
import com.ltwoo.estep.databinding.ActInputPasswordBinding;
import com.ltwoo.estep.module.main.MainActivity;
import com.ltwoo.estep.utils.ExtensionsKt;
import com.tencent.mmkv.MMKV;
import io.reactivex.rxjava3.android.schedulers.AndroidSchedulers;
import io.reactivex.rxjava3.core.Observer;
import io.reactivex.rxjava3.disposables.Disposable;
import io.reactivex.rxjava3.schedulers.Schedulers;
import java.util.HashMap;
import java.util.Locale;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

@Metadata(d1 = {"\000\030\n\002\030\002\n\002\030\002\n\002\030\002\n\002\b\003\n\002\020\002\n\002\b\004\030\0002\b\022\004\022\0020\0020\001B\007¢\006\004\b\003\020\004J\b\020\005\032\0020\006H\026J\b\020\007\032\0020\006H\026J\b\020\b\032\0020\006H\026J\b\020\t\032\0020\006H\002¨\006\n"}, d2 = {"Lcom/ltwoo/estep/module/login/SetPasswordActivity;", "Lcom/ltwoo/estep/base/BaseBindingActivity;", "Lcom/ltwoo/estep/databinding/ActInputPasswordBinding;", "<init>", "()V", "initData", "", "initView", "initListener", "setPassword", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
public final class SetPasswordActivity extends BaseBindingActivity<ActInputPasswordBinding> {
  private static final void initListener$lambda$0(SetPasswordActivity paramSetPasswordActivity, View paramView) {
    paramSetPasswordActivity.finish();
  }
  
  private static final void initListener$lambda$1(SetPasswordActivity paramSetPasswordActivity, View paramView) {
    paramSetPasswordActivity.setPassword();
  }
  
  private final void setPassword() {
    String str1;
    Context context;
    LoginBean.DataBean dataBean = (LoginBean.DataBean)getIntent().getParcelableExtra("data");
    MMKV mMKV = MMKV.defaultMMKV();
    Intrinsics.checkNotNull(dataBean);
    mMKV.putString("login_code", dataBean.loginCode);
    String str3 = ((ActInputPasswordBinding)getBinding()).etPassword.getText().toString();
    String str2 = ((ActInputPasswordBinding)getBinding()).etPassword2.getText().toString();
    if (Intrinsics.areEqual(str3, "") || Intrinsics.areEqual(str2, "")) {
      context = (Context)this;
      str1 = getString(R.string.password_cannot_be_empty);
      Intrinsics.checkNotNullExpressionValue(str1, "getString(...)");
      ExtensionsKt.showToast(context, str1);
      return;
    } 
    if (!Intrinsics.areEqual(str3, context)) {
      Context context1 = (Context)this;
      String str = getString(R.string.passwords_entered_twice_hint);
      Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
      ExtensionsKt.showToast(context1, str);
      return;
    } 
    if (!ExtensionsKt.checkPassword(str3)) {
      context = (Context)this;
      str1 = getString(R.string.register_password_require);
      Intrinsics.checkNotNullExpressionValue(str1, "getString(...)");
      ExtensionsKt.showToast(context, str1);
      return;
    } 
    HashMap<Object, Object> hashMap2 = new HashMap<>();
    HashMap<Object, Object> hashMap1 = hashMap2;
    str3 = EncryptUtils.encryptMD5ToString(str3);
    Intrinsics.checkNotNullExpressionValue(str3, "encryptMD5ToString(...)");
    Locale locale = Locale.getDefault();
    Intrinsics.checkNotNullExpressionValue(locale, "getDefault(...)");
    str3 = str3.toLowerCase(locale);
    Intrinsics.checkNotNullExpressionValue(str3, "toLowerCase(...)");
    hashMap1.put("password", str3);
    hashMap1.put("token", ((LoginBean.DataBean)str1).token);
    RetrofitManager.INSTANCE.getService().setPassword(hashMap2).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe((Observer)new SetPasswordActivity$setPassword$1((LoginBean.DataBean)str1));
  }
  
  public void initData() {}
  
  public void initListener() {
    ((ActInputPasswordBinding)getBinding()).include3.ivBack.setOnClickListener(new SetPasswordActivity$$ExternalSyntheticLambda0(this));
    ((ActInputPasswordBinding)getBinding()).btnConfirm.setOnClickListener(new SetPasswordActivity$$ExternalSyntheticLambda1(this));
  }
  
  public void initView() {
    ((ActInputPasswordBinding)getBinding()).include3.tvTitle.setVisibility(8);
  }
  
  @Metadata(d1 = {"\000%\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\002\b\002\n\002\030\002\n\002\b\003*\001\000\b\n\030\0002\n\022\006\022\004\030\0010\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\006H\024J\020\020\007\032\0020\0042\006\020\b\032\0020\tH\026J\022\020\n\032\0020\0042\b\020\013\032\004\030\0010\002H\025¨\006\f"}, d2 = {"com/ltwoo/estep/module/login/SetPasswordActivity$setPassword$1", "Lcom/ltwoo/estep/base/RxSubscriber;", "Lcom/ltwoo/estep/base/BaseBean;", "_onError", "", "message", "", "onSubscribe", "d", "Lio/reactivex/rxjava3/disposables/Disposable;", "_onNext", "t", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class SetPasswordActivity$setPassword$1 extends RxSubscriber<BaseBean> {
    final LoginBean.DataBean $data;
    
    final SetPasswordActivity this$0;
    
    SetPasswordActivity$setPassword$1(LoginBean.DataBean param1DataBean) {
      super((Context)param1SetPasswordActivity, true);
    }
    
    protected void _onError(String param1String) {}
    
    protected void _onNext(BaseBean param1BaseBean) {
      if (param1BaseBean != null) {
        SetPasswordActivity setPasswordActivity = SetPasswordActivity.this;
        LoginBean.DataBean dataBean = this.$data;
        if (param1BaseBean.code == 200) {
          String str = setPasswordActivity.getIntent().getStringExtra("account");
          MMKV.defaultMMKV().putString("avatar", dataBean.userImg);
          MMKV.defaultMMKV().putString("account", str);
          MMKV.defaultMMKV().putString("nickName", dataBean.nickName);
          MMKV.defaultMMKV().putString("token", dataBean.token);
          ActivityUtils.finishAllActivities();
          ExtensionsKt.startActivity((Context)setPasswordActivity, MainActivity.class);
          setPasswordActivity.finish();
        } else {
          Context context = (Context)setPasswordActivity;
          String str = setPasswordActivity.getString(R.string.please_enter_the_correct_password);
          Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
          ExtensionsKt.showToast(context, str);
        } 
      } 
    }
    
    public void onSubscribe(Disposable param1Disposable) {
      Intrinsics.checkNotNullParameter(param1Disposable, "d");
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\module\login\SetPasswordActivity.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */