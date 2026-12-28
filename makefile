README.md: guessinggame.sh
  echo "# Guessing Game Project" > README.md
	echo "" >> README.md
	echo "**Date and time when make was run:** $(shell date)" >> README.md
	echo "" >> README.md
	echo "**Number of lines of code in guessinggame.sh:** $(shell wc -l < guessinggame.sh)" >> README.md
