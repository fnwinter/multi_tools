package com.ltwoo.estep.module.mine.setting;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.util.Base64;
import android.view.View;
import android.widget.EditText;
import android.widget.ImageView;
import android.widget.TextView;
import androidx.fragment.app.FragmentActivity;
import com.blankj.utilcode.util.ClickUtils;
import com.blankj.utilcode.util.KeyboardUtils;
import com.bumptech.glide.Glide;
import com.hbb20.CCPCountry;
import com.hbb20.CountryCodePicker;
import com.hjq.language.MultiLanguages;
import com.kongzue.dialogx.dialogs.CustomDialog;
import com.kongzue.dialogx.interfaces.OnBindView;
import com.ltwoo.estep.R;
import com.ltwoo.estep.api.RetrofitManager;
import com.ltwoo.estep.base.BaseBean;
import com.ltwoo.estep.base.BaseBindingActivity;
import com.ltwoo.estep.base.RxSubscriber;
import com.ltwoo.estep.databinding.ActResetpasswordBinding;
import com.ltwoo.estep.utils.ExtensionsKt;
import com.ltwoo.estep.utils.RxTimerUtil;
import com.tencent.mmkv.MMKV;
import com.wynsbin.vciv.VerificationCodeInputView;
import io.reactivex.rxjava3.android.schedulers.AndroidSchedulers;
import io.reactivex.rxjava3.core.Observer;
import io.reactivex.rxjava3.disposables.Disposable;
import io.reactivex.rxjava3.schedulers.Schedulers;
import java.util.HashMap;
import kotlin.Metadata;
import kotlin.Pair;
import kotlin.TuplesKt;
import kotlin.collections.MapsKt;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.Ref;

