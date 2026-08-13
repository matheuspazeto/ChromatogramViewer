plot_chrom <- function(master_df){
  p <- ggplot(master_df, 
              aes(x = Time, 
                  y = Absorbance_Offset, 
                  color = Trace
              )) + 
    geom_line()
  
  ggplotly(p)
}