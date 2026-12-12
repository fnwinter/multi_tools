package com.luck.picture.lib.basic;

import android.content.Context;
import android.content.res.Configuration;
import android.os.Bundle;
import androidx.appcompat.app.AppCompatActivity;
import androidx.core.content.ContextCompat;
import androidx.fragment.app.Fragment;
import androidx.fragment.app.FragmentActivity;
import com.luck.picture.lib.PictureSelectorFragment;
import com.luck.picture.lib.R;
import com.luck.picture.lib.config.SelectorConfig;
import com.luck.picture.lib.config.SelectorProviders;
import com.luck.picture.lib.immersive.ImmersiveManager;
import com.luck.picture.lib.language.PictureLanguageUtils;
import com.luck.picture.lib.style.SelectMainStyle;
import com.luck.picture.lib.utils.StyleUtils;

public class PictureSelectorSupporterActivity extends AppCompatActivity {
  private SelectorConfig selectorConfig;
  
  private void immersive() {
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
  
  private void setupFragment() {
    FragmentInjectManager.injectFragment((FragmentActivity)this, PictureSelectorFragment.TAG, (Fragment)PictureSelectorFragment.newInstance());
  }
  
  protected void attachBaseContext(Context paramContext) {
    SelectorConfig selectorConfig = SelectorProviders.getInstance().getSelectorConfig();
    if (selectorConfig != null) {
      super.attachBaseContext((Context)PictureContextWrapper.wrap(paramContext, selectorConfig.language, selectorConfig.defaultLanguage));
    } else {
      super.attachBaseContext(paramContext);
    } 
  }
  
  public void finish() {
    super.finish();
    SelectorConfig selectorConfig = this.selectorConfig;
    if (selectorConfig != null)
      overridePendingTransition(0, (selectorConfig.selectorStyle.getWindowAnimationStyle()).activityExitAnimation); 
  }
  
  public void initAppLanguage() {
    SelectorConfig selectorConfig = this.selectorConfig;
    if (selectorConfig != null && selectorConfig.language != -2 && !this.selectorConfig.isOnlyCamera)
      PictureLanguageUtils.setAppLanguage((Context)this, this.selectorConfig.language, this.selectorConfig.defaultLanguage); 
  }
  
  public void onConfigurationChanged(Configuration paramConfiguration) {
    super.onConfigurationChanged(paramConfiguration);
    initAppLanguage();
  }
  
  protected void onCreate(Bundle paramBundle) {
    super.onCreate(paramBundle);
    initSelectorConfig();
    immersive();
    setContentView(R.layout.ps_activity_container);
    setupFragment();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\luck\picture\lib\basic\PictureSelectorSupporterActivity.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */