package com.yalantis.ucrop;

import okhttp3.OkHttpClient;

public class OkHttpClientStore {
  public static final OkHttpClientStore INSTANCE = new OkHttpClientStore();
  
  private OkHttpClient client;
  
  public OkHttpClient getClient() {
    if (this.client == null)
      this.client = new OkHttpClient(); 
    return this.client;
  }
  
  void setClient(OkHttpClient paramOkHttpClient) {
    this.client = paramOkHttpClient;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\yalanti\\ucrop\OkHttpClientStore.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */