package com.baidubce.services.bos.model;

public class GetObjectMetadataResponse extends BosResponse {
  private ObjectMetadata objectMetadata = new ObjectMetadata();
  
  public ObjectMetadata getObjectMetadata() {
    return this.objectMetadata;
  }
  
  public void setObjectMetadata(ObjectMetadata paramObjectMetadata) {
    this.objectMetadata = paramObjectMetadata;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidubce\services\bos\model\GetObjectMetadataResponse.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */