package com.luck.picture.lib.engine;

import android.content.Context;
import com.luck.picture.lib.entity.LocalMedia;
import com.luck.picture.lib.interfaces.OnCallbackListener;
import java.util.ArrayList;

@Deprecated
public interface CompressEngine {
  void onStartCompress(Context paramContext, ArrayList<LocalMedia> paramArrayList, OnCallbackListener<ArrayList<LocalMedia>> paramOnCallbackListener);
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\luck\picture\lib\engine\CompressEngine.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */