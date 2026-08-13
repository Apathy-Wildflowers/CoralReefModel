reef <- matrix(0, nrow= 5, ncol = 5)

Place_random_coral <- function(Csize) {
  random_coral <- sample(1:25, size = Csize)
  for (rc in random_coral) {
    rc_row <- (rc-1) %/% 5 + 1
    rc_col <- (rc-1) %% 5 + 1
    print(reef)
    reef[rc_row, rc_col] <- 1
  }
  return(reef)
}

reef <- Place_random_coral(8)
reef