package com.ltwoo.estep.module.mine.setting;

import android.content.Context;
import android.view.View;
import com.blankj.utilcode.util.ActivityUtils;
import com.blankj.utilcode.util.ClickUtils;
import com.blankj.utilcode.util.EncryptUtils;
import com.ltwoo.estep.R;
import com.ltwoo.estep.api.RetrofitManager;
import com.ltwoo.estep.base.BaseBean;
import com.ltwoo.estep.base.BaseBindingActivity;
import com.ltwoo.estep.base.RxSubscriber;
import com.ltwoo.estep.databinding.ActResetpassword2Binding;
import com.ltwoo.estep.utils.ExtensionsKt;
import io.reactivex.rxjava3.android.schedulers.AndroidSchedulers;
import io.reactivex.rxjava3.core.Observer;
import io.reactivex.rxjava3.disposables.Disposable;
import io.reactivex.rxjava3.schedulers.Schedulers;
import java.util.HashMap;
import java.util.Locale;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

@Metadata(d1 = {"\000\036\n\002\030\002\n\002\030\002\n\002\030\002\n\002\b\003\n\002\020\016\n\000\n\002\020\002\n\002\b\004\030\0002\b\022\004\022\0020\0020\001B\007¢\006\004\b\003\020\004J\b\020\007\032\0020\bH\026J\b\020\t\032\0020\bH\026J\b\020\n\032\0020\bH\027J\b\020\013\032\0020\bH\002R\016\020\005\032\0020\006X\016¢\006\002\n\000¨\006\f"}, d2 = {"Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity2;", "Lcom/ltwoo/estep/base/BaseBindingActivity;", "Lcom/ltwoo/estep/databinding/ActResetpassword2Binding;", "<init>", "()V", "smsToken", "", "initData", "", "initView", "initListener", "reset", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
public final class ResetPasswordActivity2 extends BaseBindingActivity<ActResetpassword2Binding> {
  private String smsToken = "";
  
  private static final void initListener$lambda$0(ResetPasswordActivity2 paramResetPasswordActivity2, View paramView) {
    paramResetPasswordActivity2.finish();
  }
  
  private static final void initListener$lambda$1(ResetPasswordActivity2 paramResetPasswordActivity2, View paramView) {
    paramResetPasswordActivity2.reset();
  }
  
  private final void reset() {
    Context context;
    String str3 = ((ActResetpassword2Binding)getBinding()).etPassword.getText().toString();
    String str1 = ((ActResetpassword2Binding)getBinding()).etPassword2.getText().toString();
    if (Intrinsics.areEqual(str3, "")) {
      context = (Context)this;
      String str = getString(R.string.password_cannot_be_empty);
      Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
      ExtensionsKt.showToast(context, str);
      return;
    } 
    if (!Intrinsics.areEqual(str3, context)) {
      Context context1 = (Context)this;
      String str = getString(R.string.passwords_entered_no_same);
      Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
      ExtensionsKt.showToast(context1, str);
      return;
    } 
    if (!ExtensionsKt.checkPassword(str3)) {
      Context context1 = (Context)this;
      String str = getString(R.string.register_password_require);
      Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
      ExtensionsKt.showToast(context1, str);
      return;
    } 
    HashMap<Object, Object> hashMap1 = new HashMap<>();
    HashMap<Object, Object> hashMap2 = hashMap1;
    hashMap2.put("smsToken", this.smsToken);
    String str4 = EncryptUtils.encryptMD5ToString(str3);
    Intrinsics.checkNotNullExpressionValue(str4, "encryptMD5ToString(...)");
    Locale locale = Locale.getDefault();
    Intrinsics.checkNotNullExpressionValue(locale, "getDefault(...)");
    String str2 = str4.toLowerCase(locale);
    Intrinsics.checkNotNullExpressionValue(str2, "toLowerCase(...)");
    hashMap2.put("password", str2);
    RetrofitManager.INSTANCE.getService().resetPassword(hashMap1).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe((Observer)new ResetPasswordActivity2$reset$1());
  }
  
  public void initData() {}
  
  public void initListener() {
    ((ActResetpassword2Binding)getBinding()).include3.ivBack.setOnClickListener(new ResetPasswordActivity2$$ExternalSyntheticLambda0(this));
    ClickUtils.applySingleDebouncing((View)((ActResetpassword2Binding)getBinding()).btnConfirm, 1000L, new ResetPasswordActivity2$$ExternalSyntheticLambda1(this));
  }
  
  public void initView() {
    ((ActResetpassword2Binding)getBinding()).include3.tvTitle.setText(getString(R.string.reset_password));
    String str = getIntent().getStringExtra("smsToken");
    Intrinsics.checkNotNull(str);
    this.smsToken = str;
  }
  
  @Metadata(d1 = {"\000%\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\002\b\002\n\002\030\002\n\002\b\003*\001\000\b\n\030\0002\n\022\006\022\004\030\0010\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\006H\024J\020\020\007\032\0020\0042\006\020\b\032\0020\tH\026J\022\020\n\032\0020\0042\b\020\013\032\004\030\0010\002H\025¨\006\f"}, d2 = {"com/ltwoo/estep/module/mine/setting/ResetPasswordActivity2$reset$1", "Lcom/ltwoo/estep/base/RxSubscriber;", "Lcom/ltwoo/estep/base/BaseBean;", "_onError", "", "message", "", "onSubscribe", "d", "Lio/reactivex/rxjava3/disposables/Disposable;", "_onNext", "t", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class ResetPasswordActivity2$reset$1 extends RxSubscriber<BaseBean> {
    final ResetPasswordActivity2 this$0;
    
    ResetPasswordActivity2$reset$1() {
      super((Context)param1ResetPasswordActivity2, true);
    }
    
    protected void _onError(String param1String) {}
    
    protected void _onNext(BaseBean param1BaseBean) {
      if (param1BaseBean != null) {
        ResetPasswordActivity2 resetPasswordActivity2 = ResetPasswordActivity2.this;
        if (param1BaseBean.code == 200) {
          Context context = (Context)resetPasswordActivity2;
          String str = resetPasswordActivity2.getString(R.string.success);
          Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
          ExtensionsKt.showToast(context, str);
          resetPasswordActivity2.finish();
          ActivityUtils.finishActivity(ResetPasswordActivity.class);
        } else {
          Context context = (Context)resetPasswordActivity2;
          String str = resetPasswordActivity2.getString(R.string.fail);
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


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\module\mine\setting\ResetPasswordActivity2.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */