package com.luck.picture.lib.engine;

import com.luck.picture.lib.basic.IBridgeLoaderFactory;
import com.luck.picture.lib.entity.LocalMedia;
import com.luck.picture.lib.interfaces.OnInjectLayoutResourceListener;
import com.luck.picture.lib.interfaces.OnResultCallbackListener;

public interface PictureSelectorEngine {
  CompressEngine createCompressEngine();
  
  CompressFileEngine createCompressFileEngine();
  
  ImageEngine createImageLoaderEngine();
  
  OnInjectLayoutResourceListener createLayoutResourceListener();
  
  ExtendLoaderEngine createLoaderDataEngine();
  
  SandboxFileEngine createSandboxFileEngine();
  
  UriToFileTransformEngine createUriToFileTransformEngine();
  
  VideoPlayerEngine createVideoPlayerEngine();
  
  OnResultCallbackListener<LocalMedia> getResultCallbackListener();
  
  IBridgeLoaderFactory onCreateLoader();
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\luck\picture\lib\engine\PictureSelectorEngine.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */