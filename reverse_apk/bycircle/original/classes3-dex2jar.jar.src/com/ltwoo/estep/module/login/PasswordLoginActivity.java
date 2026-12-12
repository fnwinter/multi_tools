package com.ltwoo.estep.module.login;

import android.content.Context;
import android.content.Intent;
import android.graphics.Color;
import android.os.CountDownTimer;
import android.text.TextPaint;
import android.text.style.UnderlineSpan;
import android.view.View;
import android.widget.ImageView;
import android.widget.TextView;
import com.blankj.utilcode.util.ActivityUtils;
import com.blankj.utilcode.util.ClickUtils;
import com.blankj.utilcode.util.EncryptUtils;
import com.ltwoo.estep.AppConfig;
import com.ltwoo.estep.R;
import com.ltwoo.estep.api.RetrofitManager;
import com.ltwoo.estep.base.BaseBindingActivity;
import com.ltwoo.estep.base.RxSubscriber;
import com.ltwoo.estep.databinding.ActPwdLoginBinding;
import com.ltwoo.estep.module.main.MainActivity;
import com.ltwoo.estep.module.main.WebViewActivity;
import com.ltwoo.estep.utils.ExtensionsKt;
import com.tencent.mmkv.MMKV;
import io.reactivex.rxjava3.android.schedulers.AndroidSchedulers;
import io.reactivex.rxjava3.core.Observer;
import io.reactivex.rxjava3.disposables.Disposable;
import io.reactivex.rxjava3.schedulers.Schedulers;
import java.util.HashMap;
import java.util.List;
import java.util.Locale;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

