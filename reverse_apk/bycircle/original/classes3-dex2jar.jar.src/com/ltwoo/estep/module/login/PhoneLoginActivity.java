package com.ltwoo.estep.module.login;

import android.content.Context;
import android.content.Intent;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.os.CountDownTimer;
import android.util.Base64;
import android.view.View;
import android.widget.EditText;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.fragment.app.FragmentActivity;
import com.blankj.utilcode.util.ClickUtils;
import com.bumptech.glide.Glide;
import com.hbb20.CCPCountry;
import com.hbb20.CountryCodePicker;
import com.hjq.language.MultiLanguages;
import com.kongzue.dialogx.dialogs.CustomDialog;
import com.kongzue.dialogx.interfaces.OnBindView;
import com.ltwoo.estep.AppConfig;
import com.ltwoo.estep.R;
import com.ltwoo.estep.api.RetrofitManager;
import com.ltwoo.estep.base.BaseBean;
import com.ltwoo.estep.base.BaseBindingActivity;
import com.ltwoo.estep.base.RxSubscriber;
import com.ltwoo.estep.databinding.ActLoginBinding;
import com.ltwoo.estep.module.main.MainActivity;
import com.ltwoo.estep.module.main.WebViewActivity;
import com.ltwoo.estep.module.mine.setting.SentObtainBean;
import com.ltwoo.estep.utils.ExtensionsKt;
import com.tencent.mmkv.MMKV;
import io.reactivex.rxjava3.android.schedulers.AndroidSchedulers;
import io.reactivex.rxjava3.core.Observer;
import io.reactivex.rxjava3.disposables.Disposable;
import io.reactivex.rxjava3.schedulers.Schedulers;
import java.util.HashMap;
import java.util.List;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

