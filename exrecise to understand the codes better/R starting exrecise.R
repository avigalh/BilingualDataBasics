#Exercises in R and/or Python
library(tidyverse)
library(stringr)

#Split the string into a sequence (a list in Python, a vector in R) of separate responses.
responses <- "agree, neutral, agree, strongly agree, disagree, agree"
seperate_responses<- str_split_1(responses, ", ")
seperate_responses

#Count how many responses are "agree".
how_many_agree <- sum(seperate_responses == "agree")
how_many_agree

#Make a named lookup (a dict in Python, a named vector or list in R) that maps each of the five
#Likert labels ("strongly disagree" to "strongly agree") to a score from 1 to 5. Use it to find
#the score for "neutral".
likert_labels <- list("strongly disagree" = 1, "disagree" = 2, "neutral" =3, "agree" =4, "strongly agree" =5)
likert_labels[["neutral"]]
likert_labels[seperate_responses]
likert_labels_as_named_vector <- c("strongly disagree" = 1, "disagree" = 2, "neutral" = 3, "agree" = 4, "strongly agree" =5)
likert_labels_as_named_vector["neutral"]
likert_labels_as_named_vector[seperate_responses]


#Write a function likert_score(label, reverse = FALSE/False) that returns the score (1 to
#5) for a Likert label, using your lookup from Exercise 1. If reverse is true, it should return the
#reversed score ("strongly agree" → 1). Give the function a docstring or comment explaining
#what it does. Then write at least three tests (with assert in Python or expect_equal() in R) and
#run them.
likert_score <- function(label, reverse = FALSE){
 score <- likert_labels_as_named_vector[[label]]
 if(reverse) {
   score <- 6-score
 } 
  score
}
likert_score("agree")
likert_score("agree", reverse = TRUE)
