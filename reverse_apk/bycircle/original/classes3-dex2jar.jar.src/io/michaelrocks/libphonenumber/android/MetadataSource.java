package io.michaelrocks.libphonenumber.android;

interface MetadataSource {
  Phonemetadata.PhoneMetadata getAlternateFormatsForCountry(int paramInt);
  
  Phonemetadata.PhoneMetadata getMetadataForNonGeographicalRegion(int paramInt);
  
  Phonemetadata.PhoneMetadata getMetadataForRegion(String paramString);
  
  Phonemetadata.PhoneMetadata getShortNumberMetadataForRegion(String paramString);
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\io\michaelrocks\libphonenumber\android\MetadataSource.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */