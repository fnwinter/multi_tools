package com.ltwoo.estep.module.mine.setting;

import GlideImageEngine;
import android.app.Activity;
import android.content.Context;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import androidx.recyclerview.widget.RecyclerView;
import com.chad.library.adapter4.BaseQuickAdapter;
import com.ltwoo.estep.R;
import com.ltwoo.estep.app.MyApplication;
import com.ltwoo.estep.databinding.ItemSelectPicBinding;
import com.ltwoo.estep.utils.ExtensionsKt;
import com.ltwoo.estep.view.SquareImageView;
import com.luck.picture.lib.basic.PictureSelector;
import com.luck.picture.lib.config.SelectMimeType;
import com.luck.picture.lib.engine.ImageEngine;
import com.luck.picture.lib.entity.LocalMedia;
import com.luck.picture.lib.interfaces.OnExternalPreviewEventListener;
import com.luck.picture.lib.interfaces.OnKeyValueResultCallbackListener;
import com.luck.picture.lib.interfaces.OnResultCallbackListener;
import java.io.File;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import kotlin.Metadata;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import top.zibin.luban.Luban;
import top.zibin.luban.OnNewCompressListener;

@Metadata(d1 = {"\000D\n\002\030\002\n\002\030\002\n\002\030\002\n\002\030\002\n\000\n\002\020!\n\000\n\002\030\002\n\000\n\002\030\002\n\002\b\006\n\002\020\b\n\002\b\006\n\002\020\002\n\002\b\007\n\002\030\002\n\000\n\002\030\002\n\002\b\004\030\0002\016\022\004\022\0020\002\022\004\022\0020\0030\001:\002#$B%\022\f\020\004\032\b\022\004\022\0020\0020\005\022\006\020\006\032\0020\007\022\006\020\b\032\0020\t¢\006\004\b\n\020\013J\016\020\026\032\0020\0272\006\020\030\032\0020\020J\"\020\031\032\0020\0272\006\020\032\032\0020\0032\006\020\033\032\0020\0202\b\020\034\032\004\030\0010\002H\024J \020\035\032\0020\0032\006\020\036\032\0020\0372\006\020 \032\0020!2\006\020\"\032\0020\020H\024R\027\020\004\032\b\022\004\022\0020\0020\005¢\006\b\n\000\032\004\b\f\020\rR\016\020\006\032\0020\007X\004¢\006\002\n\000R\016\020\b\032\0020\tX\004¢\006\002\n\000R\016\020\016\032\0020\002X\004¢\006\002\n\000R\032\020\017\032\0020\020X\016¢\006\016\n\000\032\004\b\021\020\022\"\004\b\023\020\024R\016\020\025\032\0020\020X\016¢\006\002\n\000¨\006%"}, d2 = {"Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter;", "Lcom/chad/library/adapter4/BaseQuickAdapter;", "Lcom/luck/picture/lib/entity/LocalMedia;", "Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter$VH;", "data", "", "mActivity", "Landroid/app/Activity;", "mOnAddDataListener", "Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter$OnAddDataListener;", "<init>", "(Ljava/util/List;Landroid/app/Activity;Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter$OnAddDataListener;)V", "getData", "()Ljava/util/List;", "mDefault", "mMaxSelect", "", "getMMaxSelect", "()I", "setMMaxSelect", "(I)V", "mSelectNum", "deletePos", "", "pos", "onBindViewHolder", "holder", "position", "item", "onCreateViewHolder", "context", "Landroid/content/Context;", "parent", "Landroid/view/ViewGroup;", "viewType", "VH", "OnAddDataListener", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
public final class SelectPictureAdapter extends BaseQuickAdapter<LocalMedia, SelectPictureAdapter.VH> {
  private final List<LocalMedia> data;
  
  private final Activity mActivity;
  
  private final LocalMedia mDefault;
  
  private int mMaxSelect;
  
  private final OnAddDataListener mOnAddDataListener;
  
  private int mSelectNum;
  
  public SelectPictureAdapter(List<LocalMedia> paramList, Activity paramActivity, OnAddDataListener paramOnAddDataListener) {
    super(paramList);
    this.data = paramList;
    this.mActivity = paramActivity;
    this.mOnAddDataListener = paramOnAddDataListener;
    this.mDefault = new LocalMedia();
    this.mMaxSelect = 5;
  }
  
  private static final void onBindViewHolder$lambda$2(LocalMedia paramLocalMedia, SelectPictureAdapter paramSelectPictureAdapter, VH paramVH, View paramView) {
    if (Intrinsics.areEqual(paramLocalMedia, paramSelectPictureAdapter.mDefault)) {
      PictureSelector.create((Context)paramSelectPictureAdapter.mActivity).openGallery(SelectMimeType.ofImage()).setMaxSelectNum(paramSelectPictureAdapter.mMaxSelect - paramSelectPictureAdapter.mSelectNum).setCompressEngine(new SelectPictureAdapter$$ExternalSyntheticLambda2()).setRecordVideoMaxSecond(14).setFilterVideoMaxSecond(15).setFilterVideoMinSecond(1).setImageEngine((ImageEngine)GlideImageEngine.Companion.createGlideEngine()).forResult(new SelectPictureAdapter$onBindViewHolder$1$2());
    } else {
      ArrayList<LocalMedia> arrayList = new ArrayList();
      Iterator<LocalMedia> iterator = paramSelectPictureAdapter.data.iterator();
      while (iterator.hasNext())
        arrayList.add(iterator.next()); 
      PictureSelector.create(paramSelectPictureAdapter.getContext()).openPreview().setImageEngine((ImageEngine)GlideImageEngine.Companion.createGlideEngine()).setExternalPreviewEventListener(new SelectPictureAdapter$onBindViewHolder$1$4(paramVH)).startActivityPreview(paramVH.getAbsoluteAdapterPosition(), true, arrayList);
    } 
  }
  
  private static final void onBindViewHolder$lambda$2$lambda$0(Context paramContext, ArrayList paramArrayList, OnKeyValueResultCallbackListener paramOnKeyValueResultCallbackListener) {
    Luban.with(MyApplication.Companion.getContext()).load(paramArrayList).ignoreBy(100).setCompressListener(new SelectPictureAdapter$onBindViewHolder$1$1$1(paramOnKeyValueResultCallbackListener)).launch();
  }
  
  private static final void onBindViewHolder$lambda$3(SelectPictureAdapter paramSelectPictureAdapter, VH paramVH, View paramView) {
    paramSelectPictureAdapter.mOnAddDataListener.onDeleteData(paramVH.getBindingAdapterPosition());
    paramSelectPictureAdapter.deletePos(paramVH.getBindingAdapterPosition());
  }
  
  public final void deletePos(int paramInt) {
    if (this.mSelectNum == this.mMaxSelect)
      add(this.mDefault); 
    this.mSelectNum--;
    this.data.remove(paramInt);
    notifyItemRemoved(paramInt);
  }
  
  public final List<LocalMedia> getData() {
    return this.data;
  }
  
  public final int getMMaxSelect() {
    return this.mMaxSelect;
  }
  
  protected void onBindViewHolder(VH paramVH, int paramInt, LocalMedia paramLocalMedia) {
    Intrinsics.checkNotNullParameter(paramVH, "holder");
    ItemSelectPicBinding itemSelectPicBinding = paramVH.getBinding();
    itemSelectPicBinding.ivImage.setOnClickListener(new SelectPictureAdapter$$ExternalSyntheticLambda0(paramLocalMedia, this, paramVH));
    itemSelectPicBinding.ivPicDel.setOnClickListener(new SelectPictureAdapter$$ExternalSyntheticLambda1(this, paramVH));
    if (Intrinsics.areEqual(paramLocalMedia, this.mDefault)) {
      SquareImageView squareImageView = itemSelectPicBinding.ivImage;
      Intrinsics.checkNotNullExpressionValue(squareImageView, "ivImage");
      ExtensionsKt.setGlideResource((ImageView)squareImageView, (Context)this.mActivity, R.drawable.ic_select_pic);
      itemSelectPicBinding.ivPicDel.setVisibility(8);
    } else {
      SquareImageView squareImageView = itemSelectPicBinding.ivImage;
      Intrinsics.checkNotNullExpressionValue(squareImageView, "ivImage");
      ImageView imageView = (ImageView)squareImageView;
      Context context = (Context)this.mActivity;
      Intrinsics.checkNotNull(paramLocalMedia);
      String str = paramLocalMedia.getCompressPath();
      Intrinsics.checkNotNullExpressionValue(str, "getCompressPath(...)");
      ExtensionsKt.setGlideResource(imageView, context, str);
      itemSelectPicBinding.ivPicDel.setVisibility(0);
    } 
  }
  
  protected VH onCreateViewHolder(Context paramContext, ViewGroup paramViewGroup, int paramInt) {
    Intrinsics.checkNotNullParameter(paramContext, "context");
    Intrinsics.checkNotNullParameter(paramViewGroup, "parent");
    return new VH(paramViewGroup, null, 2, null);
  }
  
  public final void setMMaxSelect(int paramInt) {
    this.mMaxSelect = paramInt;
  }
  
  @Metadata(d1 = {"\000\"\n\002\030\002\n\002\020\000\n\000\n\002\020\002\n\000\n\002\020!\n\002\030\002\n\002\b\002\n\002\020\b\n\000\bf\030\0002\0020\001J\026\020\002\032\0020\0032\f\020\004\032\b\022\004\022\0020\0060\005H&J\020\020\007\032\0020\0032\006\020\b\032\0020\tH&¨\006\n"}, d2 = {"Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter$OnAddDataListener;", "", "onAddData", "", "list", "", "Lcom/luck/picture/lib/entity/LocalMedia;", "onDeleteData", "pos", "", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static interface OnAddDataListener {
    void onAddData(List<LocalMedia> param1List);
    
    void onDeleteData(int param1Int);
  }
  
  @Metadata(d1 = {"\000\030\n\002\030\002\n\002\030\002\n\000\n\002\030\002\n\000\n\002\030\002\n\002\b\005\030\0002\0020\001B\031\022\006\020\002\032\0020\003\022\b\b\002\020\004\032\0020\005¢\006\004\b\006\020\007R\021\020\004\032\0020\005¢\006\b\n\000\032\004\b\b\020\t¨\006\n"}, d2 = {"Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter$VH;", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "parent", "Landroid/view/ViewGroup;", "binding", "Lcom/ltwoo/estep/databinding/ItemSelectPicBinding;", "<init>", "(Landroid/view/ViewGroup;Lcom/ltwoo/estep/databinding/ItemSelectPicBinding;)V", "getBinding", "()Lcom/ltwoo/estep/databinding/ItemSelectPicBinding;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class VH extends RecyclerView.ViewHolder {
    private final ItemSelectPicBinding binding;
    
    public VH(ViewGroup param1ViewGroup, ItemSelectPicBinding param1ItemSelectPicBinding) {
      super((View)param1ItemSelectPicBinding.getRoot());
      this.binding = param1ItemSelectPicBinding;
    }
    
    public final ItemSelectPicBinding getBinding() {
      return this.binding;
    }
  }
  
  @Metadata(d1 = {"\000'\n\000\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\020\016\n\000\n\002\030\002\n\002\b\002\n\002\020\003\n\000*\001\000\b\n\030\0002\0020\001J\b\020\002\032\0020\003H\026J\034\020\004\032\0020\0032\b\020\005\032\004\030\0010\0062\b\020\007\032\004\030\0010\bH\026J\034\020\t\032\0020\0032\b\020\005\032\004\030\0010\0062\b\020\n\032\004\030\0010\013H\026¨\006\f"}, d2 = {"com/ltwoo/estep/module/mine/setting/SelectPictureAdapter$onBindViewHolder$1$1$1", "Ltop/zibin/luban/OnNewCompressListener;", "onStart", "", "onSuccess", "source", "", "compressFile", "Ljava/io/File;", "onError", "e", "", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class SelectPictureAdapter$onBindViewHolder$1$1$1 implements OnNewCompressListener {
    final OnKeyValueResultCallbackListener $call;
    
    SelectPictureAdapter$onBindViewHolder$1$1$1(OnKeyValueResultCallbackListener param1OnKeyValueResultCallbackListener) {}
    
    public void onError(String param1String, Throwable param1Throwable) {
      OnKeyValueResultCallbackListener onKeyValueResultCallbackListener = this.$call;
      if (onKeyValueResultCallbackListener != null)
        onKeyValueResultCallbackListener.onCallback(param1String, ""); 
    }
    
    public void onStart() {}
    
    public void onSuccess(String param1String, File param1File) {
      OnKeyValueResultCallbackListener onKeyValueResultCallbackListener = this.$call;
      if (onKeyValueResultCallbackListener != null) {
        Intrinsics.checkNotNull(param1File);
        onKeyValueResultCallbackListener.onCallback(param1String, param1File.getAbsolutePath());
      } 
    }
  }
  
  @Metadata(d1 = {"\000!\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\000\n\002\030\002\n\002\030\002\n\002\b\002*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J$\020\003\032\0020\0042\032\020\005\032\026\022\004\022\0020\002\030\0010\006j\n\022\004\022\0020\002\030\001`\007H\026J\b\020\b\032\0020\004H\026¨\006\t"}, d2 = {"com/ltwoo/estep/module/mine/setting/SelectPictureAdapter$onBindViewHolder$1$2", "Lcom/luck/picture/lib/interfaces/OnResultCallbackListener;", "Lcom/luck/picture/lib/entity/LocalMedia;", "onResult", "", "result", "Ljava/util/ArrayList;", "Lkotlin/collections/ArrayList;", "onCancel", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class SelectPictureAdapter$onBindViewHolder$1$2 implements OnResultCallbackListener<LocalMedia> {
    final SelectPictureAdapter this$0;
    
    public void onCancel() {}
    
    public void onResult(ArrayList<LocalMedia> param1ArrayList) {
      Intrinsics.checkNotNull(param1ArrayList);
      if (!param1ArrayList.isEmpty()) {
        if (SelectPictureAdapter.this.getData().size() > 0 && Intrinsics.areEqual(CollectionsKt.last(SelectPictureAdapter.this.getData()), SelectPictureAdapter.this.mDefault)) {
          SelectPictureAdapter selectPictureAdapter1 = SelectPictureAdapter.this;
          selectPictureAdapter1.removeAt(selectPictureAdapter1.getData().size() - 1);
        } 
        ArrayList<LocalMedia> arrayList = param1ArrayList;
        SelectPictureAdapter selectPictureAdapter = SelectPictureAdapter.this;
        Iterator<LocalMedia> iterator = arrayList.iterator();
        while (iterator.hasNext())
          selectPictureAdapter.add(iterator.next()); 
        selectPictureAdapter = SelectPictureAdapter.this;
        selectPictureAdapter.mSelectNum = selectPictureAdapter.getData().size();
        if (SelectPictureAdapter.this.mSelectNum != SelectPictureAdapter.this.getMMaxSelect()) {
          selectPictureAdapter = SelectPictureAdapter.this;
          selectPictureAdapter.add(selectPictureAdapter.mDefault);
        } 
        SelectPictureAdapter.this.mOnAddDataListener.onAddData(param1ArrayList);
      } 
    }
  }
  
  @Metadata(d1 = {"\000)\n\000\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\b\n\000\n\002\020\013\n\000\n\002\030\002\n\000\n\002\030\002\n\000*\001\000\b\n\030\0002\0020\001J\020\020\002\032\0020\0032\006\020\004\032\0020\005H\026J\030\020\006\032\0020\0072\006\020\b\032\0020\t2\006\020\n\032\0020\013H\026¨\006\f"}, d2 = {"com/ltwoo/estep/module/mine/setting/SelectPictureAdapter$onBindViewHolder$1$4", "Lcom/luck/picture/lib/interfaces/OnExternalPreviewEventListener;", "onPreviewDelete", "", "position", "", "onLongPressDownload", "", "context", "Landroid/content/Context;", "media", "Lcom/luck/picture/lib/entity/LocalMedia;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class SelectPictureAdapter$onBindViewHolder$1$4 implements OnExternalPreviewEventListener {
    final SelectPictureAdapter.VH $holder;
    
    final SelectPictureAdapter this$0;
    
    SelectPictureAdapter$onBindViewHolder$1$4(SelectPictureAdapter.VH param1VH) {}
    
    public boolean onLongPressDownload(Context param1Context, LocalMedia param1LocalMedia) {
      Intrinsics.checkNotNullParameter(param1Context, "context");
      Intrinsics.checkNotNullParameter(param1LocalMedia, "media");
      return false;
    }
    
    public void onPreviewDelete(int param1Int) {
      SelectPictureAdapter.this.mOnAddDataListener.onDeleteData(this.$holder.getBindingAdapterPosition());
      SelectPictureAdapter.this.deletePos(param1Int);
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\module\mine\setting\SelectPictureAdapter.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */