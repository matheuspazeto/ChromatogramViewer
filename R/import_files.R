import_files <- function(file_paths, file_names){
  paths <- c(file_paths)
  files <- list()
  titles <- c()
  
  for (i in seq_along(paths)){
    file <- tryCatch(
      {
        read_shimadzu(paths[[i]])
      },
      error = function(e){
        message(paste('Arquivo não encontrado', paths[[i]]))
        return(NULL)
      }
    )
    
    if (is.null(file)){
      next
    }
    
    file_name <- tools::file_path_sans_ext(basename(file_names[[i]]))
    files[[file_name]] <- file
  }
  
  return(files)
}