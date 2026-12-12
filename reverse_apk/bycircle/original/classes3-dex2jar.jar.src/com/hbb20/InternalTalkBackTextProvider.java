package com.hbb20;

class InternalTalkBackTextProvider implements CCPTalkBackTextProvider {
  public String getTalkBackTextForCountry(CCPCountry paramCCPCountry) {
    return (paramCCPCountry == null) ? null : (paramCCPCountry.name + " phone code is +" + paramCCPCountry.phoneCode);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\hbb20\InternalTalkBackTextProvider.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */