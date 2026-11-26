#Exercises in R and/or Python
import pandas as pd
from sklearn.linear_model import PoissonRegressor

#Split the string into a sequence (a list in Python, a vector in R) of separate responses.
responses = "agree, neutral, agree, strongly agree, disagree, agree"
seperate_responses = responses.split(", ")

#Count how many responses are "agree".
how_many_agree = seperate_responses.count("agree")
how_many_agree

#Make a named lookup (a dict in Python, a named vector or list in R) that maps each of the five
#Likert labels ("strongly disagree" to "strongly agree") to a score from 1 to 5. Use it to find
#the score for "neutral".
likert_labels = {"strongly disagree": 1, "disagree": 2, "neutral": 3, "agree": 4, "strongly agree": 5}
likert_labels["neutral"]

#Write a function likert_score(label, reverse = FALSE/False) that returns the score (1 to
#5) for a Likert label, using your lookup from Exercise 1. If reverse is true, it should return the
#reversed score ("strongly agree" → 1). Give the function a docstring or comment explaining
#what it does. Then write at least three tests (with assert in Python or expect_equal() in R) and
#run them.
def likert_score(label, reverse = False):
    score = likert_labels[label]
    if(reverse):
        score = 6- score
    return score 

likert_score("agree")
likert_score("agree", reverse = True)
