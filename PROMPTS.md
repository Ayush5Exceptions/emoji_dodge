# PROMPTS

1.
```
This is a fresh flutter project with some initial folders created. You need to create a game named emoji dodge a quick mobile arcade game.

Game Details are - 

Home Screen – Title, short description, and Start Game button.
Gameplay Screen – Player at bottom, falling emojis, live score.

Game Concept:

You control a character at the bottom of the screen.
Random emojis fall from the top.
Your job is to dodge them and survive as long as possible.
If any emoji hits your character → Game Over.

For controlls You can use drag gesture to move the character.
Scoring will be based on time, Give 1 point in every 2 seconds.

Create Moder Game UI with smooth animations and good visuals

Key Points - 
Use proper state management with GetX
No logics in UI fiels all in controller
Code should be clean, use reusable widgets when possible

You must include:

README.md → Project Overview, tech stack - Flutter in this case, how to run project.

PROMPTS.md → Actual AI prompts I gave to you. Every time I give you instruction just add it in prompts.md in order.
```

2.
```
Great now lets have some new things - 
1. Display high score in home use get storage save high score. Every time game over check if it is greater that previous high score save new score. 
2. After every 30 sec increase difficulty more emoji will start falling. Ever 30 sec increase difficulty

Do not go for test cases for now just development
```

3.
```
Increase difficulty after 15 sec instead of 30 sec
```

4.
```
The level counter in game screen is not updating in every 15 sec it should increase difficulty and update level like 1 to 2
```

5.
```
You can animate the background also the colourfull circles can move a bit more currently they are moving verl less or slowly
```

6.
```
[tools.md](tools.md) update tools.md with details - 
AI tool used CodeX with model GPT-5.3-Codex
```