@Metadata(d1 = {"\000 \n\002\030\002\n\002\030\002\n\002\030\002\n\002\b\003\n\002\020\016\n\002\b\002\n\002\020\002\n\002\b\t\030\0002\b\022\004\022\0020\0020\001B\007¢\006\004\b\003\020\004J\b\020\b\032\0020\tH\026J\b\020\n\032\0020\tH\026J\b\020\013\032\0020\tH\027J\b\020\f\032\0020\tH\002J\020\020\r\032\0020\t2\006\020\016\032\0020\006H\002J\020\020\017\032\0020\t2\006\020\020\032\0020\006H\002J\020\020\021\032\0020\t2\006\020\005\032\0020\006H\002R\016\020\005\032\0020\006X\016¢\006\002\n\000R\016\020\007\032\0020\006X\016¢\006\002\n\000¨\006\022"}, d2 = {"Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity;", "Lcom/ltwoo/estep/base/BaseBindingActivity;", "Lcom/ltwoo/estep/databinding/ActResetpasswordBinding;", "<init>", "()V", "vid", "", "smsCode", "initData", "", "initView", "initListener", "captcha", "showImgDialog", "base64Img", "sendSMS", "imgCode", "smsCheck", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
public final class ResetPasswordActivity extends BaseBindingActivity<ActResetpasswordBinding> {
  private String smsCode = "";
  
  private String vid = "";
  
  private final void captcha() {
    Context context;
    String str = ((ActResetpasswordBinding)getBinding()).etAccount.getText().toString();
    if (Intrinsics.areEqual(str, "")) {
      context = (Context)this;
      String str1 = getString(R.string.account_null_hint);
      Intrinsics.checkNotNullExpressionValue(str1, "getString(...)");
      ExtensionsKt.showToast(context, str1);
      return;
    } 
    HashMap<Object, Object> hashMap = new HashMap<>();
    hashMap.put("mobile", context);
    RetrofitManager.INSTANCE.getService().captcha(hashMap).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe((Observer)new ResetPasswordActivity$captcha$1());
  }
  
  private static final void initListener$lambda$0(ResetPasswordActivity paramResetPasswordActivity, View paramView) {
    paramResetPasswordActivity.finish();
  }
  
  private static final void initListener$lambda$1(ResetPasswordActivity paramResetPasswordActivity, View paramView) {
    paramResetPasswordActivity.smsCheck(paramResetPasswordActivity.vid);
  }
  
  private static final void initListener$lambda$2(ResetPasswordActivity paramResetPasswordActivity, View paramView) {
    paramResetPasswordActivity.captcha();
  }
  
  private final void sendSMS(String paramString) {
    Context context;
    String str = ((ActResetpasswordBinding)getBinding()).etAccount.getText().toString();
    if (Intrinsics.areEqual(str, "")) {
      context = (Context)this;
      String str1 = getString(R.string.account_null_hint);
      Intrinsics.checkNotNullExpressionValue(str1, "getString(...)");
      ExtensionsKt.showToast(context, str1);
      return;
    } 
    HashMap<Object, Object> hashMap1 = new HashMap<>();
    HashMap<Object, Object> hashMap2 = hashMap1;
    hashMap2.put("type", "3");
    hashMap2.put("mobile", str);
    hashMap2.put("imageCode", context);
    hashMap2.put("country", ((ActResetpasswordBinding)getBinding()).countryPicker.getSelectedCountryCode());
    RetrofitManager.INSTANCE.getService().sendSMS(hashMap1).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe((Observer)new ResetPasswordActivity$sendSMS$1());
  }
  
  private final void showImgDialog(String paramString) {
    CustomDialog.build().setMaskColor(getColor(R.color.dialogMaskColor)).setCustomView(new ResetPasswordActivity$showImgDialog$1(this, R.layout.dialog_image_verification_input)).show();
  }
  
  private final void smsCheck(String paramString) {
    RetrofitManager.INSTANCE.getService().smsCheck(MapsKt.hashMapOf(new Pair[] { TuplesKt.to("vid", paramString), TuplesKt.to("code", this.smsCode) })).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe((Observer)new ResetPasswordActivity$smsCheck$1());
  }
  
  public void initData() {}
  
  public void initListener() {
    ((ActResetpasswordBinding)getBinding()).include3.ivBack.setOnClickListener(new ResetPasswordActivity$$ExternalSyntheticLambda0(this));
    ((ActResetpasswordBinding)getBinding()).btnConfirm.setOnClickListener(new ResetPasswordActivity$$ExternalSyntheticLambda1(this));
    ClickUtils.applySingleDebouncing((View)((ActResetpasswordBinding)getBinding()).btnSendCode, 1000L, new ResetPasswordActivity$$ExternalSyntheticLambda2(this));
    ((ActResetpasswordBinding)getBinding()).mCodeView.setOnInputListener(new ResetPasswordActivity$initListener$4());
  }
  
  public void initView() {
    ((ActResetpasswordBinding)getBinding()).include3.tvTitle.setText(getString(R.string.reset_password));
    String str = MMKV.mmkvWithID("language").getString("SP_LANGUAGE", MultiLanguages.getSystemLanguage().getLanguage());
    if (str != null) {
      int i = str.hashCode();
      if (i != 3246) {
        if (i != 3886 || !str.equals("zh")) {
          ((ActResetpasswordBinding)getBinding()).countryPicker.changeDefaultLanguage(CountryCodePicker.Language.ENGLISH);
          CCPCountry.setDialogTitle(getString(R.string.country_or_region));
          return;
        } 
        ((ActResetpasswordBinding)getBinding()).countryPicker.changeDefaultLanguage(CountryCodePicker.Language.CHINESE_SIMPLIFIED);
        CCPCountry.setDialogTitle(getString(R.string.country_or_region));
      } else {
        if (!str.equals("es")) {
          ((ActResetpasswordBinding)getBinding()).countryPicker.changeDefaultLanguage(CountryCodePicker.Language.ENGLISH);
          CCPCountry.setDialogTitle(getString(R.string.country_or_region));
          return;
        } 
        ((ActResetpasswordBinding)getBinding()).countryPicker.changeDefaultLanguage(CountryCodePicker.Language.SPANISH);
        CCPCountry.setDialogTitle(getString(R.string.country_or_region));
      } 
      return;
    } 
    ((ActResetpasswordBinding)getBinding()).countryPicker.changeDefaultLanguage(CountryCodePicker.Language.ENGLISH);
    CCPCountry.setDialogTitle(getString(R.string.country_or_region));
  }
  
  @Metadata(d1 = {"\000%\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\002\b\002\n\002\030\002\n\002\b\003*\001\000\b\n\030\0002\n\022\006\022\004\030\0010\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\006H\024J\020\020\007\032\0020\0042\006\020\b\032\0020\tH\026J\022\020\n\032\0020\0042\b\020\013\032\004\030\0010\002H\025¨\006\f"}, d2 = {"com/ltwoo/estep/module/mine/setting/ResetPasswordActivity$captcha$1", "Lcom/ltwoo/estep/base/RxSubscriber;", "Lcom/ltwoo/estep/base/BaseBean;", "_onError", "", "message", "", "onSubscribe", "d", "Lio/reactivex/rxjava3/disposables/Disposable;", "_onNext", "t", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class ResetPasswordActivity$captcha$1 extends RxSubscriber<BaseBean> {
    final ResetPasswordActivity this$0;
    
    ResetPasswordActivity$captcha$1() {
      super((Context)param1ResetPasswordActivity, true);
    }
    
    protected void _onError(String param1String) {}
    
    protected void _onNext(BaseBean param1BaseBean) {
      if (param1BaseBean != null) {
        String str;
        Context context;
        ResetPasswordActivity resetPasswordActivity = ResetPasswordActivity.this;
        int i = param1BaseBean.code;
        if (i != 200) {
          Context context1;
          String str1;
          if (i != 202) {
            context1 = (Context)resetPasswordActivity;
            str1 = resetPasswordActivity.getString(R.string.fail);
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
  
  @Metadata(d1 = {"\000\031\n\000\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\002\b\002*\001\000\b\n\030\0002\0020\001J\020\020\002\032\0020\0032\006\020\004\032\0020\005H\026J\b\020\006\032\0020\003H\026¨\006\007"}, d2 = {"com/ltwoo/estep/module/mine/setting/ResetPasswordActivity$initListener$4", "Lcom/wynsbin/vciv/VerificationCodeInputView$OnInputListener;", "onComplete", "", "code", "", "onInput", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class ResetPasswordActivity$initListener$4 implements VerificationCodeInputView.OnInputListener {
    final ResetPasswordActivity this$0;
    
    public void onComplete(String param1String) {
      Intrinsics.checkNotNullParameter(param1String, "code");
      KeyboardUtils.hideSoftInput((Activity)ResetPasswordActivity.this);
      (ResetPasswordActivity.access$getBinding(ResetPasswordActivity.this)).btnConfirm.setEnabled(true);
      (ResetPasswordActivity.access$getBinding(ResetPasswordActivity.this)).btnConfirm.setBackgroundResource(R.drawable.btn_confirm_shape);
      ResetPasswordActivity.this.smsCode = param1String;
    }
    
    public void onInput() {}
  }
  
  @Metadata(d1 = {"\000%\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\002\b\002\n\002\030\002\n\002\b\003*\001\000\b\n\030\0002\n\022\006\022\004\030\0010\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\006H\024J\020\020\007\032\0020\0042\006\020\b\032\0020\tH\026J\022\020\n\032\0020\0042\b\020\013\032\004\030\0010\002H\025¨\006\f"}, d2 = {"com/ltwoo/estep/module/mine/setting/ResetPasswordActivity$sendSMS$1", "Lcom/ltwoo/estep/base/RxSubscriber;", "Lcom/ltwoo/estep/module/mine/setting/SentObtainBean;", "_onError", "", "message", "", "onSubscribe", "d", "Lio/reactivex/rxjava3/disposables/Disposable;", "_onNext", "t", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class ResetPasswordActivity$sendSMS$1 extends RxSubscriber<SentObtainBean> {
    final ResetPasswordActivity this$0;
    
    ResetPasswordActivity$sendSMS$1() {
      super((Context)param1ResetPasswordActivity, true);
    }
    
    private static final void _onNext$lambda$1$lambda$0(Ref.IntRef param1IntRef, ResetPasswordActivity param1ResetPasswordActivity) {
      param1IntRef.element--;
      (ResetPasswordActivity.access$getBinding(param1ResetPasswordActivity)).btnSendCode.setEnabled(false);
      TextView textView = (ResetPasswordActivity.access$getBinding(param1ResetPasswordActivity)).btnSendCode;
      int i = param1IntRef.element;
      textView.setText(i + "s");
      if (param1IntRef.element == 0) {
        (ResetPasswordActivity.access$getBinding(param1ResetPasswordActivity)).btnSendCode.setEnabled(true);
        (ResetPasswordActivity.access$getBinding(param1ResetPasswordActivity)).btnSendCode.setText(param1ResetPasswordActivity.getString(R.string.get_verification_code));
        RxTimerUtil.cancel();
      } 
    }
    
    protected void _onError(String param1String) {}
    
    protected void _onNext(SentObtainBean param1SentObtainBean) {
      if (param1SentObtainBean != null) {
        ResetPasswordActivity resetPasswordActivity = ResetPasswordActivity.this;
        if (param1SentObtainBean.code == 200) {
          Context context = (Context)resetPasswordActivity;
          String str = resetPasswordActivity.getString(R.string.send_success);
          Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
          ExtensionsKt.showToast(context, str);
          resetPasswordActivity.vid = String.valueOf(param1SentObtainBean.data.vid);
          Ref.IntRef intRef = new Ref.IntRef();
          intRef.element = 60;
          RxTimerUtil.interval(1000L, new ResetPasswordActivity$sendSMS$1$$ExternalSyntheticLambda0(intRef, resetPasswordActivity));
        } else {
          Context context = (Context)resetPasswordActivity;
          String str = resetPasswordActivity.getString(R.string.fail);
          Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
          ExtensionsKt.showToast(context, str);
        } 
      } 
    }
    
    public void onSubscribe(Disposable param1Disposable) {
      Intrinsics.checkNotNullParameter(param1Disposable, "d");
    }
  }
  
  @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/module/mine/setting/ResetPasswordActivity$showImgDialog$1", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "dialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class ResetPasswordActivity$showImgDialog$1 extends OnBindView<CustomDialog> {
    final String $base64Img;
    
    final ResetPasswordActivity this$0;
    
    ResetPasswordActivity$showImgDialog$1(ResetPasswordActivity param1ResetPasswordActivity, int param1Int) {
      super(param1Int);
    }
    
    private static final void onBind$lambda$2$lambda$0(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
    }
    
    private static final void onBind$lambda$2$lambda$1(EditText param1EditText, ResetPasswordActivity param1ResetPasswordActivity, CustomDialog param1CustomDialog, View param1View) {
      Context context;
      String str;
      if (param1EditText.getText().toString().length() == 0) {
        context = (Context)param1ResetPasswordActivity;
        str = param1ResetPasswordActivity.getString(R.string.please_enter_the_verification_code);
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
      ResetPasswordActivity resetPasswordActivity = ResetPasswordActivity.this;
      ImageView imageView = (ImageView)param1View.findViewById(R.id.iv_code);
      byte[] arrayOfByte = Base64.decode(str, 0);
      Intrinsics.checkNotNullExpressionValue(arrayOfByte, "decode(...)");
      Bitmap bitmap = BitmapFactory.decodeByteArray(arrayOfByte, 0, arrayOfByte.length);
      Glide.with((FragmentActivity)resetPasswordActivity).load(bitmap).into(imageView);
      EditText editText = (EditText)param1View.findViewById(R.id.et_content);
      ((TextView)param1View.findViewById(R.id.tv_cancel)).setOnClickListener(new ResetPasswordActivity$showImgDialog$1$$ExternalSyntheticLambda0(param1CustomDialog));
      ((TextView)param1View.findViewById(R.id.tv_ok)).setOnClickListener(new ResetPasswordActivity$showImgDialog$1$$ExternalSyntheticLambda1(editText, resetPasswordActivity, param1CustomDialog));
    }
  }
  
  @Metadata(d1 = {"\000%\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\002\b\002\n\002\030\002\n\002\b\003*\001\000\b\n\030\0002\n\022\006\022\004\030\0010\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\006H\024J\020\020\007\032\0020\0042\006\020\b\032\0020\tH\026J\022\020\n\032\0020\0042\b\020\013\032\004\030\0010\002H\025¨\006\f"}, d2 = {"com/ltwoo/estep/module/mine/setting/ResetPasswordActivity$smsCheck$1", "Lcom/ltwoo/estep/base/RxSubscriber;", "Lcom/ltwoo/estep/base/BaseBean;", "_onError", "", "message", "", "onSubscribe", "d", "Lio/reactivex/rxjava3/disposables/Disposable;", "_onNext", "t", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class ResetPasswordActivity$smsCheck$1 extends RxSubscriber<BaseBean> {
    final ResetPasswordActivity this$0;
    
    ResetPasswordActivity$smsCheck$1() {
      super((Context)param1ResetPasswordActivity, true);
    }
    
    protected void _onError(String param1String) {}
    
    protected void _onNext(BaseBean param1BaseBean) {
      if (param1BaseBean != null) {
        Object object;
        ResetPasswordActivity resetPasswordActivity = ResetPasswordActivity.this;
        if (param1BaseBean.code == 200) {
          object = param1BaseBean.data;
          Intrinsics.checkNotNull(object, "null cannot be cast to non-null type kotlin.String");
          object = object;
          resetPasswordActivity.startActivity((new Intent((Context)resetPasswordActivity, ResetPasswordActivity2.class)).putExtra("smsToken", (String)object));
        } else {
          ExtensionsKt.showToast((Context)resetPasswordActivity, ((BaseBean)object).msg.toString());
        } 
      } 
    }
    
    public void onSubscribe(Disposable param1Disposable) {
      Intrinsics.checkNotNullParameter(param1Disposable, "d");
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\module\mine\setting\ResetPasswordActivity.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */