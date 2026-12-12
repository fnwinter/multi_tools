package com.luck.picture.lib.basic;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import androidx.appcompat.app.AppCompatActivity;
import androidx.fragment.app.Fragment;
import androidx.fragment.app.FragmentActivity;
import com.luck.picture.lib.entity.LocalMedia;
import java.lang.ref.SoftReference;
import java.util.ArrayList;

public final class PictureSelector {
  private final SoftReference<Activity> mActivity;
  
  private final SoftReference<Fragment> mFragment;
  
  private PictureSelector(Activity paramActivity) {
    this(paramActivity, null);
  }
  
  private PictureSelector(Activity paramActivity, Fragment paramFragment) {
    this.mActivity = new SoftReference<>(paramActivity);
    this.mFragment = new SoftReference<>(paramFragment);
  }
  
  private PictureSelector(Fragment paramFragment) {
    this((Activity)paramFragment.getActivity(), paramFragment);
  }
  
  public static PictureSelector create(Context paramContext) {
    return new PictureSelector((Activity)paramContext);
  }
  
  public static PictureSelector create(AppCompatActivity paramAppCompatActivity) {
    return new PictureSelector((Activity)paramAppCompatActivity);
  }
  
  public static PictureSelector create(Fragment paramFragment) {
    return new PictureSelector(paramFragment);
  }
  
  public static PictureSelector create(FragmentActivity paramFragmentActivity) {
    return new PictureSelector((Activity)paramFragmentActivity);
  }
  
  public static ArrayList<LocalMedia> obtainSelectorList(Intent paramIntent) {
    if (paramIntent == null)
      return new ArrayList<>(); 
    ArrayList<LocalMedia> arrayList = paramIntent.getParcelableArrayListExtra("extra_result_media");
    if (arrayList == null)
      arrayList = new ArrayList(); 
    return arrayList;
  }
  
  public static Intent putIntentResult(ArrayList<LocalMedia> paramArrayList) {
    return (new Intent()).putParcelableArrayListExtra("extra_result_media", paramArrayList);
  }
  
  public PictureSelectionQueryModel dataSource(int paramInt) {
    return new PictureSelectionQueryModel(this, paramInt);
  }
  
  Activity getActivity() {
    return this.mActivity.get();
  }
  
  Fragment getFragment() {
    SoftReference<Fragment> softReference = this.mFragment;
    if (softReference != null) {
      Fragment fragment = softReference.get();
    } else {
      softReference = null;
    } 
    return (Fragment)softReference;
  }
  
  public PictureSelectionCameraModel openCamera(int paramInt) {
    return new PictureSelectionCameraModel(this, paramInt);
  }
  
  public PictureSelectionModel openGallery(int paramInt) {
    return new PictureSelectionModel(this, paramInt);
  }
  
  public PictureSelectionPreviewModel openPreview() {
    return new PictureSelectionPreviewModel(this);
  }
  
  public PictureSelectionSystemModel openSystemGallery(int paramInt) {
    return new PictureSelectionSystemModel(this, paramInt);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\luck\picture\lib\basic\PictureSelector.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */