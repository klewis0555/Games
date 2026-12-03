# Overview
Mastermind is a game that is also sometimes called bulls and cows.

Clean this up later
## Basics
- 4-6 digit code
- some use numbers, some use colors
- some allow repeats or blanks
- code breaker has a certain number of guesses
- each guess gets a result showing how correct they were
  - a correct value in the correct position is a bull
  - a correct value in the wrong position is a cow
- keep guessing until either they crack the code or they run out of guesses

## Rogue-lite elements
- Start with set amount of money
- Place a bet, minimum of $1 each guess
- Get money back based on number of factors
  - How many guesses so far
  - How much money they put in
  - How much information they have (cows and pulls)
- Lose the money if guess is wrong
  - Maybe money goes into a negative pot or something so it's not lost outright
  - Maybe you get a certain amount of money back for each bull or cow
- Can get modifiers to increase correct amount
  - Static modifiers that apply to every guess
  - Semi-static modifier that apply to certain guesses
  - Random modifiers that apply to specific criteria (single guesses, entire game)
  - Maybe modifiers live in a deck that you get to build
- Maybe when you choose a color, it is physically pulled like a ball from a stack
  - each ball has a chance to have modifiers on them, so you can save it for a guess you know is right

