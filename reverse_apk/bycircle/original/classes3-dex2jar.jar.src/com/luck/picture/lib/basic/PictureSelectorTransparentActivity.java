package com.luck.picture.lib.basic;

import android.content.Context;
import android.content.Intent;
import android.os.Bundle;
import android.view.Window;
import android.view.WindowManager;
import androidx.appcompat.app.AppCompatActivity;
import androidx.core.content.ContextCompat;
import androidx.fragment.app.Fragment;
import androidx.fragment.app.FragmentManager;
import com.luck.picture.lib.PictureOnlyCameraFragment;
import com.luck.picture.lib.PictureSelectorPreviewFragment;
import com.luck.picture.lib.PictureSelectorSystemFragment;
import com.luck.picture.lib.R;
import com.luck.picture.lib.config.SelectorConfig;
import com.luck.picture.lib.config.SelectorProviders;
import com.luck.picture.lib.immersive.ImmersiveManager;
import com.luck.picture.lib.style.SelectMainStyle;
import com.luck.picture.lib.utils.StyleUtils;
import java.util.ArrayList;

public class PictureSelectorTransparentActivity extends AppCompatActivity {
  private SelectorConfig selectorConfig;
  
  private void immersive() {
    if (this.selectorConfig.selectorStyle == null)
      SelectorProviders.getInstance().getSelectorConfig(); 
    SelectMainStyle selectMainStyle = this.selectorConfig.selectorStyle.getSelectMainStyle();
    int j = selectMainStyle.getStatusBarColor();
    int k = selectMainStyle.getNavigationBarColor();
    boolean bool = selectMainStyle.isDarkStatusBarBlack();
    int i = j;
    if (!StyleUtils.checkStyleValidity(j))
      i = ContextCompat.getColor((Context)this, R.color.ps_color_grey); 
    j = k;
    if (!StyleUtils.checkStyleValidity(k))
      j = ContextCompat.getColor((Context)this, R.color.ps_color_grey); 
    ImmersiveManager.immersiveAboveAPI23(this, i, j, bool);
  }
  
  private void initSelectorConfig() {
    this.selectorConfig = SelectorProviders.getInstance().getSelectorConfig();
  }
  
  private boolean isExternalPreview() {
    Intent intent = getIntent();
    boolean bool = false;
    if (intent.getIntExtra("com.luck.picture.lib.mode_type_source", 0) == 2)
      bool = true; 
    return bool;
  }
  
  private void setActivitySize() {
    Window window = getWindow();
    window.setGravity(51);
    WindowManager.LayoutParams layoutParams = window.getAttributes();
    layoutParams.x = 0;
    layoutParams.y = 0;
    layoutParams.height = 1;
    layoutParams.width = 1;
    window.setAttributes(layoutParams);
  }
  
  private void setupFragment() {
    String str;
    PictureOnlyCameraFragment pictureOnlyCameraFragment;
    int i = getIntent().getIntExtra("com.luck.picture.lib.mode_type_source", 0);
    if (i == 1) {
      str = PictureSelectorSystemFragment.TAG;
      PictureSelectorSystemFragment pictureSelectorSystemFragment = PictureSelectorSystemFragment.newInstance();
    } else if (i == 2) {
      PictureSelectorPreviewFragment pictureSelectorPreviewFragment1;
      PictureSelectorPreviewFragment pictureSelectorPreviewFragment2;
      if (this.selectorConfig.onInjectActivityPreviewListener != null) {
        pictureSelectorPreviewFragment1 = this.selectorConfig.onInjectActivityPreviewListener.onInjectPreviewFragment();
      } else {
        pictureSelectorPreviewFragment1 = null;
      } 
      if (pictureSelectorPreviewFragment1 != null) {
        String str1 = ((PictureSelectorPreviewFragment)pictureSelectorPreviewFragment1).getFragmentTag();
        pictureSelectorPreviewFragment2 = pictureSelectorPreviewFragment1;
        str = str1;
      } else {
        str = PictureSelectorPreviewFragment.TAG;
        pictureSelectorPreviewFragment2 = PictureSelectorPreviewFragment.newInstance();
      } 
      i = getIntent().getIntExtra("com.luck.picture.lib.current_preview_position", 0);
      ArrayList arrayList = new ArrayList(this.selectorConfig.selectedPreviewResult);
      boolean bool = getIntent().getBooleanExtra("com.luck.picture.lib.external_preview_display_delete", false);
      pictureSelectorPreviewFragment2.setExternalPreviewData(i, arrayList.size(), arrayList, bool);
    } else {
      str = PictureOnlyCameraFragment.TAG;
      pictureOnlyCameraFragment = PictureOnlyCameraFragment.newInstance();
    } 
    FragmentManager fragmentManager = getSupportFragmentManager();
    Fragment fragment = fragmentManager.findFragmentByTag(str);
    if (fragment != null)
      fragmentManager.beginTransaction().remove(fragment).commitAllowingStateLoss(); 
    FragmentInjectManager.injectSystemRoomFragment(fragmentManager, str, (Fragment)pictureOnlyCameraFragment);
  }
  
  public void finish() {
    super.finish();
    if (getIntent().getIntExtra("com.luck.picture.lib.mode_type_source", 0) == 2 && !this.selectorConfig.isPreviewZoomEffect) {
      overridePendingTransition(0, (this.selectorConfig.selectorStyle.getWindowAnimationStyle()).activityExitAnimation);
    } else {
      overridePendingTransition(0, R.anim.ps_anim_fade_out);
    } 
  }
  
  protected void onCreate(Bundle paramBundle) {
    super.onCreate(paramBundle);
    initSelectorConfig();
    immersive();
    setContentView(R.layout.ps_empty);
    if (!isExternalPreview())
      setActivitySize(); 
    setupFragment();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\luck\picture\lib\basic\PictureSelectorTransparentActivity.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */