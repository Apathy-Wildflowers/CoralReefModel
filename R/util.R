#ROLLING 2D6
#================================
roll2d6 <- sum(sample(1:6, size = 2, replace = TRUE))
#================================


#reef <- matrix(0, nrow= 5, ncol = 5)

#PLACE RANDOM CORAL FUNCTION
#================================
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
#================================
#reef <- Place_random_coral(8)
#reef

#GROWTH (coral fate) FUNCTION
##================================
growth <- function(reef, roll, row, col) {
  growth_row_offset <- c(-1, -1, -1, 0, 1, 1, 1, 0)
  growth_col_offset <- c(-1, 0, 1, 1, 1, 0, -1, -1)

  growth_row <- row + growth_row_offset[roll]
  growth_col <- col + growth_col_offset[roll]

  reef[growth_row, growth_col] <- 1

  return(reef)
}
##================================
#coral_fate(roll = 2, mort_thr = 3, grow_thr = 7)