@Metadata(d1 = {"\000B\n\002\030\002\n\002\030\002\n\002\030\002\n\002\b\003\n\002\020\013\n\002\b\004\n\002\020\b\n\002\b\005\n\002\030\002\n\000\n\002\020\002\n\002\b\003\n\002\020\t\n\002\b\004\n\002\020 \n\002\020\016\n\002\b\t\030\0002\b\022\004\022\0020\0020\001B\007¢\006\004\b\003\020\004J\b\020\022\032\0020\023H\026J\b\020\024\032\0020\023H\024J\020\020\025\032\0020\0232\006\020\026\032\0020\027H\002J\006\020\030\032\0020\023J\036\020\031\032\0020\0232\006\020\032\032\0020\0132\f\020\033\032\b\022\004\022\0020\0350\034H\026J\b\020\036\032\0020\023H\026J\b\020\037\032\0020\023H\027J\b\020 \032\0020\023H\002J\020\020!\032\0020\0232\006\020\"\032\0020\035H\002J\020\020#\032\0020\0232\006\020$\032\0020\035H\002J\b\020%\032\0020\023H\024R\032\020\005\032\0020\006X\016¢\006\016\n\000\032\004\b\005\020\007\"\004\b\b\020\tR\032\020\n\032\0020\013X\016¢\006\016\n\000\032\004\b\f\020\r\"\004\b\016\020\017R\020\020\020\032\004\030\0010\021X\016¢\006\002\n\000¨\006&"}, d2 = {"Lcom/ltwoo/estep/module/login/PhoneLoginActivity;", "Lcom/ltwoo/estep/base/BaseBindingActivity;", "Lcom/ltwoo/estep/databinding/ActLoginBinding;", "<init>", "()V", "isCheck", "", "()Z", "setCheck", "(Z)V", "login_error_num", "", "getLogin_error_num", "()I", "setLogin_error_num", "(I)V", "timer", "Landroid/os/CountDownTimer;", "initData", "", "onResume", "startTimer", "remainingTime", "", "enableLogin", "onPermissionsDenied", "requestCode", "perms", "", "", "initView", "initListener", "captcha", "showImgDialog", "base64Img", "sendSMS", "imgCode", "onDestroy", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
public final class PhoneLoginActivity extends BaseBindingActivity<ActLoginBinding> {
  private boolean isCheck;
  
  private int login_error_num;
  
  private CountDownTimer timer;
  
  private final void captcha() {
    String str = ((ActLoginBinding)getBinding()).etAccount.getText().toString();
    if (Intrinsics.areEqual(str, "")) {
      Context context = (Context)this;
      str = getString(R.string.account_null_hint);
      Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
      ExtensionsKt.showToast(context, str);
      return;
    } 
    HashMap<Object, Object> hashMap = new HashMap<>();
    hashMap.put("mobile", str);
    RetrofitManager.INSTANCE.getService().captcha(hashMap).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe((Observer)new PhoneLoginActivity$captcha$1());
  }
  
  private static final void initListener$lambda$0(PhoneLoginActivity paramPhoneLoginActivity, View paramView) {
    ExtensionsKt.startActivity((Context)paramPhoneLoginActivity, MainActivity.class);
  }
  
  private static final void initListener$lambda$1(PhoneLoginActivity paramPhoneLoginActivity, View paramView) {
    paramPhoneLoginActivity.startActivity((new Intent((Context)paramPhoneLoginActivity, WebViewActivity.class)).putExtra("title", paramPhoneLoginActivity.getString(R.string.user_agreement_title)).putExtra("url", AppConfig.getTerm_1_html_url()));
  }
  
  private static final void initListener$lambda$2(PhoneLoginActivity paramPhoneLoginActivity, View paramView) {
    paramPhoneLoginActivity.startActivity((new Intent((Context)paramPhoneLoginActivity, WebViewActivity.class)).putExtra("title", paramPhoneLoginActivity.getString(R.string.privacy_policy_title)).putExtra("url", AppConfig.getTerm_2_html_url()));
  }
  
  private static final void initListener$lambda$3(PhoneLoginActivity paramPhoneLoginActivity, View paramView) {
    if (paramPhoneLoginActivity.isCheck) {
      ((ActLoginBinding)paramPhoneLoginActivity.getBinding()).ivCheck.setImageResource(R.drawable.ic_uncheck);
    } else {
      ((ActLoginBinding)paramPhoneLoginActivity.getBinding()).ivCheck.setImageResource(R.drawable.ic_check);
    } 
    paramPhoneLoginActivity.isCheck ^= 0x1;
  }
  
  private static final void initListener$lambda$4(PhoneLoginActivity paramPhoneLoginActivity, View paramView) {
    paramPhoneLoginActivity.finish();
  }
  
  private static final void initListener$lambda$5(PhoneLoginActivity paramPhoneLoginActivity, View paramView) {
    if (paramPhoneLoginActivity.isCheck) {
      paramPhoneLoginActivity.captcha();
    } else {
      Context context = (Context)paramPhoneLoginActivity;
      String str = paramPhoneLoginActivity.getString(R.string.check_term_hint);
      Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
      ExtensionsKt.showToast(context, str);
    } 
  }
  
  private static final void initListener$lambda$6(PhoneLoginActivity paramPhoneLoginActivity, View paramView) {
    LinearLayout linearLayout = ((ActLoginBinding)paramPhoneLoginActivity.getBinding()).llOtherLoginFun;
    Intrinsics.checkNotNullExpressionValue(linearLayout, "llOtherLoginFun");
    if (((View)linearLayout).getVisibility() == 0) {
      ((ActLoginBinding)paramPhoneLoginActivity.getBinding()).llOtherLoginFun.setVisibility(8);
    } else {
      ((ActLoginBinding)paramPhoneLoginActivity.getBinding()).llOtherLoginFun.setVisibility(0);
    } 
  }
  
  private static final void initListener$lambda$7(PhoneLoginActivity paramPhoneLoginActivity, View paramView) {
    ExtensionsKt.startActivity((Context)paramPhoneLoginActivity, PasswordLoginActivity.class);
    paramPhoneLoginActivity.finish();
  }
  
  private static final void initListener$lambda$8(PhoneLoginActivity paramPhoneLoginActivity, View paramView) {
    ExtensionsKt.startActivity((Context)paramPhoneLoginActivity, EmailLoginActivity.class);
    paramPhoneLoginActivity.finish();
  }
  
  private final void sendSMS(String paramString) {
    Context context;
    String str = ((ActLoginBinding)getBinding()).etAccount.getText().toString();
    if (Intrinsics.areEqual(str, "")) {
      context = (Context)this;
      String str1 = getString(R.string.account_null_hint);
      Intrinsics.checkNotNullExpressionValue(str1, "getString(...)");
      ExtensionsKt.showToast(context, str1);
      return;
    } 
    HashMap<Object, Object> hashMap1 = new HashMap<>();
    HashMap<Object, Object> hashMap2 = hashMap1;
    hashMap2.put("type", "2");
    hashMap2.put("mobile", str);
    hashMap2.put("imageCode", context);
    hashMap2.put("country", ((ActLoginBinding)getBinding()).countryPicker.getSelectedCountryCode());
    RetrofitManager.INSTANCE.getService().sendSMS(hashMap1).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe((Observer)new PhoneLoginActivity$sendSMS$1(str));
  }
  
  private final void showImgDialog(String paramString) {
    CustomDialog.build().setMaskColor(getColor(R.color.dialogMaskColor)).setCustomView(new PhoneLoginActivity$showImgDialog$1(this, R.layout.dialog_image_verification_input)).show();
  }
  
  private final void startTimer(long paramLong) {
    this.timer = (new PhoneLoginActivity$startTimer$1(this)).start();
  }
  
  public final void enableLogin() {
    ((ActLoginBinding)getBinding()).btnSendCode.setEnabled(true);
    ((ActLoginBinding)getBinding()).btnSendCode.setText(getString(R.string.get_verification_code));
    ((ActLoginBinding)getBinding()).btnSendCode.setBackgroundResource(R.drawable.btn_confirm_shape);
    this.login_error_num = 0;
    MMKV.mmkvWithID("error_login").encode("login_error_num", this.login_error_num);
  }
  
  public final int getLogin_error_num() {
    return this.login_error_num;
  }
  
  public void initData() {}
  
  public void initListener() {
    ((ActLoginBinding)getBinding()).tvSkip.setOnClickListener(new PhoneLoginActivity$$ExternalSyntheticLambda0(this));
    ((ActLoginBinding)getBinding()).term.tvTerm1.setOnClickListener(new PhoneLoginActivity$$ExternalSyntheticLambda1(this));
    ((ActLoginBinding)getBinding()).term.tvTerm2.setOnClickListener(new PhoneLoginActivity$$ExternalSyntheticLambda2(this));
    ClickUtils.applySingleDebouncing((View)((ActLoginBinding)getBinding()).ivCheck, 500L, new PhoneLoginActivity$$ExternalSyntheticLambda3(this));
    ((ActLoginBinding)getBinding()).include3.ivBack.setOnClickListener(new PhoneLoginActivity$$ExternalSyntheticLambda4(this));
    ClickUtils.applySingleDebouncing((View)((ActLoginBinding)getBinding()).btnSendCode, 1000L, new PhoneLoginActivity$$ExternalSyntheticLambda5(this));
    ((ActLoginBinding)getBinding()).llOtherLogin.setOnClickListener(new PhoneLoginActivity$$ExternalSyntheticLambda6(this));
    ((ActLoginBinding)getBinding()).llPwdLogin.setOnClickListener(new PhoneLoginActivity$$ExternalSyntheticLambda7(this));
    ((ActLoginBinding)getBinding()).llEmailLogin.setOnClickListener(new PhoneLoginActivity$$ExternalSyntheticLambda8(this));
  }
  
  public void initView() {
    int i;
    ((ActLoginBinding)getBinding()).include3.tvTitle.setVisibility(8);
    this.isCheck = MMKV.mmkvWithID("term").decodeBool("agree_term", false);
    ImageView imageView = ((ActLoginBinding)getBinding()).ivCheck;
    if (this.isCheck) {
      i = R.drawable.ic_check;
    } else {
      i = R.drawable.ic_uncheck;
    } 
    imageView.setImageResource(i);
    String str = MMKV.mmkvWithID("language").getString("SP_LANGUAGE", MultiLanguages.getSystemLanguage().getLanguage());
    if (str != null) {
      i = str.hashCode();
      if (i != 3246) {
        if (i != 3886 || !str.equals("zh")) {
          ((ActLoginBinding)getBinding()).countryPicker.changeDefaultLanguage(CountryCodePicker.Language.ENGLISH);
          CCPCountry.setDialogTitle(getString(R.string.country_or_region));
          return;
        } 
        ((ActLoginBinding)getBinding()).countryPicker.changeDefaultLanguage(CountryCodePicker.Language.CHINESE_SIMPLIFIED);
        CCPCountry.setDialogTitle(getString(R.string.country_or_region));
      } else {
        if (!str.equals("es")) {
          ((ActLoginBinding)getBinding()).countryPicker.changeDefaultLanguage(CountryCodePicker.Language.ENGLISH);
          CCPCountry.setDialogTitle(getString(R.string.country_or_region));
          return;
        } 
        ((ActLoginBinding)getBinding()).countryPicker.changeDefaultLanguage(CountryCodePicker.Language.SPANISH);
        CCPCountry.setDialogTitle(getString(R.string.country_or_region));
      } 
      return;
    } 
    ((ActLoginBinding)getBinding()).countryPicker.changeDefaultLanguage(CountryCodePicker.Language.ENGLISH);
    CCPCountry.setDialogTitle(getString(R.string.country_or_region));
  }
  
  public final boolean isCheck() {
    return this.isCheck;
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
  
  protected void onResume() {
    super.onResume();
    this.login_error_num = MMKV.mmkvWithID("error_login").decodeInt("login_error_num", 0);
    long l = MMKV.mmkvWithID("error_login").decodeLong("login_error_last_time");
    if (ExtensionsKt.isTimeDifferenceGreaterThanFiveMinutes(l)) {
      ((ActLoginBinding)getBinding()).btnSendCode.setEnabled(true);
      ((ActLoginBinding)getBinding()).btnSendCode.setBackgroundResource(R.drawable.btn_confirm_shape);
    } else {
      ((ActLoginBinding)getBinding()).btnSendCode.setEnabled(false);
      ((ActLoginBinding)getBinding()).btnSendCode.setBackgroundResource(R.drawable.btn_grey_shape_solid);
      startTimer(l + 300000L - System.currentTimeMillis());
    } 
  }
  
  public final void setCheck(boolean paramBoolean) {
    this.isCheck = paramBoolean;
  }
  
  public final void setLogin_error_num(int paramInt) {
    this.login_error_num = paramInt;
  }
  
  @Metadata(d1 = {"\000%\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\002\b\002\n\002\030\002\n\002\b\003*\001\000\b\n\030\0002\n\022\006\022\004\030\0010\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\006H\024J\020\020\007\032\0020\0042\006\020\b\032\0020\tH\026J\022\020\n\032\0020\0042\b\020\013\032\004\030\0010\002H\025¨\006\f"}, d2 = {"com/ltwoo/estep/module/login/PhoneLoginActivity$captcha$1", "Lcom/ltwoo/estep/base/RxSubscriber;", "Lcom/ltwoo/estep/base/BaseBean;", "_onError", "", "message", "", "onSubscribe", "d", "Lio/reactivex/rxjava3/disposables/Disposable;", "_onNext", "t", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class PhoneLoginActivity$captcha$1 extends RxSubscriber<BaseBean> {
    final PhoneLoginActivity this$0;
    
    PhoneLoginActivity$captcha$1() {
      super((Context)param1PhoneLoginActivity, true);
    }
    
    protected void _onError(String param1String) {}
    
    protected void _onNext(BaseBean param1BaseBean) {
      if (param1BaseBean != null) {
        String str;
        Context context;
        PhoneLoginActivity phoneLoginActivity = PhoneLoginActivity.this;
        int i = param1BaseBean.code;
        if (i != 200) {
          Context context1;
          String str1;
          if (i != 202) {
            context1 = (Context)phoneLoginActivity;
            str1 = phoneLoginActivity.getString(R.string.fail);
            Intrinsics.checkNotNullExpressionValue(str1, "getString(...)");
            ExtensionsKt.showToast(context1, str1);
          } else {
            context = (Context)str1;
            str = ((BaseBean)context1).msg;
            Intrinsics.checkNotNullExpressionValue(str, "msg");
            ExtensionsKt.showToast(context, str);
          } 
        } else {
          context.showImgDialog(((BaseBean)str).data.toString());
        } 
      } 
    }
    
    public void onSubscribe(Disposable param1Disposable) {
      Intrinsics.checkNotNullParameter(param1Disposable, "d");
    }
  }
  
  @Metadata(d1 = {"\000%\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\002\b\002\n\002\030\002\n\002\b\003*\001\000\b\n\030\0002\n\022\006\022\004\030\0010\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\006H\024J\020\020\007\032\0020\0042\006\020\b\032\0020\tH\026J\022\020\n\032\0020\0042\b\020\013\032\004\030\0010\002H\025¨\006\f"}, d2 = {"com/ltwoo/estep/module/login/PhoneLoginActivity$sendSMS$1", "Lcom/ltwoo/estep/base/RxSubscriber;", "Lcom/ltwoo/estep/module/mine/setting/SentObtainBean;", "_onError", "", "message", "", "onSubscribe", "d", "Lio/reactivex/rxjava3/disposables/Disposable;", "_onNext", "t", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class PhoneLoginActivity$sendSMS$1 extends RxSubscriber<SentObtainBean> {
    final String $account;
    
    final PhoneLoginActivity this$0;
    
    PhoneLoginActivity$sendSMS$1(String param1String) {
      super((Context)param1PhoneLoginActivity, true);
    }
    
    protected void _onError(String param1String) {}
    
    protected void _onNext(SentObtainBean param1SentObtainBean) {
      if (param1SentObtainBean != null) {
        Context context;
        PhoneLoginActivity phoneLoginActivity = PhoneLoginActivity.this;
        String str = this.$account;
        int i = param1SentObtainBean.code;
        if (i != 200) {
          Context context1;
          String str1;
          if (i != 202) {
            context1 = (Context)phoneLoginActivity;
            str1 = phoneLoginActivity.getString(R.string.fail);
            Intrinsics.checkNotNullExpressionValue(str1, "getString(...)");
            ExtensionsKt.showToast(context1, str1);
          } else {
            context = (Context)str1;
            String str2 = ((SentObtainBean)context1).msg;
            Intrinsics.checkNotNullExpressionValue(str2, "msg");
            ExtensionsKt.showToast(context, str2);
          } 
        } else {
          Context context1 = context;
          String str1 = context.getString(R.string.send_success);
          Intrinsics.checkNotNullExpressionValue(str1, "getString(...)");
          ExtensionsKt.showToast(context1, str1);
          context.startActivity((new Intent(context1, InputVerifyActivity.class)).putExtra("type", "mobile").putExtra("mobile", str).putExtra("country", (PhoneLoginActivity.access$getBinding((PhoneLoginActivity)context)).countryPicker.getSelectedCountryCode()));
        } 
      } 
    }
    
    public void onSubscribe(Disposable param1Disposable) {
      Intrinsics.checkNotNullParameter(param1Disposable, "d");
    }
  }
  
  @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/module/login/PhoneLoginActivity$showImgDialog$1", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "dialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class PhoneLoginActivity$showImgDialog$1 extends OnBindView<CustomDialog> {
    final String $base64Img;
    
    final PhoneLoginActivity this$0;
    
    PhoneLoginActivity$showImgDialog$1(PhoneLoginActivity param1PhoneLoginActivity, int param1Int) {
      super(param1Int);
    }
    
    private static final void onBind$lambda$2$lambda$0(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
    }
    
    private static final void onBind$lambda$2$lambda$1(EditText param1EditText, PhoneLoginActivity param1PhoneLoginActivity, CustomDialog param1CustomDialog, View param1View) {
      Context context;
      String str;
      if (param1EditText.getText().toString().length() == 0) {
        context = (Context)param1PhoneLoginActivity;
        str = param1PhoneLoginActivity.getString(R.string.please_enter_the_verification_code);
        Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
        ExtensionsKt.showToast(context, str);
        return;
      } 
      str.sendSMS(context.getText().toString());
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
    }
    
    public void onBind(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1View);
      String str = this.$base64Img;
      PhoneLoginActivity phoneLoginActivity = PhoneLoginActivity.this;
      ImageView imageView = (ImageView)param1View.findViewById(R.id.iv_code);
      byte[] arrayOfByte = Base64.decode(str, 0);
      Intrinsics.checkNotNullExpressionValue(arrayOfByte, "decode(...)");
      Bitmap bitmap = BitmapFactory.decodeByteArray(arrayOfByte, 0, arrayOfByte.length);
      Glide.with((FragmentActivity)phoneLoginActivity).load(bitmap).into(imageView);
      EditText editText = (EditText)param1View.findViewById(R.id.et_content);
      ((TextView)param1View.findViewById(R.id.tv_cancel)).setOnClickListener(new PhoneLoginActivity$showImgDialog$1$$ExternalSyntheticLambda0(param1CustomDialog));
      ((TextView)param1View.findViewById(R.id.tv_ok)).setOnClickListener(new PhoneLoginActivity$showImgDialog$1$$ExternalSyntheticLambda1(editText, phoneLoginActivity, param1CustomDialog));
    }
  }
  
  @Metadata(d1 = {"\000\031\n\000\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\t\n\002\b\002*\001\000\b\n\030\0002\0020\001J\020\020\002\032\0020\0032\006\020\004\032\0020\005H\026J\b\020\006\032\0020\003H\026¨\006\007"}, d2 = {"com/ltwoo/estep/module/login/PhoneLoginActivity$startTimer$1", "Landroid/os/CountDownTimer;", "onTick", "", "millisUntilFinished", "", "onFinish", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class PhoneLoginActivity$startTimer$1 extends CountDownTimer {
    final PhoneLoginActivity this$0;
    
    PhoneLoginActivity$startTimer$1(PhoneLoginActivity param1PhoneLoginActivity) {
      super(param1Long, 1000L);
    }
    
    public void onFinish() {
      PhoneLoginActivity.this.enableLogin();
    }
    
    public void onTick(long param1Long) {
      TextView textView = (PhoneLoginActivity.access$getBinding(PhoneLoginActivity.this)).btnSendCode;
      param1Long /= 1000L;
      textView.setText(param1Long + " s");
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\module\login\PhoneLoginActivity.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */