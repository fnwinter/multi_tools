package com.baidubce.services.bos.model;

import com.baidubce.BceResponseMetadata;
import com.baidubce.model.AbstractBceResponse;

public class BosResponse extends AbstractBceResponse {
  public BosResponseMetadata getMetadata() {
    return (BosResponseMetadata)this.metadata;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidubce\services\bos\model\BosResponse.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */