#!/usr/bin/bash

# This is the database for the fastfetch config script. I use this to
# automatically modify the fasstfetch script template without having
# to edit it directly.

# Substitution Variables
# These variables point to a string in the Template config to be
# sourced by sed for replacement.
# It is best to keep these untouched.
x="REPLACE THIS PART!"
y="REPLACE THIS! 1"
z="REPLACE THIS! 2"
v="REPLACE THIS! 3"
V="REPLACE THIS! 4"

# Substitution Arrays
# This variable points to the assets directory of fastfetch dotfiles,
# which is dynamically controlled by the RNG $NUM.
# It is best to keep this untouched.
a=/home/hibi/Dotfiles/fastfetch/assets/"$NUM".png

###################
#   Line Notes    #
###################
# The lines in the fastfetch config is determined by an array that based
# on the value of $NUM. The Fastfetch config file looks like this:
#
# Quotation Marks                                             | <
# First line                                                  |
# Second line                                                 | < Keep the text justfied to this line!! The quotation marks keep this margin clear!
# Third line                                                  |
# Quotation Marks                                             |

# Character meaning!

# x=()

# First line
b=("It is that ultimate principle by which the many, which are"
  "Be patient toward all that is unsolved in your heart"
  "There is no feeling, no idea, no volition which is not"
  "Fire is the test of gold; adversity of strong men. God"
  "something"
  "something"
  "something"
  "something"
  "something"
  "something"
  "something"
  "something")

# Second line
c=("the universe disjunctively, become the one actual occasion"
  "and to try to love the questions themselves like locked"
  "undergoing change every moment; if a mental state ceased to"
  "does not create a pampered luxury for the good man; he,"
  "something"
  "something"
  "something"
  "something"
  "something"
  "something"
  "something"
  "something")

# Third line
d=("which is the universe conjunctively."
  "and like books that are written in a very fragile tongue."
  "vary, its duration would cease to flow."
  "tests him, he hardens him, he fits him for his own service"
  "something"
  "something"
  "something"
  "something"
  "something"
  "something"
  "something"
  "something")

e=("something"
  " "
  " "
  " "
  "something"
  "something"
  "something"
  "something"
  "something"
  "something"
  "something"
  "something")

# Note to self
# Figure out how to add a fourth line.
