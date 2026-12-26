test_that("non-monotonic numeric facies yield correct transition probabilities", {
  s = as_stratcol(rep(1, 6), c(2, 1, 3, 2, 1, 2))
  expected = matrix(
    c(0, 0.5, 0.5,
      1, 0,   0,
      0, 1,   0),
    nrow = 3,
    byrow = TRUE,
    dimnames = list("to" = c(2, 1, 3), "from" = c(2, 1, 3))
  )
  class(expected) = "fa_tran_mat_p"
  expect_equal(transition_matrix(s), expected)

  s_ordered = as_stratcol(rep(1, 16), rep(c(2, 1, 3, 4), 4))
  expect_equal(get_mom(transition_matrix(s_ordered)), 1)
})

test_that("non-contiguous numeric facies codes work without subscript errors", {
  s = as_stratcol(rep(1, 6), c(10, 30, 20, 10, 30, 10))
  expected = matrix(
    c(0, 0.5, 0.5,
      1, 0,   0,
      0, 1,   0),
    nrow = 3,
    byrow = TRUE,
    dimnames = list("to" = c(10, 30, 20), "from" = c(10, 30, 20))
  )
  class(expected) = "fa_tran_mat_p"
  expect_equal(transition_matrix(s), expected)
})

test_that("character and numeric facies names yield identical results", {
  s1 = as_stratcol(runif(16), rep(c(2, 1, 4, 3), 4))
  s2 = rename_facies(s1, as.character(unique_facies_names(s1)))
  expect_equal(transition_matrix(s1), transition_matrix(s2))
})