@Metadata(d1 = {"\000B\n\002\030\002\n\002\030\002\n\002\030\002\n\002\b\003\n\002\020\013\n\002\b\004\n\002\020\b\n\002\b\005\n\002\030\002\n\000\n\002\020\002\n\002\b\003\n\002\020 \n\002\020\016\n\002\b\007\n\002\020\t\n\002\b\004\030\0002\b\022\004\022\0020\0020\001:\001#B\007¢\006\004\b\003\020\004J\b\020\022\032\0020\023H\026J\036\020\024\032\0020\0232\006\020\025\032\0020\0132\f\020\026\032\b\022\004\022\0020\0300\027H\026J\b\020\031\032\0020\023H\026J\b\020\032\032\0020\023H\027J\b\020\033\032\0020\023H\002J\016\020\034\032\0020\0232\006\020\035\032\0020\030J\020\020\036\032\0020\0232\006\020\037\032\0020 H\002J\006\020!\032\0020\023J\b\020\"\032\0020\023H\024R\032\020\005\032\0020\006X\016¢\006\016\n\000\032\004\b\005\020\007\"\004\b\b\020\tR\032\020\n\032\0020\013X\016¢\006\016\n\000\032\004\b\f\020\r\"\004\b\016\020\017R\020\020\020\032\004\030\0010\021X\016¢\006\002\n\000¨\006$"}, d2 = {"Lcom/ltwoo/estep/module/login/PasswordLoginActivity;", "Lcom/ltwoo/estep/base/BaseBindingActivity;", "Lcom/ltwoo/estep/databinding/ActPwdLoginBinding;", "<init>", "()V", "isCheck", "", "()Z", "setCheck", "(Z)V", "login_error_num", "", "getLogin_error_num", "()I", "setLogin_error_num", "(I)V", "timer", "Landroid/os/CountDownTimer;", "initData", "", "onPermissionsDenied", "requestCode", "perms", "", "", "initView", "initListener", "login", "loginErrorToast", "msg", "startTimer", "remainingTime", "", "enableLogin", "onDestroy", "NoUnderlineSpan", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
public final class PasswordLoginActivity extends BaseBindingActivity<ActPwdLoginBinding> {
  private boolean isCheck;
  
  private int login_error_num;
  
  private CountDownTimer timer;
  
  private static final void initListener$lambda$0(PasswordLoginActivity paramPasswordLoginActivity, View paramView) {
    ExtensionsKt.startActivity((Context)paramPasswordLoginActivity, MainActivity.class);
  }
  
  private static final void initListener$lambda$1(PasswordLoginActivity paramPasswordLoginActivity, View paramView) {
    paramPasswordLoginActivity.startActivity((new Intent((Context)paramPasswordLoginActivity, WebViewActivity.class)).putExtra("title", paramPasswordLoginActivity.getString(R.string.user_agreement_title)).putExtra("url", AppConfig.getTerm_1_html_url()));
  }
  
  private static final void initListener$lambda$2(PasswordLoginActivity paramPasswordLoginActivity, View paramView) {
    paramPasswordLoginActivity.startActivity((new Intent((Context)paramPasswordLoginActivity, WebViewActivity.class)).putExtra("title", paramPasswordLoginActivity.getString(R.string.privacy_policy_title)).putExtra("url", AppConfig.getTerm_2_html_url()));
  }
  
  private static final void initListener$lambda$3(PasswordLoginActivity paramPasswordLoginActivity, View paramView) {
    if (paramPasswordLoginActivity.isCheck) {
      ((ActPwdLoginBinding)paramPasswordLoginActivity.getBinding()).ivCheck.setImageResource(R.drawable.ic_uncheck);
    } else {
      ((ActPwdLoginBinding)paramPasswordLoginActivity.getBinding()).ivCheck.setImageResource(R.drawable.ic_check);
    } 
    paramPasswordLoginActivity.isCheck ^= 0x1;
  }
  
  private static final void initListener$lambda$4(PasswordLoginActivity paramPasswordLoginActivity, View paramView) {
    paramPasswordLoginActivity.finish();
  }
  
  private static final void initListener$lambda$5(PasswordLoginActivity paramPasswordLoginActivity, View paramView) {
    if (paramPasswordLoginActivity.isCheck) {
      paramPasswordLoginActivity.login();
    } else {
      Context context = (Context)paramPasswordLoginActivity;
      String str = paramPasswordLoginActivity.getString(R.string.check_term_hint);
      Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
      ExtensionsKt.showToast(context, str);
    } 
  }
  
  private final void login() {
    String str1 = ((ActPwdLoginBinding)getBinding()).etAccount.getText().toString();
    String str3 = ((ActPwdLoginBinding)getBinding()).etPassword.getText().toString();
    if (Intrinsics.areEqual(str1, "")) {
      Context context = (Context)this;
      String str = getString(R.string.account_null_hint);
      Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
      ExtensionsKt.showToast(context, str);
      return;
    } 
    if (Intrinsics.areEqual(str3, "")) {
      Context context = (Context)this;
      str1 = getString(R.string.password_cannot_be_empty);
      Intrinsics.checkNotNullExpressionValue(str1, "getString(...)");
      ExtensionsKt.showToast(context, str1);
      return;
    } 
    HashMap<Object, Object> hashMap1 = new HashMap<>();
    HashMap<Object, Object> hashMap2 = hashMap1;
    hashMap2.put("account", str1);
    String str4 = EncryptUtils.encryptMD5ToString(str3);
    Intrinsics.checkNotNullExpressionValue(str4, "encryptMD5ToString(...)");
    Locale locale = Locale.getDefault();
    Intrinsics.checkNotNullExpressionValue(locale, "getDefault(...)");
    String str2 = str4.toLowerCase(locale);
    Intrinsics.checkNotNullExpressionValue(str2, "toLowerCase(...)");
    hashMap2.put("password", str2);
    hashMap2.put("type", "1");
    RetrofitManager.INSTANCE.getService().login(hashMap1).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe((Observer)new PasswordLoginActivity$login$1(str1));
  }
  
  private final void startTimer(long paramLong) {
    this.timer = (new PasswordLoginActivity$startTimer$1(this)).start();
  }
  
  public final void enableLogin() {
    ((ActPwdLoginBinding)getBinding()).btnLogin.setEnabled(true);
    ((ActPwdLoginBinding)getBinding()).btnLogin.setText(getString(R.string.login_txt));
    ((ActPwdLoginBinding)getBinding()).btnLogin.setBackgroundResource(R.drawable.btn_confirm_shape);
    this.login_error_num = 0;
    MMKV.mmkvWithID("error_login").encode("login_error_num", this.login_error_num);
  }
  
  public final int getLogin_error_num() {
    return this.login_error_num;
  }
  
  public void initData() {
    this.login_error_num = MMKV.mmkvWithID("error_login").decodeInt("login_error_num", 0);
    long l = MMKV.mmkvWithID("error_login").decodeLong("login_error_last_time");
    if (ExtensionsKt.isTimeDifferenceGreaterThanFiveMinutes(l)) {
      ((ActPwdLoginBinding)getBinding()).btnLogin.setEnabled(true);
      ((ActPwdLoginBinding)getBinding()).btnLogin.setBackgroundResource(R.drawable.btn_confirm_shape);
    } else {
      ((ActPwdLoginBinding)getBinding()).btnLogin.setEnabled(false);
      ((ActPwdLoginBinding)getBinding()).btnLogin.setBackgroundResource(R.drawable.btn_grey_shape_solid);
      startTimer(l + 300000L - System.currentTimeMillis());
    } 
  }
  
  public void initListener() {
    ((ActPwdLoginBinding)getBinding()).tvSkip.setOnClickListener(new PasswordLoginActivity$$ExternalSyntheticLambda0(this));
    ((ActPwdLoginBinding)getBinding()).term.tvTerm1.setOnClickListener(new PasswordLoginActivity$$ExternalSyntheticLambda1(this));
    ((ActPwdLoginBinding)getBinding()).term.tvTerm2.setOnClickListener(new PasswordLoginActivity$$ExternalSyntheticLambda2(this));
    ClickUtils.applySingleDebouncing((View)((ActPwdLoginBinding)getBinding()).ivCheck, 500L, new PasswordLoginActivity$$ExternalSyntheticLambda3(this));
    ((ActPwdLoginBinding)getBinding()).include3.ivBack.setOnClickListener(new PasswordLoginActivity$$ExternalSyntheticLambda4(this));
    ClickUtils.applySingleDebouncing((View)((ActPwdLoginBinding)getBinding()).btnLogin, 1000L, new PasswordLoginActivity$$ExternalSyntheticLambda5(this));
  }
  
  public void initView() {
    int i;
    ((ActPwdLoginBinding)getBinding()).include3.tvTitle.setVisibility(8);
    this.isCheck = MMKV.mmkvWithID("term").decodeBool("agree_term", false);
    ImageView imageView = ((ActPwdLoginBinding)getBinding()).ivCheck;
    if (this.isCheck) {
      i = R.drawable.ic_check;
    } else {
      i = R.drawable.ic_uncheck;
    } 
    imageView.setImageResource(i);
  }
  
  public final boolean isCheck() {
    return this.isCheck;
  }
  
  public final void loginErrorToast(String paramString) {
    Context context;
    Intrinsics.checkNotNullParameter(paramString, "msg");
    this.login_error_num++;
    MMKV.mmkvWithID("error_login").encode("login_error_num", this.login_error_num);
    if (this.login_error_num >= 5) {
      MMKV.mmkvWithID("error_login").encode("login_error_last_time", System.currentTimeMillis());
      context = (Context)this;
      String str = getString(R.string.login_falied_many_times);
      Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
      ExtensionsKt.showToast(context, str);
      startTimer(300000L);
      ((ActPwdLoginBinding)getBinding()).btnLogin.setEnabled(false);
      ((ActPwdLoginBinding)getBinding()).btnLogin.setBackgroundResource(R.drawable.btn_grey_shape_solid);
    } else {
      ExtensionsKt.showToast((Context)this, (String)context);
    } 
  }
  
  protected void onDestroy() {
    super.onDestroy();
    CountDownTimer countDownTimer = this.timer;
    if (countDownTimer != null) {
      Intrinsics.checkNotNull(countDownTimer);
      countDownTimer.cancel();
      this.timer = null;
    } 
  }
  
  public void onPermissionsDenied(int paramInt, List<String> paramList) {
    Intrinsics.checkNotNullParameter(paramList, "perms");
  }
  
  public final void setCheck(boolean paramBoolean) {
    this.isCheck = paramBoolean;
  }
  
  public final void setLogin_error_num(int paramInt) {
    this.login_error_num = paramInt;
  }
  
  @Metadata(d1 = {"\000\030\n\002\030\002\n\002\030\002\n\002\b\003\n\002\020\002\n\000\n\002\030\002\n\000\b\004\030\0002\0020\001B\007¢\006\004\b\002\020\003J\020\020\004\032\0020\0052\006\020\006\032\0020\007H\026¨\006\b"}, d2 = {"Lcom/ltwoo/estep/module/login/PasswordLoginActivity$NoUnderlineSpan;", "Landroid/text/style/UnderlineSpan;", "<init>", "(Lcom/ltwoo/estep/module/login/PasswordLoginActivity;)V", "updateDrawState", "", "ds", "Landroid/text/TextPaint;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public final class NoUnderlineSpan extends UnderlineSpan {
    final PasswordLoginActivity this$0;
    
    public void updateDrawState(TextPaint param1TextPaint) {
      Intrinsics.checkNotNullParameter(param1TextPaint, "ds");
      param1TextPaint.setColor(Color.parseColor("#5FA7FA"));
      param1TextPaint.setUnderlineText(false);
    }
  }
  
  @Metadata(d1 = {"\000%\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\002\b\002\n\002\030\002\n\002\b\003*\001\000\b\n\030\0002\n\022\006\022\004\030\0010\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\006H\024J\020\020\007\032\0020\0042\006\020\b\032\0020\tH\026J\022\020\n\032\0020\0042\b\020\013\032\004\030\0010\002H\025¨\006\f"}, d2 = {"com/ltwoo/estep/module/login/PasswordLoginActivity$login$1", "Lcom/ltwoo/estep/base/RxSubscriber;", "Lcom/ltwoo/estep/module/login/LoginBean;", "_onError", "", "message", "", "onSubscribe", "d", "Lio/reactivex/rxjava3/disposables/Disposable;", "_onNext", "t", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class PasswordLoginActivity$login$1 extends RxSubscriber<LoginBean> {
    final String $account;
    
    final PasswordLoginActivity this$0;
    
    PasswordLoginActivity$login$1(String param1String) {
      super((Context)param1PasswordLoginActivity, true);
    }
    
    protected void _onError(String param1String) {}
    
    protected void _onNext(LoginBean param1LoginBean) {
      if (param1LoginBean != null) {
        String str1;
        String str2 = this.$account;
        PasswordLoginActivity passwordLoginActivity = PasswordLoginActivity.this;
        int i = param1LoginBean.code;
        if (i != 200) {
          if (i != 202) {
            str1 = passwordLoginActivity.getString(R.string.please_enter_the_correct_password);
            Intrinsics.checkNotNullExpressionValue(str1, "getString(...)");
            passwordLoginActivity.loginErrorToast(str1);
          } else {
            str1 = ((LoginBean)str1).msg;
            Intrinsics.checkNotNullExpressionValue(str1, "msg");
            passwordLoginActivity.loginErrorToast(str1);
          } 
        } else {
          MMKV.mmkvWithID("error_login").encode("login_error_num", 0);
          MMKV.mmkvWithID("term").encode("agree_term", true);
          MMKV.defaultMMKV().putString("avatar", ((LoginBean)str1).data.userImg);
          MMKV.defaultMMKV().putString("account", str2);
          MMKV.defaultMMKV().putString("nickName", ((LoginBean)str1).data.nickName);
          MMKV.defaultMMKV().putString("login_code", ((LoginBean)str1).data.loginCode);
          MMKV.defaultMMKV().putString("token", ((LoginBean)str1).data.token);
          ActivityUtils.finishAllActivities();
          ExtensionsKt.startActivity((Context)passwordLoginActivity, MainActivity.class);
          passwordLoginActivity.finish();
        } 
      } 
    }
    
    public void onSubscribe(Disposable param1Disposable) {
      Intrinsics.checkNotNullParameter(param1Disposable, "d");
    }
  }
  
  @Metadata(d1 = {"\000\031\n\000\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\t\n\002\b\002*\001\000\b\n\030\0002\0020\001J\020\020\002\032\0020\0032\006\020\004\032\0020\005H\026J\b\020\006\032\0020\003H\026¨\006\007"}, d2 = {"com/ltwoo/estep/module/login/PasswordLoginActivity$startTimer$1", "Landroid/os/CountDownTimer;", "onTick", "", "millisUntilFinished", "", "onFinish", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class PasswordLoginActivity$startTimer$1 extends CountDownTimer {
    final PasswordLoginActivity this$0;
    
    PasswordLoginActivity$startTimer$1(PasswordLoginActivity param1PasswordLoginActivity) {
      super(param1Long, 1000L);
    }
    
    public void onFinish() {
      PasswordLoginActivity.this.enableLogin();
    }
    
    public void onTick(long param1Long) {
      TextView textView = (PasswordLoginActivity.access$getBinding(PasswordLoginActivity.this)).btnLogin;
      param1Long /= 1000L;
      textView.setText(param1Long + " s");
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\module\login\PasswordLoginActivity.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */