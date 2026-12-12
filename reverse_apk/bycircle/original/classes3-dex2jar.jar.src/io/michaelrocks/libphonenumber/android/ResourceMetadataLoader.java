package io.michaelrocks.libphonenumber.android;

import java.io.InputStream;

class ResourceMetadataLoader implements MetadataLoader {
  private final Class<?> loaderClass;
  
  public ResourceMetadataLoader() {
    this(ResourceMetadataLoader.class);
  }
  
  public ResourceMetadataLoader(Class<?> paramClass) {
    this.loaderClass = paramClass;
  }
  
  public InputStream loadMetadata(String paramString) {
    return this.loaderClass.getResourceAsStream(paramString);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\io\michaelrocks\libphonenumber\android\ResourceMetadataLoader.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */