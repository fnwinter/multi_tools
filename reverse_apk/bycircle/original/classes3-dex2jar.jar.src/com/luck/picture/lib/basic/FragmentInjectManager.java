package com.luck.picture.lib.basic;

import androidx.fragment.app.Fragment;
import androidx.fragment.app.FragmentActivity;
import androidx.fragment.app.FragmentManager;
import com.luck.picture.lib.R;
import com.luck.picture.lib.utils.ActivityCompatHelper;

public class FragmentInjectManager {
  public static void injectFragment(FragmentActivity paramFragmentActivity, String paramString, Fragment paramFragment) {
    if (ActivityCompatHelper.checkFragmentNonExits(paramFragmentActivity, paramString))
      paramFragmentActivity.getSupportFragmentManager().beginTransaction().add(R.id.fragment_container, paramFragment, paramString).addToBackStack(paramString).commitAllowingStateLoss(); 
  }
  
  public static void injectSystemRoomFragment(FragmentManager paramFragmentManager, String paramString, Fragment paramFragment) {
    paramFragmentManager.beginTransaction().add(16908290, paramFragment, paramString).addToBackStack(paramString).commitAllowingStateLoss();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\luck\picture\lib\basic\FragmentInjectManager.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */