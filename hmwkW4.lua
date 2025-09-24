-- Library for generating random number 
math.randomseed(os.time())

-- Initialize variables
randomNum = 0
userGuess = 0
minNum = 0
maxNum = 100
newGame = 'y'



-- Game start
while newGame == 'y' do

--Generating random number for each game
randomNum = math.random(minNum,maxNum)

-- putting the number of guesses inside of the loop to keep the game going
numOfGuesses = 7

    -- Welcome message
        print("\nWelcome to the random number guesser!")
        print("The game has started.")

    while numOfGuesses > 0 do
        print("Enter a number: ") 
    userGuess = tonumber(io.read())

    -- Error checking
    while userGuess == nil do
        print("Invalid input. Please enter a valid number")
        userGuess = tonumber(io.read())
    end

-- Win messgae
    if userGuess == randomNum then
        print("You got it! Congratulations!")
        return

    -- Incorrect message
    else -- Decreasing the number of guesses until player runs out
        numOfGuesses = numOfGuesses - 1
        if numOfGuesses > 0 then
            print("Incorrect, please try again.")
            print("You have " .. numOfGuesses .. " guesses left.\n")
        else 
            print("You are out of guesses, try again! The number was: " .. randomNum)
            
        end
    end
end
    -- Repeat the game
    print('Would you like to go again? (y/n)')
        newGame = string.lower(io.read())
    end

    -- Exit message
print("Thanks for playing!")