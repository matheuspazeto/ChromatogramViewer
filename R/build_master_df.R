build_master_df <- function(files, lambdas){
  master_list <- list()
  
  for (file_name in names(files)){
    file <- files[[file_name]]
    df_list <- extract_data(file, lambdas, file_name)
    master_list[[length(master_list)+1]] <- df_list
  }
  
  master_df <- bind_rows(master_list)
  
  master_df$Trace <- paste(
    master_df$File,
    master_df$Wavelength,
    "nm"
  )
  return(master_df)
}