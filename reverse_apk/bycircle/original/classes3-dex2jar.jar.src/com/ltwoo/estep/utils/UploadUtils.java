package com.ltwoo.estep.utils;

import android.content.Context;
import com.ltwoo.estep.api.RetrofitManager;
import com.ltwoo.estep.base.RxSubscriber;
import com.ltwoo.estep.base.UploadBean;
import com.ltwoo.estep.base.UploadMultipleFileBean;
import com.tencent.mmkv.MMKV;
import io.reactivex.rxjava3.android.schedulers.AndroidSchedulers;
import io.reactivex.rxjava3.core.Observer;
import io.reactivex.rxjava3.disposables.Disposable;
import io.reactivex.rxjava3.schedulers.Schedulers;
import java.io.File;
import java.util.List;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.internal.Intrinsics;
import okhttp3.MediaType;
import okhttp3.MultipartBody;
import okhttp3.RequestBody;

@Metadata(d1 = {"\000@\n\002\030\002\n\002\020\000\n\002\b\003\n\002\020\002\n\000\n\002\030\002\n\000\n\002\030\002\n\000\n\002\020\016\n\000\n\002\030\002\n\002\030\002\n\002\b\002\n\002\020!\n\000\n\002\030\002\n\002\030\002\n\000\bÆ\002\030\0002\0020\001B\t\b\002¢\006\004\b\002\020\003J2\020\004\032\0020\0052\006\020\006\032\0020\0072\006\020\b\032\0020\t2\006\020\n\032\0020\0132\022\020\f\032\016\022\004\022\0020\016\022\004\022\0020\0050\rJ*\020\017\032\0020\0052\f\020\020\032\b\022\004\022\0020\t0\0212\006\020\n\032\0020\0132\f\020\022\032\b\022\004\022\0020\0240\023¨\006\025"}, d2 = {"Lcom/ltwoo/estep/utils/UploadUtils;", "", "<init>", "()V", "uploadFile", "", "context", "Landroid/content/Context;", "file", "Ljava/io/File;", "type", "", "onSuccess", "Lkotlin/Function1;", "Lcom/ltwoo/estep/base/UploadBean;", "uploadMultipleFile", "files", "", "callback", "Lcom/ltwoo/estep/base/RxSubscriber;", "Lcom/ltwoo/estep/base/UploadMultipleFileBean;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
public final class UploadUtils {
  public static final UploadUtils INSTANCE = new UploadUtils();
  
  public final void uploadFile(Context paramContext, File paramFile, String paramString, Function1<? super UploadBean, Unit> paramFunction1) {
    Intrinsics.checkNotNullParameter(paramContext, "context");
    Intrinsics.checkNotNullParameter(paramFile, "file");
    Intrinsics.checkNotNullParameter(paramString, "type");
    Intrinsics.checkNotNullParameter(paramFunction1, "onSuccess");
    MultipartBody.Builder builder = new MultipartBody.Builder(null, 1, null);
    builder.setType(MultipartBody.FORM);
    builder.addFormDataPart("type", paramString);
    builder.addPart(MultipartBody.Part.Companion.createFormData("file", paramFile.getName(), RequestBody.Companion.create(paramFile, MediaType.Companion.parse("multipart/form-data"))));
    MMKV mMKV = MMKV.defaultMMKV();
    Intrinsics.checkNotNullExpressionValue(mMKV, "defaultMMKV(...)");
    if (mMKV.containsKey("token")) {
      String str = mMKV.decodeString("token");
      Intrinsics.checkNotNull(str);
      builder.addFormDataPart("token", str);
    } 
    builder.addFormDataPart("channel", "1");
    if (mMKV.containsKey("login_code")) {
      String str = mMKV.decodeString("login_code");
      Intrinsics.checkNotNull(str);
      builder.addFormDataPart("loginCode", str);
    } 
    RetrofitManager.INSTANCE.getService().upload(builder.build().parts()).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe((Observer)new UploadUtils$uploadFile$1(paramContext, paramFunction1));
  }
  
  public final void uploadMultipleFile(List<File> paramList, String paramString, RxSubscriber<UploadMultipleFileBean> paramRxSubscriber) {
    Intrinsics.checkNotNullParameter(paramList, "files");
    Intrinsics.checkNotNullParameter(paramString, "type");
    Intrinsics.checkNotNullParameter(paramRxSubscriber, "callback");
    MultipartBody.Builder builder = new MultipartBody.Builder(null, 1, null);
    builder.setType(MultipartBody.FORM);
    builder.addFormDataPart("type", paramString);
    int i = paramList.size();
    for (byte b = 0; b < i; b++) {
      RequestBody requestBody = RequestBody.Companion.create(MediaType.Companion.parse("multipart/form-data"), paramList.get(b));
      builder.addPart(MultipartBody.Part.Companion.createFormData("files", ((File)paramList.get(b)).getName(), requestBody));
    } 
    MMKV mMKV = MMKV.defaultMMKV();
    Intrinsics.checkNotNullExpressionValue(mMKV, "defaultMMKV(...)");
    if (mMKV.containsKey("token")) {
      String str = mMKV.decodeString("token");
      Intrinsics.checkNotNull(str);
      builder.addFormDataPart("token", str);
    } 
    builder.addFormDataPart("channel", "1");
    if (mMKV.containsKey("login_code")) {
      String str = mMKV.decodeString("login_code");
      Intrinsics.checkNotNull(str);
      builder.addFormDataPart("loginCode", str);
    } 
    RetrofitManager.INSTANCE.getService().multipleUploads(builder.build().parts()).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe((Observer)paramRxSubscriber);
  }
  
  @Metadata(d1 = {"\000#\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\000\n\002\030\002\n\002\b\004\n\002\020\016\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\020\020\003\032\0020\0042\006\020\005\032\0020\006H\026J\022\020\007\032\0020\0042\b\020\b\032\004\030\0010\002H\024J\022\020\t\032\0020\0042\b\020\n\032\004\030\0010\013H\024¨\006\f"}, d2 = {"com/ltwoo/estep/utils/UploadUtils$uploadFile$1", "Lcom/ltwoo/estep/base/RxSubscriber;", "Lcom/ltwoo/estep/base/UploadBean;", "onSubscribe", "", "d", "Lio/reactivex/rxjava3/disposables/Disposable;", "_onNext", "t", "_onError", "message", "", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class UploadUtils$uploadFile$1 extends RxSubscriber<UploadBean> {
    final Function1<UploadBean, Unit> $onSuccess;
    
    UploadUtils$uploadFile$1(Context param1Context, Function1<? super UploadBean, Unit> param1Function1) {
      super(param1Context, true);
    }
    
    protected void _onError(String param1String) {}
    
    protected void _onNext(UploadBean param1UploadBean) {
      if (param1UploadBean != null)
        this.$onSuccess.invoke(param1UploadBean); 
    }
    
    public void onSubscribe(Disposable param1Disposable) {
      Intrinsics.checkNotNullParameter(param1Disposable, "d");
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\este\\utils\UploadUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */