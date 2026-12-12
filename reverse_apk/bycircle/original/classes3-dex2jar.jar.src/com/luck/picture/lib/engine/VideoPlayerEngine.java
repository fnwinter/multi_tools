package com.luck.picture.lib.engine;

import android.content.Context;
import android.view.View;
import com.luck.picture.lib.entity.LocalMedia;
import com.luck.picture.lib.interfaces.OnPlayerListener;

public interface VideoPlayerEngine<T> {
  void addPlayListener(OnPlayerListener paramOnPlayerListener);
  
  void destroy(T paramT);
  
  boolean isPlaying(T paramT);
  
  View onCreateVideoPlayer(Context paramContext);
  
  void onPause(T paramT);
  
  void onPlayerAttachedToWindow(T paramT);
  
  void onPlayerDetachedFromWindow(T paramT);
  
  void onResume(T paramT);
  
  void onStarPlayer(T paramT, LocalMedia paramLocalMedia);
  
  void removePlayListener(OnPlayerListener paramOnPlayerListener);
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\luck\picture\lib\engine\VideoPlayerEngine.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */