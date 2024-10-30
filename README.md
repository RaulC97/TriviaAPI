# Project 5 - *Trivia Game*

Submitted by: **Raul Chavez**

**Trivia Game** is an app that gets you a list of questions, multiple choice or true/false, from several categories, and difficuties. All questions are gathered using TriviaDatabase API 

Time spent: **16** hours spent in total

## Required Features

The following **required** functionality is completed:

- [x] App launches to an Options screen where user can modify the types of questions presented when the game starts. Users should be able to choose:
  - [x] Number of questions
  - [x] Category of questions
  - [x] Difficulty of questions
  - [x] Type of questions (Multiple Choice or True False)
- [x] User can tap a button to start trivia game, this presents questions and answers in a List or Card view.
  - Hint: For Card view visit your FlashCard app. List view is an equivalent to UITableView in UIKit. Much easier to use!
- [x] Selected choices are marked as user taps their choice (but answered is not presented yet!)
- [x] User can submit choices and is presented with a score on trivia game
 
The following **optional** features are implemented:

- [x] User has answer marked as correct or incorrect after submitting choices (alongside their score).
- [x] Implement a timer that puts pressure on the user! Choose any time that works and auto submit choices after the timer expires. 

The following **additional** features are implemented:



## Video Walkthrough

Here's a walkthrough of implemented user stories:

![Project5Demo](https://github.com/user-attachments/assets/76e167ff-a6fe-4503-9990-a410bc60b2fe)

When you start the app, the default parameters for the picking questions is 'Number of questions: 1, 'select category: Any category, Difficulty: Any difficulty, Select Type: Any Type, Select Timer: 30 seconds'

In the demo, you can see me change the number of questions from 1 to 3. See a list of categories, and selecte a new one, use the slider to change the difficulty, and the type of questions present, and selecte a timer

After I fill out the parameters, I click on the Start Trivia button, that navigates me to a different screen. In the new screen you can see the questions, along with answers for each questions, and a timer that is counting down. After clicking on the 
show results button, an alert appears showing how many questions you got correct.

I demonstrate what happens when the timer reaches 0, you get and alert, and questions you did not enter in get a red x mark to them


## Notes

I had issues with the navigation sending over the title, and Start trivia button to the new view, but managed to fix it by including it into the navigation stack.

I also had an issue with the countdown timer but I saw a helpful video from Paul Hundson that cleared everything up : https://www.hackingwithswift.com/books/ios-swiftui/counting-down-with-a-timer

## License

    Copyright [yyyy] [name of copyright owner]

    Licensed under the Apache License, Version 2.0 (the "License");
    you may not use this file except in compliance with the License.
    You may obtain a copy of the License at

        http://www.apache.org/licenses/LICENSE-2.0

    Unless required by applicable law or agreed to in writing, software
    distributed under the License is distributed on an "AS IS" BASIS,
    WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
    See the License for the specific language governing permissions and
    limitations under the License.
