extract_data <- function(file, lambdas, file_name){
  actual_lambdas <- numeric()
  lambda_idx <- integer()
  lambdas <- as.numeric(lambdas)
  tpoints <- as.numeric(rownames(file[[1]]))
  wl_cols <- as.numeric(colnames(file[[1]]))
  df_list <- list()
  
  for (lambda in lambdas){
    closest_idx <- which.min(abs(wl_cols - lambda))
    actual_lambda <- wl_cols[closest_idx]
    actual_lambdas <- append(actual_lambdas, actual_lambda)
    lambda_idx <- append(lambda_idx, closest_idx)
  }
  
  actual_lambdas <- unique(actual_lambdas)
  lambda_idx <- unique(lambda_idx)
  
  for (i in seq_along(lambda_idx)) {
    
    idx <- lambda_idx[i]
    
    wl <- as.character(actual_lambdas[i])
    
    df <- data.frame('Time' = tpoints, 'Absorbance' = file[[1]][,idx], 'Wavelength' = wl, 'File' = file_name)
    
    df_list[[length(df_list)+1]] <- df
  }
  
  return(df_list)
}