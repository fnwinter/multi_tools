package com.bumptech.glide.load;

import android.content.Context;
import com.bumptech.glide.load.engine.Resource;

public interface Transformation<T> extends Key {
  Resource<T> transform(Context paramContext, Resource<T> paramResource, int paramInt1, int paramInt2);
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\bumptech\glide\load\Transformation.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */