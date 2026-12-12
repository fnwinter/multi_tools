package com.luck.picture.lib.interfaces;

import android.content.Context;
import com.luck.picture.lib.entity.LocalMedia;

public interface OnExternalPreviewEventListener {
  boolean onLongPressDownload(Context paramContext, LocalMedia paramLocalMedia);
  
  void onPreviewDelete(int paramInt);
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\luck\picture\lib\interfaces\OnExternalPreviewEventListener.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */