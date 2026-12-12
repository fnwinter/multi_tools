package com.ltwoo.estep.module.mine.feedback;

import android.app.Activity;
import android.content.Context;
import android.view.View;
import androidx.recyclerview.widget.GridLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import com.blankj.utilcode.util.EncodeUtils;
import com.ltwoo.estep.R;
import com.ltwoo.estep.api.RetrofitManager;
import com.ltwoo.estep.base.BaseBean;
import com.ltwoo.estep.base.BaseBindingActivity;
import com.ltwoo.estep.base.RxSubscriber;
import com.ltwoo.estep.base.UploadMultipleFileBean;
import com.ltwoo.estep.databinding.ActFeedbackBinding;
import com.ltwoo.estep.module.mine.setting.SelectPictureAdapter;
import com.ltwoo.estep.utils.ExtensionsKt;
import com.ltwoo.estep.utils.UploadUtils;
import com.luck.picture.lib.entity.LocalMedia;
import io.reactivex.rxjava3.android.schedulers.AndroidSchedulers;
import io.reactivex.rxjava3.core.Observer;
import io.reactivex.rxjava3.disposables.Disposable;
import io.reactivex.rxjava3.schedulers.Schedulers;
import java.io.File;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import kotlin.Metadata;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;

@Metadata(d1 = {"\0000\n\002\030\002\n\002\030\002\n\002\030\002\n\002\b\003\n\002\030\002\n\000\n\002\020!\n\002\030\002\n\000\n\002\020\002\n\002\b\005\n\002\020\016\n\002\b\002\030\0002\b\022\004\022\0020\0020\001B\007¢\006\004\b\003\020\004J\b\020\n\032\0020\013H\026J\b\020\f\032\0020\013H\026J\026\020\r\032\0020\0132\f\020\016\032\b\022\004\022\0020\t0\bH\002J\020\020\017\032\0020\0132\006\020\020\032\0020\021H\002J\b\020\022\032\0020\013H\026R\016\020\005\032\0020\006X.¢\006\002\n\000R\024\020\007\032\b\022\004\022\0020\t0\bX\016¢\006\002\n\000¨\006\023"}, d2 = {"Lcom/ltwoo/estep/module/mine/feedback/FeedbackActivity;", "Lcom/ltwoo/estep/base/BaseBindingActivity;", "Lcom/ltwoo/estep/databinding/ActFeedbackBinding;", "<init>", "()V", "mAdapter", "Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter;", "mLocalMedia", "", "Lcom/luck/picture/lib/entity/LocalMedia;", "initData", "", "initView", "uploadPic", "list", "feedback", "picUrls", "", "initListener", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
public final class FeedbackActivity extends BaseBindingActivity<ActFeedbackBinding> {
  private SelectPictureAdapter mAdapter;
  
  private List<LocalMedia> mLocalMedia = new ArrayList<>();
  
  private final void feedback(String paramString) {
    String str;
    HashMap<Object, Object> hashMap = new HashMap<>();
    if (!Intrinsics.areEqual(paramString, ""))
      hashMap.put("img", paramString); 
    if (!Intrinsics.areEqual(((ActFeedbackBinding)getBinding()).etPhone.getText().toString(), ""))
      hashMap.put("mobile", ((ActFeedbackBinding)getBinding()).etPhone.getText().toString()); 
    if (Intrinsics.areEqual(((ActFeedbackBinding)getBinding()).etFeedbackContent.getText().toString(), "")) {
      Context context = (Context)this;
      str = getString(R.string.enter_feedback_content_hint);
      Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
      ExtensionsKt.showToast(context, str);
      return;
    } 
    ((Map<String, String>)str).put("content", EncodeUtils.base64Encode2String(StringsKt.encodeToByteArray(((ActFeedbackBinding)getBinding()).etFeedbackContent.getText().toString())));
    RetrofitManager.INSTANCE.getService().feedback((HashMap)str).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe((Observer)new FeedbackActivity$feedback$1());
  }
  
  private static final void initListener$lambda$1(FeedbackActivity paramFeedbackActivity, View paramView) {
    ExtensionsKt.startActivity((Context)paramFeedbackActivity, FeedbackListActivity.class);
  }
  
  private static final void initListener$lambda$2(FeedbackActivity paramFeedbackActivity, View paramView) {
    paramFeedbackActivity.finish();
  }
  
  private static final void initListener$lambda$3(FeedbackActivity paramFeedbackActivity, View paramView) {
    if (paramFeedbackActivity.mLocalMedia.isEmpty()) {
      paramFeedbackActivity.feedback("");
    } else {
      paramFeedbackActivity.uploadPic(paramFeedbackActivity.mLocalMedia);
    } 
  }
  
  private final void uploadPic(List<LocalMedia> paramList) {
    ArrayList<File> arrayList = new ArrayList();
    Iterator<LocalMedia> iterator = paramList.iterator();
    while (iterator.hasNext())
      arrayList.add(new File(((LocalMedia)iterator.next()).getCompressPath())); 
    UploadUtils.INSTANCE.uploadMultipleFile(arrayList, "3", new FeedbackActivity$uploadPic$2());
  }
  
  public void initData() {}
  
  public void initListener() {
    ((ActFeedbackBinding)getBinding()).historicalFeedback.setOnClickListener(new FeedbackActivity$$ExternalSyntheticLambda0(this));
    ((ActFeedbackBinding)getBinding()).include6.ivBack.setOnClickListener(new FeedbackActivity$$ExternalSyntheticLambda1(this));
    ((ActFeedbackBinding)getBinding()).feedbackSubmit.setOnClickListener(new FeedbackActivity$$ExternalSyntheticLambda2(this));
  }
  
  public void initView() {
    ((ActFeedbackBinding)getBinding()).include6.tvTitle.setText(getString(R.string.feedback));
    ((ActFeedbackBinding)getBinding()).rvPic.setLayoutManager((RecyclerView.LayoutManager)new GridLayoutManager((Context)this, 3));
    this.mAdapter = new SelectPictureAdapter(CollectionsKt.arrayListOf((Object[])new LocalMedia[] { new LocalMedia() }, ), (Activity)this, new FeedbackActivity$initView$1());
    RecyclerView recyclerView = ((ActFeedbackBinding)getBinding()).rvPic;
    SelectPictureAdapter selectPictureAdapter2 = this.mAdapter;
    SelectPictureAdapter selectPictureAdapter1 = selectPictureAdapter2;
    if (selectPictureAdapter2 == null) {
      Intrinsics.throwUninitializedPropertyAccessException("mAdapter");
      selectPictureAdapter1 = null;
    } 
    recyclerView.setAdapter((RecyclerView.Adapter)selectPictureAdapter1);
  }
  
  @Metadata(d1 = {"\000%\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\002\b\002\n\002\030\002\n\002\b\003*\001\000\b\n\030\0002\n\022\006\022\004\030\0010\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\006H\024J\020\020\007\032\0020\0042\006\020\b\032\0020\tH\026J\022\020\n\032\0020\0042\b\020\013\032\004\030\0010\002H\025¨\006\f"}, d2 = {"com/ltwoo/estep/module/mine/feedback/FeedbackActivity$feedback$1", "Lcom/ltwoo/estep/base/RxSubscriber;", "Lcom/ltwoo/estep/base/BaseBean;", "_onError", "", "message", "", "onSubscribe", "d", "Lio/reactivex/rxjava3/disposables/Disposable;", "_onNext", "t", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class FeedbackActivity$feedback$1 extends RxSubscriber<BaseBean> {
    final FeedbackActivity this$0;
    
    FeedbackActivity$feedback$1() {
      super((Context)param1FeedbackActivity, true);
    }
    
    protected void _onError(String param1String) {}
    
    protected void _onNext(BaseBean param1BaseBean) {
      if (param1BaseBean != null) {
        FeedbackActivity feedbackActivity = FeedbackActivity.this;
        if (param1BaseBean.code == 200) {
          Context context = (Context)feedbackActivity;
          String str = feedbackActivity.getString(R.string.success);
          Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
          ExtensionsKt.showToast(context, str);
          feedbackActivity.finish();
        } 
      } 
    }
    
    public void onSubscribe(Disposable param1Disposable) {
      Intrinsics.checkNotNullParameter(param1Disposable, "d");
    }
  }
  
  @Metadata(d1 = {"\000#\n\000\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020!\n\002\030\002\n\002\b\002\n\002\020\b\n\000*\001\000\b\n\030\0002\0020\001J\026\020\002\032\0020\0032\f\020\004\032\b\022\004\022\0020\0060\005H\026J\020\020\007\032\0020\0032\006\020\b\032\0020\tH\026¨\006\n"}, d2 = {"com/ltwoo/estep/module/mine/feedback/FeedbackActivity$initView$1", "Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter$OnAddDataListener;", "onAddData", "", "list", "", "Lcom/luck/picture/lib/entity/LocalMedia;", "onDeleteData", "pos", "", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class FeedbackActivity$initView$1 implements SelectPictureAdapter.OnAddDataListener {
    final FeedbackActivity this$0;
    
    public void onAddData(List<LocalMedia> param1List) {
      Intrinsics.checkNotNullParameter(param1List, "list");
      FeedbackActivity.this.mLocalMedia.addAll(param1List);
    }
    
    public void onDeleteData(int param1Int) {
      FeedbackActivity.this.mLocalMedia.remove(param1Int);
    }
  }
  
  @Metadata(d1 = {"\000#\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\000\n\002\030\002\n\002\b\004\n\002\020\016\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\020\020\003\032\0020\0042\006\020\005\032\0020\006H\026J\022\020\007\032\0020\0042\b\020\b\032\004\030\0010\002H\024J\022\020\t\032\0020\0042\b\020\n\032\004\030\0010\013H\024¨\006\f"}, d2 = {"com/ltwoo/estep/module/mine/feedback/FeedbackActivity$uploadPic$2", "Lcom/ltwoo/estep/base/RxSubscriber;", "Lcom/ltwoo/estep/base/UploadMultipleFileBean;", "onSubscribe", "", "d", "Lio/reactivex/rxjava3/disposables/Disposable;", "_onNext", "t", "_onError", "message", "", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class FeedbackActivity$uploadPic$2 extends RxSubscriber<UploadMultipleFileBean> {
    final FeedbackActivity this$0;
    
    FeedbackActivity$uploadPic$2() {
      super((Context)param1FeedbackActivity, true);
    }
    
    protected void _onError(String param1String) {}
    
    protected void _onNext(UploadMultipleFileBean param1UploadMultipleFileBean) {
      if (param1UploadMultipleFileBean != null) {
        FeedbackActivity feedbackActivity = FeedbackActivity.this;
        if (param1UploadMultipleFileBean.code == 200) {
          String str = param1UploadMultipleFileBean.data.picUrls;
          Intrinsics.checkNotNullExpressionValue(str, "picUrls");
          feedbackActivity.feedback(str);
        } 
      } 
    }
    
    public void onSubscribe(Disposable param1Disposable) {
      Intrinsics.checkNotNullParameter(param1Disposable, "d");
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\module\mine\feedback\FeedbackActivity.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */