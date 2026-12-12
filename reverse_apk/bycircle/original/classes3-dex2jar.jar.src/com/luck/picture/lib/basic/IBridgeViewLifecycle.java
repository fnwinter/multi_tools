package com.luck.picture.lib.basic;

import android.os.Bundle;
import android.view.View;
import androidx.fragment.app.Fragment;

public interface IBridgeViewLifecycle {
  void onDestroy(Fragment paramFragment);
  
  void onViewCreated(Fragment paramFragment, View paramView, Bundle paramBundle);
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\luck\picture\lib\basic\IBridgeViewLifecycle.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */