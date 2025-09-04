<!DOCTYPE html>
<html lang="th">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>ความลับแห่งศิลาโบราณ - เกมแก้ปริศนา</title>
    <!-- Tailwind CSS CDN for modern and responsive styling -->
    <script src="https://cdn.tailwindcss.com"></script>
    <!-- Inter font for better readability -->
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600;700&display=swap" rel="stylesheet">
    <style>
        /* Base styles for body, font, background */
        body {
            font-family: 'Inter', sans-serif;
            background-color: #1a202c; /* Dark background for a mysterious feel */
            color: #e2e8f0;
            display: flex;
            justify-content: center;
            align-items: flex-start; /* Align items to the top initially to allow scrolling */
            min-height: 100vh; /* Minimum height for full viewport */
            padding: 2rem;
            box-sizing: border-box; /* Include padding in element's total width and height */
            background-image: url('https://placehold.co/1920x1080/1a202c/e2e8f0?text=Ancient%20Ruins%20Background'); /* Placeholder for a themed background */
            background-size: cover; /* Cover the entire area */
            background-position: center; /* Center the background image */
            background-attachment: fixed; /* Keep background fixed during scroll */
        }

        /* Styling for the main game container */
        .game-container {
            background-color: rgba(26, 32, 44, 0.9); /* Slightly transparent dark background */
            border-radius: 1.5rem; /* More rounded corners for modern look */
            box-shadow: 0 20px 25px -5px rgba(0, 0, 0, 0.5), 0 10px 10px -5px rgba(0, 0, 0, 0.4); /* Deep shadow for depth */
            max-width: 900px; /* Wider container for better content display */
            width: 100%; /* Full width up to max-width */
            padding: 2.5rem;
            margin-top: 2rem; /* Give some space from the top */
            display: flex;
            flex-direction: column; /* Stack children vertically */
            gap: 1.5rem; /* Space between sections */
            border: 2px solid #4a5568; /* Subtle border for definition */
        }

        /* Styling for main title */
        h1 {
            font-size: 2.5rem; /* Larger title */
            font-weight: 700; /* Bold */
            color: #f7fafc; /* Lightest color */
            text-align: center;
            margin-bottom: 1rem;
            text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.7); /* Text shadow for emphasis */
        }

        /* Styling for subtitle */
        h2 {
            font-size: 1.75rem; /* Larger subtitle */
            font-weight: 600; /* Semi-bold */
            color: #a0aec0; /* Lighter grey */
            text-align: center;
            margin-bottom: 1.5rem;
        }

        /* Styling for puzzle and game over sections */
        .puzzle-section, .game-over-section {
            background-color: #2d3748; /* Slightly lighter dark background for sections */
            border-radius: 1rem; /* Rounded corners */
            padding: 2rem;
            border: 1px solid #4a5568;
            box-shadow: inset 0 2px 4px rgba(0, 0, 0, 0.2); /* Inner shadow for depth */
            position: relative; /* For hint button positioning */
        }

        /* Styling for general puzzle text */
        .puzzle-text {
            font-size: 1.15rem;
            line-height: 1.8; /* Increased line height for readability */
            margin-bottom: 1.5rem;
            color: #cbd5e0; /* Off-white color */
        }

        /* Styling for puzzle images */
        .puzzle-image {
            max-width: 100%; /* Ensure image fits container */
            height: auto;
            border-radius: 0.75rem;
            margin-bottom: 1.5rem;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.3);
            border: 1px solid #4a5568;
        }

        /* Styling for input fields */
        .answer-input {
            width: 100%;
            padding: 0.75rem 1rem;
            border-radius: 0.5rem;
            border: 1px solid #4a5568;
            background-color: #1a202c;
            color: #e2e8f0;
            font-size: 1rem;
            transition: border-color 0.3s, box-shadow 0.3s; /* Smooth transitions for focus */
        }
        .answer-input:focus {
            outline: none; /* Remove default outline */
            border-color: #63b3ed; /* Blue focus */
            box-shadow: 0 0 0 3px rgba(66, 153, 225, 0.5); /* Blue glow on focus */
        }

        /* Styling for general action buttons */
        .action-button {
            background-color: #4299e1; /* Blue button */
            color: white;
            padding: 0.75rem 1.5rem;
            border-radius: 0.75rem;
            font-size: 1.1rem;
            font-weight: 600;
            cursor: pointer;
            transition: background-color 0.3s, transform 0.2s, box-shadow 0.3s; /* Interactive transitions */
            border: none;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.3); /* Button shadow */
        }
        .action-button:hover {
            background-color: #3182ce; /* Darker blue on hover */
            transform: translateY(-2px); /* Slight lift effect */
            box-shadow: 0 6px 8px rgba(0, 0, 0, 0.4);
        }
        .action-button:active {
            transform: translateY(0); /* Press down effect */
            box-shadow: 0 2px 4px rgba(0, 0, 0, 0.3);
        }
        .action-button:disabled {
            background-color: #a0aec0; /* Grey when disabled */
            cursor: not-allowed;
            transform: none;
            box-shadow: none;
        }

        /* Styling for hint button */
        .hint-button {
            position: absolute;
            top: 1.5rem;
            right: 1.5rem;
            background-color: #ecc94b; /* Yellow for hint */
            color: #2d3748; /* Dark text for contrast */
            padding: 0.5rem 1rem;
            border-radius: 0.5rem;
            font-size: 0.9rem;
            font-weight: 600;
            cursor: pointer;
            transition: background-color 0.3s, transform 0.2s, box-shadow 0.3s;
            border: none;
            box-shadow: 0 2px 4px rgba(0, 0, 0, 0.2);
        }
        .hint-button:hover {
            background-color: #d69e2e; /* Darker yellow on hover */
            transform: translateY(-1px);
            box-shadow: 0 3px 5px rgba(0, 0, 0, 0.3);
        }
        .hint-button:disabled {
            background-color: #a0aec0;
            cursor: not-allowed;
            transform: none;
            box-shadow: none;
        }

        /* Styling for hint text display */
        .hint-text {
            margin-top: 1rem;
            font-style: italic;
            color: #cbd5e0;
            background-color: #4a5568; /* Darker background for hint box */
            padding: 0.75rem;
            border-radius: 0.5rem;
            border-left: 4px solid #ecc94b; /* Yellow accent bar */
        }

        /* Styling for feedback messages (correct/incorrect) */
        .feedback-message {
            margin-top: 1rem;
            padding: 0.75rem;
            border-radius: 0.5rem;
            font-weight: 600;
        }
        .feedback-correct {
            background-color: #48bb78; /* Green for correct */
            color: white;
        }
        .feedback-incorrect {
            background-color: #e53e3e; /* Red for incorrect */
            color: white;
        }

        /* Styling for game over section */
        .game-over-section {
            text-align: center;
        }
        .game-over-section h3 {
            font-size: 2rem;
            color: #48bb78; /* Green for success */
            margin-bottom: 1rem;
        }
        .game-over-section p {
            font-size: 1.1rem;
            color: #cbd5e0;
            margin-bottom: 2rem;
        }

        /* Responsive adjustments for smaller screens */
        @media (max-width: 768px) {
            .game-container {
                padding: 1.5rem;
                margin-top: 1rem;
            }
            h1 {
                font-size: 2rem;
            }
            h2 {
                font-size: 1.25rem;
            }
            .puzzle-section {
                padding: 1.5rem;
            }
            .hint-button {
                top: 1rem;
                right: 1rem;
                padding: 0.4rem 0.8rem;
                font-size: 0.8rem;
            }
            .flex-col { /* Ensure elements stack on small screens */
                flex-direction: column;
            }
            .sm\:w-auto { /* Reset width for small screens for buttons */
                width: 100%;
            }
        }
    </style>
</head>
<body>
    <div class="game-container">
        <h1>ความลับแห่งศิลาโบราณ</h1>
        <h2 id="game-subtitle">การผจญภัยเพื่อไขปริศนาแห่งอารยธรรมที่สาบสูญ</h2>

        <!-- Introduction Section -->
        <div id="intro-section" class="puzzle-section">
            <p class="puzzle-text">
                ยินดีต้อนรับสู่ "ความลับแห่งศิลาโบราณ"! คุณคือนักสำรวจผู้กล้าหาญที่ได้รับภารกิจให้ถอดรหัสปริศนาที่ถูกซ่อนไว้ในซากปรักหักพังของอารยธรรมโบราณ "เซริเดีย" เพื่อเปิดเผยพลังที่หลับใหลอยู่เบื้องหลังศิลาศักดิ์สิทธิ์ที่เล่าขานกันมานับพันปี แต่ละปริศนาจะนำคุณเข้าใกล้ความจริงมากขึ้นเรื่อยๆ จงใช้ไหวพริบ การสังเกต และการทำงานเป็นทีม (ถ้าคุณเล่นกับเพื่อน) เพื่อไขรหัสเหล่านี้
            </p>
            <p class="puzzle-text">
                คำใบ้จะกระจัดกระจายไปตามสถานที่สำคัญต่างๆ ในเมืองจำลองแห่งนี้ ซึ่งบางครั้งคุณอาจต้องมองหาในสิ่งที่ไม่คาดคิด คุณพร้อมหรือยังที่จะเริ่มต้นการผจญภัยครั้งยิ่งใหญ่?
            </p>
            <div class="flex justify-center mt-6">
                <button id="start-game-button" class="action-button">เริ่มการผจญภัย</button>
            </div>
        </div>

        <!-- Game Section -->
        <div id="game-section" class="hidden">
            <div id="puzzle-display" class="puzzle-section">
                <button id="hint-button" class="hint-button">ขอคำใบ้</button>
                <h3 class="text-xl font-bold mb-4 text-white" id="location-name"></h3>
                <p class="puzzle-text" id="puzzle-text"></p>
                <img id="puzzle-image" class="puzzle-image hidden" alt="รูปภาพปริศนา">
                <div id="hint-area" class="hint-text hidden"></div>

                <div class="flex flex-col sm:flex-row gap-4 mt-6">
                    <input type="text" id="answer-input" class="answer-input flex-grow" placeholder="ป้อนคำตอบของคุณที่นี่...">
                    <button id="submit-answer-button" class="action-button sm:w-auto">ส่งคำตอบ</button>
                </div>
                <div id="feedback-area" class="feedback-message hidden"></div>
            </div>
        </div>

        <!-- Game Over Section -->
        <div id="game-over-section" class="game-over-section hidden">
            <h3>ภารกิจสำเร็จ!</h3>
            <p>คุณได้ไขปริศนาทั้งหมดและเปิดเผยความลับแห่งศิลาโบราณได้สำเร็จ อารยธรรมเซริเดียจะจดจำความกล้าหาญของคุณ!</p>
            <p>คะแนนของคุณ: <span id="final-score" class="font-bold text-lg text-yellow-300"></span></p>
            <button id="restart-game-button" class="action-button mt-6">เริ่มเกมใหม่</button>
        </div>
    </div>

    <script>
        // Global variables for Firebase configuration (if storage were implemented in a real app)
        // These variables are provided by the Canvas environment if available.
        const appId = typeof __app_id !== 'undefined' ? __app_id : 'default-app-id';
        const firebaseConfig = typeof __firebase_config !== 'undefined' ? JSON.parse(__firebase_config) : null;
        const initialAuthToken = typeof __initial_auth_token !== 'undefined' ? __initial_auth_token : null;

        // Get references to DOM elements
        const introSection = document.getElementById('intro-section');
        const gameSection = document.getElementById('game-section');
        const gameOverSection = document.getElementById('game-over-section');
        const startGameButton = document.getElementById('start-game-button');
        const restartGameButton = document.getElementById('restart-game-button');
        const locationNameDisplay = document.getElementById('location-name');
        const puzzleTextDisplay = document.getElementById('puzzle-text');
        const puzzleImageDisplay = document.getElementById('puzzle-image');
        const answerInput = document.getElementById('answer-input');
        const submitAnswerButton = document.getElementById('submit-answer-button');
        const hintButton = document.getElementById('hint-button');
        const hintArea = document.getElementById('hint-area');
        const feedbackArea = document.getElementById('feedback-area');
        const finalScoreDisplay = document.getElementById('final-score');
        const gameSubtitle = document.getElementById('game-subtitle');

        // Game state variables
        let currentPuzzleIndex = 0; // Tracks the current puzzle being displayed
        let score = 0; // Player's current score

        // Define the array of puzzles. Each puzzle is an object with specific properties.
        const puzzles = [
            {
                location: "จตุรัสแห่งรุ่งอรุณ",
                text: "เบาะแสแรกของคุณอยู่ในจตุรัสแห่งรุ่งอรุณที่มีรูปปั้นสิงโตหินโบราณตั้งตระหง่านอยู่บนฐานสี่เหลี่ยมจัตุรัส มีข้อความสลักอยู่ด้านล่างรูปปั้น: 'เริ่มต้นที่ 5, บวกด้วยจำนวนขาของแมงมุม, ลบด้วยจำนวนตัวอักษรของคำว่า 'ศิลา', นั่นคือตัวเลขนำทางของคุณ' ตัวเลขนำทางคืออะไร?",
                image: "https://placehold.co/600x400/3182ce/ffffff?text=รูปปั้นสิงโตหิน",
                answer: "10", // Calculation: 5 + 8 (spider legs) - 3 ('ศิลา' has 3 letters) = 10
                hint: "แมงมุมมีกี่ขา? คำว่า 'ศิลา' มีกี่ตัวอักษร?"
            },
            {
                location: "ห้องสมุดลับแห่งนักปราชญ์",
                text: "คุณมาถึงทางเข้าห้องสมุดลับที่ถูกซ่อนไว้ ในภาพนี้มีสัญลักษณ์หนึ่งที่ซ่อนอยู่ จงบอกสัญลักษณ์ที่แตกต่างไปจากพวกและเป็นกุญแจสู่บทต่อไป (พิมพ์ชื่อสัญลักษณ์นั้น)",
                image: "https://placehold.co/600x400/9b2c2c/ffffff?text=X%20X%20X%20X%20O%20X%20X%20X%20X", // Visual hint: one 'O' among 'X's
                answer: "O", // The distinct symbol
                hint: "มองหาสิ่งที่ไม่เหมือนกับเพื่อนๆ ของมันในภาพ"
            },
            {
                location: "ตลาดแสงจันทร์",
                text: "คุณมาถึงตลาดแสงจันทร์ที่คึกคัก ในใจกลางตลาดมีร้านขายเครื่องเทศเก่าแก่ที่ประดับด้วยโคมไฟกระดาษ 7 ดวง โคมไฟดวงที่สามจากซ้ายมือมีอักษรโบราณสลักไว้ อักษรนั้นคือ 'A' จากนั้นเดินไปที่แผงขายผ้าไหมถัดไป แผงผ้าไหมนี้มีผ้าสีฟ้า 3 ผืน, สีแดง 2 ผืน, และสีทอง 1 ผืน หากคุณเรียงผ้าตามลำดับสีรุ้งโดยเริ่มจากสีแดง 'R', 'O', 'Y', 'G', 'B', 'I', 'V' ผ้าสีใดจะอยู่ตรงกลาง?",
                image: "https://placehold.co/600x400/d69e2e/ffffff?text=ตลาดแสงจันทร์",
                answer: "น้ำเงิน", // Assuming arrangement of available colors (Red, Blue, Gold) with Blue being the middle of primary colors. The 'A' is a red herring.
                hint: "อักษรบนโคมไฟไม่เกี่ยวกับปริศนาหลัก ลองจัดเรียงสีผ้าตามลำดับสีรุ้งที่คุณรู้จัก"
            },
            {
                location: "หอคอยแห่งกาลเวลา",
                text: "สุดท้าย คุณมาถึงหอคอยแห่งกาลเวลาที่สูงตระหง่าน ที่ฐานของหอคอยมีนาฬิกาแดดโบราณที่ไม่เดินแล้ว บนพื้นดินรอบๆ มีตัวเลข 1, 2, 3, 4, 5 เรียงกันอยู่ สังเกตเงาของเข็มนาฬิกาแดด มันชี้ไปที่ตัวเลขหนึ่งเป็นเวลา 3 วินาที จากนั้นจะขยับไปชี้อีกตัวเลขหนึ่งเป็นเวลา 5 วินาที ตัวเลขทั้งสองรวมกันคือคำตอบสุดท้ายของคุณ (พิมพ์ตัวเลขสองหลักติดกัน)",
                image: "https://placehold.co/600x400/718096/ffffff?text=หอคอยแห่งกาลเวลา",
                answer: "35", // This puzzle requires an assumption about which numbers the shadow points to, for example 3 and 5. This simulates a real-world observation.
                hint: "คิดถึงตัวเลขบนนาฬิกาแดดและการเปลี่ยนแปลงของเงาอย่างต่อเนื่อง"
            }
        ];

        /**
         * @function displayPuzzle
         * @description Renders the current puzzle's information (location, text, image, etc.)
         * and resets UI elements for the new puzzle.
         */
        function displayPuzzle() {
            const puzzle = puzzles[currentPuzzleIndex]; // Get the current puzzle object
            locationNameDisplay.textContent = `สถานที่: ${puzzle.location}`; // Update location name
            puzzleTextDisplay.textContent = puzzle.text; // Update puzzle text
            puzzleImageDisplay.src = puzzle.image; // Set puzzle image source
            puzzleImageDisplay.classList.remove('hidden'); // Show image
            hintArea.classList.add('hidden'); // Hide hint area
            answerInput.value = ''; // Clear the input field
            feedbackArea.classList.add('hidden'); // Hide feedback message
            hintButton.disabled = false; // Enable hint button for the new puzzle
            updateButtonState(); // Update the submit button's disabled state
        }

        /**
         * @function updateButtonState
         * @description Enables or disables the submit button based on whether
         * the answer input field is empty.
         */
        function updateButtonState() {
            submitAnswerButton.disabled = answerInput.value.trim() === '';
        }

        /**
         * @function showFeedback
         * @description Displays a feedback message (correct/incorrect) to the user.
         * @param {string} message - The message to display.
         * @param {boolean} isCorrect - True if the answer was correct, false otherwise.
         */
        function showFeedback(message, isCorrect) {
            feedbackArea.textContent = message; // Set feedback message
            feedbackArea.classList.remove('hidden', 'feedback-correct', 'feedback-incorrect'); // Remove previous states
            if (isCorrect) {
                feedbackArea.classList.add('feedback-correct'); // Apply correct feedback style
            } else {
                feedbackArea.classList.add('feedback-incorrect'); // Apply incorrect feedback style
            }
        }

        // --- Event Listeners ---

        /**
         * @event startGameButton:click
         * @description Handles the click event for the "Start Game" button.
         * Hides the intro section, shows the game section,
         * resets game state, and displays the first puzzle.
         */
        startGameButton.addEventListener('click', () => {
            introSection.classList.add('hidden'); // Hide introduction
            gameSection.classList.remove('hidden'); // Show game section
            gameSubtitle.textContent = "ไขปริศนาเพื่อเปิดเผยความลับ"; // Update subtitle
            currentPuzzleIndex = 0; // Reset puzzle index
            score = 0; // Reset score
            displayPuzzle(); // Display the first puzzle
        });

        /**
         * @event submitAnswerButton:click
         * @description Handles the click event for the "Submit Answer" button.
         * Checks the user's answer against the correct answer,
         * updates the score, and progresses the game (next puzzle or game over).
         */
        submitAnswerButton.addEventListener('click', () => {
            const userAnswer = answerInput.value.trim(); // Get trimmed user input
            const correctAnswer = puzzles[currentPuzzleIndex].answer; // Get correct answer for current puzzle

            if (userAnswer.toLowerCase() === correctAnswer.toLowerCase()) {
                score += 100; // Award points for correct answer
                showFeedback('ถูกต้อง! คุณได้ไขปริศนาสำเร็จ', true); // Show correct feedback
                currentPuzzleIndex++; // Move to the next puzzle

                if (currentPuzzleIndex < puzzles.length) {
                    // If there are more puzzles, move to the next one after a delay
                    setTimeout(() => {
                        displayPuzzle();
                    }, 1500); // 1.5 seconds delay
                } else {
                    // All puzzles solved, end the game
                    setTimeout(() => {
                        gameSection.classList.add('hidden'); // Hide game section
                        gameOverSection.classList.remove('hidden'); // Show game over section
                        gameSubtitle.textContent = "ยินดีด้วย! ภารกิจสำเร็จ!"; // Update subtitle
                        finalScoreDisplay.textContent = score; // Display final score
                    }, 1500);
                }
            } else {
                showFeedback('คำตอบไม่ถูกต้อง ลองใหม่อีกครั้ง!', false); // Show incorrect feedback
                score = Math.max(0, score - 20); // Deduct points, ensure score doesn't go below 0
            }
        });

        /**
         * @event hintButton:click
         * @description Handles the click event for the "Hint" button.
         * Displays the hint for the current puzzle and deducts score.
         * The hint button is disabled after being used once per puzzle.
         */
        hintButton.addEventListener('click', () => {
            const puzzle = puzzles[currentPuzzleIndex];
            // Check if a hint exists and if the hint area is currently hidden (meaning hint hasn't been used yet for this puzzle)
            if (puzzle.hint && hintArea.classList.contains('hidden')) {
                hintArea.textContent = `คำใบ้: ${puzzle.hint}`; // Display the hint text
                hintArea.classList.remove('hidden'); // Show the hint area
                hintButton.disabled = true; // Disable hint button to prevent multiple uses per puzzle
                score = Math.max(0, score - 50); // Deduct points for using a hint
            }
        });

        /**
         * @event answerInput:input
         * @description Handles the 'input' event for the answer input field.
         * Updates the state of the submit button (enabled/disabled).
         */
        answerInput.addEventListener('input', updateButtonState);

        /**
         * @event restartGameButton:click
         * @description Handles the click event for the "Restart Game" button.
         * Resets the game state and returns to the introduction screen.
         */
        restartGameButton.addEventListener('click', () => {
            gameOverSection.classList.add('hidden'); // Hide game over screen
            introSection.classList.remove('hidden'); // Show introduction screen
            gameSubtitle.textContent = "การผจญภัยเพื่อไขปริศนาแห่งอารยธรรมที่สาบสูญ"; // Reset subtitle
            currentPuzzleIndex = 0; // Reset puzzle index
            score = 0; // Reset score
            updateButtonState(); // Reset submit button state
        });

        // Initial setup when the page loads
        updateButtonState(); // Set the initial state of the submit button (disabled as input is empty)
    </script>
</body>
</html>
