apply_voffset <- function(master_df, voffset){
  file_count <- unique(master_df$File)
  voffset <- as.numeric(voffset)
  voffset_mapping <- 0:(length(file_count) - 1)
  names(voffset_mapping) <- file_count
  
  master_df$VOffset <- voffset_mapping[master_df$File]
  master_df$VOffset <- master_df$VOffset * (voffset * 2000)
  master_df$Absorbance_Offset <- master_df$Absorbance + master_df$VOffset
  
  return(master_df)
}

apply_wloffset <- function(master_df, wloffset){
  wl_count <- unique(master_df$Wavelength)
  wloffset <- as.numeric(wloffset)
  wloffset_mapping <- 0:(length(wl_count) - 1)
  names(wloffset_mapping) <- wl_count
  
  master_df$WLOffset <- wloffset_mapping[master_df$Wavelength]
  master_df$WLOffset <- master_df$WLOffset * (wloffset * 1000)
  master_df$Absorbance_Offset <- master_df$Absorbance_Offset + master_df$WLOffset
  
  return(master_df)
}