package com.bumptech.glide.request;

import com.bumptech.glide.load.DataSource;
import com.bumptech.glide.load.engine.GlideException;
import com.bumptech.glide.load.engine.Resource;

public interface ResourceCallback {
  Object getLock();
  
  void onLoadFailed(GlideException paramGlideException);
  
  void onResourceReady(Resource<?> paramResource, DataSource paramDataSource, boolean paramBoolean);
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\bumptech\glide\request\ResourceCallback.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */