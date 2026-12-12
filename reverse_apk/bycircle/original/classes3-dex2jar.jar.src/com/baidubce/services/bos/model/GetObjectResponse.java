package com.baidubce.services.bos.model;

public class GetObjectResponse extends BosResponse {
  private BosObject object;
  
  public BosObject getObject() {
    return this.object;
  }
  
  public void setObject(BosObject paramBosObject) {
    this.object = paramBosObject;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidubce\services\bos\model\GetObjectResponse.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */