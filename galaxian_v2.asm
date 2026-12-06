STACK SEGMENT PARA STACK
	DB 64 DUP (' ')
STACK ENDS

DATA SEGMENT PARA 'DATA'

	WINDOW_WIDTH DW 140h   					;the width of the window (320 pixels)
	WINDOW_HEIGHT DW 0C8h  					;the height of the window (200 pixels)
	WINDOW_BOUNDS DW 6     					;variable used to check collisions early

	TIME_AUX DB 0 							;variable used when checking if the time has changed
	GAME_ACTIVE DB 1						;is the game active? (1 -> Yes, 0 -> No (game over))
	EXITING_GAME DB 0						;is the player exiting the game? (1 -> Yes, 0 -> No)
	CURRENT_SCENE DB 0						;the index of the current scene (0 -> main menu, 1 -> game)
	GAME_PAUSED DB 0						;is the game paused? (1 -> Yes, 0 -> No)               [V2]

	TEXT_SCORE DB 'SCORE: 0000','$'			;text with the score (the digits are at positions 7, 8, 9 and 10)
	TEXT_WAVE DB 'WAVE: 1','$'				;text with the current wave (the digit is at position 6)
	TEXT_LIVES DB 'LIVES: 3','$'			;text with the lives left (the digit is at position 7)  [V2]
	TEXT_HIGH_SCORE DB 'HI-SCORE: 0000','$'	;best score of the session (digits at positions 10 to 13) [V2]
	TEXT_NEW_HIGH_SCORE DB 'NEW HIGH SCORE!','$' ;text shown when the record is beaten               [V2]
	TEXT_PAUSED DB 'PAUSED','$'				;text with the pause menu title                       [V2]
	TEXT_PAUSED_CONTINUE DB 'Press P to continue','$' ;text with the continue message            [V2]
	TEXT_PAUSED_MAIN_MENU DB 'Press E for main menu','$' ;text with the main menu message        [V2]
	TEXT_GAME_OVER_TITLE DB 'GAME OVER', '$' ;text with the game over menu title
	TEXT_GAME_OVER_PLAY_AGAIN DB 'Press R to play again', '$' ;text with the game over play again message
	TEXT_GAME_OVER_MAIN_MENU DB 'Press E to exit to main menu', '$' ;text with the game over menu message
	TEXT_MAIN_MENU_TITLE DB 'G A L A X I A N', '$' ;text with the main menu title
	TEXT_MAIN_MENU_START DB 'START GAME - S KEY', '$' ;text with the start game message
	TEXT_MAIN_MENU_EXIT DB 'EXIT GAME - E KEY', '$' ;text with the exit game message
	TEXT_MAIN_MENU_MOVE DB 'A/D OR ARROWS - MOVE', '$' ;text with the movement controls
	TEXT_MAIN_MENU_FIRE DB 'SPACE - FIRE', '$' 		;text with the fire control
	TEXT_MAIN_MENU_PAUSE DB 'P - PAUSE', '$' 		;text with the pause control           [V2]

	SHIP_ORIGINAL_X DW 98h					;X position of the ship on the beginning of a game (center)
	SHIP_X DW 98h							;current X position (column) of the ship
	SHIP_Y DW 0B4h							;Y position (line) of the ship (it never changes)
	SHIP_WIDTH DW 10h						;ship width (16 pixels)
	SHIP_HEIGHT DW 06h						;ship height (6 pixels)
	SHIP_VELOCITY DW 06h					;how many pixels the ship moves per key press
	LIVES DB 3								;how many lives the player has left                   [V2]
	INVULNERABLE_TIMER DB 0					;frames left without taking damage after losing a life [V2]
	NEW_HIGH_SCORE DB 0						;was the record beaten in the last game? (1 -> Yes)    [V2]

	BULLET_X DW 00h							;X position of the player bullet
	BULLET_Y DW 00h							;Y position of the player bullet
	BULLET_WIDTH DW 02h						;width of the bullets (player and enemy)
	BULLET_HEIGHT DW 05h					;height of the bullets (player and enemy)
	BULLET_VELOCITY DW 06h					;vertical velocity of the player bullet (moves up)
	BULLET_ACTIVE DB 0						;is the player bullet on screen? (1 -> Yes, 0 -> No)

	ENEMY_BULLET_X DW 00h					;X position of the enemy bullet
	ENEMY_BULLET_Y DW 00h					;Y position of the enemy bullet
	ENEMY_BULLET_ORIGINAL_VELOCITY DW 04h	;velocity of the enemy bullet on the first wave       [V2]
	ENEMY_BULLET_VELOCITY DW 04h			;vertical velocity of the enemy bullet (moves down)
	ENEMY_BULLET_ACTIVE DB 0				;is the enemy bullet on screen? (1 -> Yes, 0 -> No)
	SHOOTER_INDEX DW 00h					;index of the last enemy that fired

	ENEMY_COUNT DW 0Ch						;total number of enemies (2 rows x 6 columns = 12)
	ENEMIES_ALIVE DB 12 DUP (1)				;one byte per enemy (1 -> alive, 0 -> destroyed)
	ENEMIES_REMAINING DB 0Ch				;how many enemies are still alive
	;offsets of each enemy inside the formation (enemy 0 to 5 -> top row, enemy 6 to 11 -> bottom row)
	ENEMY_OFFSET_X DW 00h, 18h, 30h, 48h, 60h, 78h, 00h, 18h, 30h, 48h, 60h, 78h ;columns are 24 pixels apart
	ENEMY_OFFSET_Y DW 00h, 00h, 00h, 00h, 00h, 00h, 10h, 10h, 10h, 10h, 10h, 10h ;rows are 16 pixels apart
	ENEMY_COLOR DB 02h, 02h, 02h, 02h, 02h, 02h, 01h, 01h, 01h, 01h, 01h, 01h	 ;top row magenta, bottom row cyan
	ENEMY_WIDTH DW 0Ch						;enemy width (12 pixels)
	ENEMY_HEIGHT DW 06h						;enemy height (6 pixels)
	ENEMY_X DW 00h							;X position of the enemy being processed (filled by GET_ENEMY_POSITION)
	ENEMY_Y DW 00h							;Y position of the enemy being processed (filled by GET_ENEMY_POSITION)

	FORMATION_ORIGINAL_X DW 14h				;X position of the formation on the beginning of a wave
	FORMATION_ORIGINAL_Y DW 1Ch				;Y position of the formation on the beginning of a wave
	FORMATION_X DW 14h						;current X position of the formation (top left corner)
	FORMATION_Y DW 1Ch						;current Y position of the formation (top left corner)
	FORMATION_WIDTH DW 84h					;width of the whole formation (5 x 24 + 12 = 132 pixels)
	ENEMY_VELOCITY_X DW 02h					;X (horizontal) velocity of the formation
	ENEMY_ORIGINAL_SPEED DW 02h				;speed of the formation on the first wave
	ENEMY_SPEED DW 02h						;speed of the formation on the current wave
	ENEMY_DROP DW 08h						;how many pixels the formation goes down when it bounces
	WAVE_NUMBER DB 1						;current wave (it goes up every time all enemies are destroyed)

	RECT_X DW 00h							;X position of the rectangle to draw (used by DRAW_RECTANGLE)
	RECT_Y DW 00h							;Y position of the rectangle to draw
	RECT_WIDTH DW 00h						;width of the rectangle to draw
	RECT_HEIGHT DW 00h						;height of the rectangle to draw
	RECT_COLOR DB 00h						;color of the rectangle (0 black, 1 cyan, 2 magenta, 3 white)

	SOUND_TIMER DB 0						;how many frames the current sound will still be playing
	SOUND_SHOOT DW 03E2h					;frequency divisor for the shoot sound (1193180 / 1200 Hz)
	SOUND_HIT DW 05D3h						;frequency divisor for the enemy destroyed sound (1193180 / 800 Hz)
	SOUND_WAVE DW 0255h						;frequency divisor for the wave cleared sound (1193180 / 2000 Hz)
	SOUND_GAME_OVER DW 0F89h				;frequency divisor for the game over sound (1193180 / 300 Hz)
	SOUND_BOUNCE DW 052Eh					;frequency divisor for the formation bounce (1193180 / 900 Hz) [V2]
	SOUND_LIFE_LOST DW 0952h				;frequency divisor for the life lost sound (1193180 / 500 Hz)  [V2]

DATA ENDS


CODE SEGMENT PARA 'CODE'
		ASSUME CS: CODE, DS: DATA, SS: STACK ;tells the assembler which segment each segment register will point to

	MAIN PROC FAR
		PUSH DS								 ;push to the stack the DS SEGMENT
		SUB AX,AX   						 ;clean the AX register
		PUSH AX    						     ;push AX to the stack
		MOV AX, DATA						 ;save on the AX register the address of the DATA segment
		MOV DS, AX							 ;save on the DS segment the contents of AX
		POP AX								 ;release the top item form the stack to the AX register
		POP AX							     ;release the top item form the stack to the AX register

		CALL CLEAR_SCREEN					;set initial video mode configuration

		CHECK_TIME:							;time checking loop

			CMP EXITING_GAME, 01h
			JE START_EXIT_PROCESS

			CMP CURRENT_SCENE, 00h
			JE SHOW_MAIN_MENU

			CMP GAME_ACTIVE, 00h
			JE SHOW_GAME_OVER

			CMP GAME_PAUSED, 01h			;[V2] is the game paused?
			JE SHOW_PAUSE_MENU

			MOV AH, 2Ch 					;get system time
			INT 21h							;CH = hour CL = minute DH = second DL = 1/100 seconds

			CMP DL, TIME_AUX				;is the current time equal to the previous one (TIME_AUX)?
			JE CHECK_TIME					;if it is the same, check again

			;If it reaches this point, it's because the time has passed
			MOV TIME_AUX, DL 				;update time

			CALL CLEAR_SCREEN				;clear the screen by restarting the video mode

			CALL MOVE_SHIP					;move the ship and fire (check pressing of keys)

			CALL MOVE_BULLET				;move the player bullet and check if it hits an enemy

			CALL MOVE_ENEMIES				;move the formation and check if it reached the bottom

			CALL MOVE_ENEMY_BULLET			;move the enemy bullet and check if it hits the ship

			CALL UPDATE_SOUND				;turn off the speaker when the current sound ends

			CALL UPDATE_INVULNERABILITY		;[V2] count down the blinking time after losing a life

			CALL DRAW_SHIP					;draw the ship with the updated position

			CALL DRAW_BULLETS				;draw the player and enemy bullets

			CALL DRAW_ENEMIES				;draw the enemies that are still alive

			CALL DRAW_UI					;draw all the game User Interface

			JMP CHECK_TIME 					;after everything checks time again

			SHOW_GAME_OVER:
				CALL DRAW_GAME_OVER_MENU
				JMP CHECK_TIME

			SHOW_MAIN_MENU:
				CALL DRAW_MAIN_MENU
				JMP CHECK_TIME

			SHOW_PAUSE_MENU:				;[V2]
				CALL DRAW_PAUSE_MENU
				JMP CHECK_TIME

			START_EXIT_PROCESS:
				CALL CONCLUDE_EXIT_GAME
		RET
	MAIN ENDP


	MOVE_SHIP PROC NEAR						;process movement of the ship and firing

;		We read ALL the keys waiting in the keyboard buffer, so the ship doesn't keep moving after a key is released
		CHECK_NEXT_SHIP_KEY:
			;check if any key is being pressed (if not exit the procedure)
			MOV AH, 01h
			INT 16h
			JZ EXIT_SHIP_MOVEMENT			;ZF = 1, JZ -> Jump if Zero there is no key being pressed

			;check which key is being pressed (AL = ASCII character, AH = scan code)
			MOV AH, 00h
			INT 16h

			;if it is 'a', 'A' or the left arrow move left
			CMP AL, 'a'
			JE MOVE_SHIP_LEFT
			CMP AL, 'A'
			JE MOVE_SHIP_LEFT
			CMP AH, 4Bh						;4Bh is the scan code of the left arrow
			JE MOVE_SHIP_LEFT

			;if it is 'd', 'D' or the right arrow move right
			CMP AL, 'd'
			JE MOVE_SHIP_RIGHT
			CMP AL, 'D'
			JE MOVE_SHIP_RIGHT
			CMP AH, 4Dh						;4Dh is the scan code of the right arrow
			JE MOVE_SHIP_RIGHT

			;if it is the space bar fire a bullet
			CMP AL, ' '
			JE FIRE_BULLET

			;[V2] if it is 'p' or 'P' pause the game
			CMP AL, 'p'
			JE PAUSE_GAME
			CMP AL, 'P'
			JE PAUSE_GAME

			JMP CHECK_NEXT_SHIP_KEY			;any other key is ignored

		EXIT_SHIP_MOVEMENT:
			RET

		PAUSE_GAME:							;[V2]
			MOV GAME_PAUSED, 01h			;the main loop will show the pause menu
			RET

		MOVE_SHIP_LEFT:
			MOV AX, SHIP_VELOCITY
			SUB SHIP_X, AX

			MOV AX, WINDOW_BOUNDS
			CMP SHIP_X, AX
			JL FIX_SHIP_LEFT_POSITION
			JMP CHECK_NEXT_SHIP_KEY

			FIX_SHIP_LEFT_POSITION:
				MOV SHIP_X, AX
				JMP CHECK_NEXT_SHIP_KEY

		MOVE_SHIP_RIGHT:
			MOV AX, SHIP_VELOCITY
			ADD SHIP_X, AX

			MOV AX, WINDOW_WIDTH
			SUB AX, WINDOW_BOUNDS
			SUB AX, SHIP_WIDTH
			CMP SHIP_X, AX
			JG FIX_SHIP_RIGHT_POSITION
			JMP CHECK_NEXT_SHIP_KEY

			FIX_SHIP_RIGHT_POSITION:
				MOV SHIP_X, AX
				JMP CHECK_NEXT_SHIP_KEY

		FIRE_BULLET:
			CMP BULLET_ACTIVE, 01h			;only one bullet can be on screen at a time
			JNE CREATE_BULLET				;if there is none, create it
			JMP CHECK_NEXT_SHIP_KEY			;if there is already one, ignore the space bar
											;(JMP because CHECK_NEXT_SHIP_KEY is too far for a JE)
		CREATE_BULLET:

			MOV BULLET_ACTIVE, 01h

			;the bullet starts at the center of the ship (SHIP_X + 7) just above it
			MOV AX, SHIP_X
			ADD AX, 07h
			MOV BULLET_X, AX

			MOV AX, SHIP_Y
			SUB AX, BULLET_HEIGHT
			MOV BULLET_Y, AX

			MOV AX, SOUND_SHOOT				;play the shoot sound
			MOV BL, 04h						;for 4 frames
			CALL PLAY_SOUND
			JMP CHECK_NEXT_SHIP_KEY

	MOVE_SHIP ENDP


	MOVE_BULLET PROC NEAR					;process of the movement of the player bullet
		CMP BULLET_ACTIVE, 01h				;is there a bullet on screen?
		JE MOVE_BULLET_UP					;if there is, move it
		RET									;if not, there's nothing to do

		MOVE_BULLET_UP:
			MOV AX, BULLET_VELOCITY
			SUB BULLET_Y, AX				;the bullet goes up (Y gets smaller)

;			Check if the bullet has passed the top boundarie (BULLET_Y < 0 + WINDOW_BOUNDS)
;			If it has, the bullet disappears
			MOV AX, WINDOW_BOUNDS
			CMP BULLET_Y, AX
			JNL CHECK_BULLET_ENEMY_COLLISIONS ;if it's not less, the bullet is still on screen
			MOV BULLET_ACTIVE, 00h			;the bullet left the screen
			RET

;		Check if the bullet is colliding with any enemy that is still alive (SI = index of the enemy)
		CHECK_BULLET_ENEMY_COLLISIONS:
			MOV SI, 00h						;start with the first enemy

		CHECK_NEXT_ENEMY_HIT:
			CMP ENEMIES_ALIVE[SI], 00h		;is this enemy destroyed?
			JE SKIP_ENEMY_HIT				;if it is, skip it

			CALL GET_ENEMY_POSITION			;ENEMY_X and ENEMY_Y now have the position of this enemy

			;maxx1 > minx2 && minx1 < maxx2 && maxy1 > miny2 && miny1 < maxy2
			;BULLET_X + BULLET_WIDTH > ENEMY_X && BULLET_X < ENEMY_X + ENEMY_WIDTH
			;&& BULLET_Y + BULLET_HEIGHT > ENEMY_Y && BULLET_Y < ENEMY_Y + ENEMY_HEIGHT

			MOV AX, BULLET_X
			ADD AX, BULLET_WIDTH
			CMP AX, ENEMY_X
			JNG SKIP_ENEMY_HIT				;if there's no collision check the next enemy

			MOV AX, ENEMY_X
			ADD AX, ENEMY_WIDTH
			CMP BULLET_X, AX
			JNL SKIP_ENEMY_HIT				;if there's no collision check the next enemy

			MOV AX, BULLET_Y
			ADD AX, BULLET_HEIGHT
			CMP AX, ENEMY_Y
			JNG SKIP_ENEMY_HIT				;if there's no collision check the next enemy

			MOV AX, ENEMY_Y
			ADD AX, ENEMY_HEIGHT
			CMP BULLET_Y, AX
			JNL SKIP_ENEMY_HIT				;if there's no collision check the next enemy

;			If it reaches this point, the bullet is colliding with this enemy
			JMP ENEMY_DESTROYED

		SKIP_ENEMY_HIT:
			INC SI							;go to the next enemy
			CMP SI, ENEMY_COUNT				;have we checked all the enemies?
			JL CHECK_NEXT_ENEMY_HIT			;if not, check the next one
			RET

		ENEMY_DESTROYED:
			MOV ENEMIES_ALIVE[SI], 00h		;the enemy is destroyed
			MOV BULLET_ACTIVE, 00h			;the bullet disappears

			;[V2] the top row (enemies 0 to 5) is worth 20 points, the bottom row 10 points
			CMP SI, 06h						;is it an enemy of the bottom row?
			JNL GIVE_ENEMY_POINTS			;if it is, only 10 points
			CALL ADD_ENEMY_POINTS			;top row: 10 extra points
			GIVE_ENEMY_POINTS:
				CALL ADD_ENEMY_POINTS		;add 10 points to the score

			MOV AX, SOUND_HIT				;play the enemy destroyed sound
			MOV BL, 05h						;for 5 frames
			CALL PLAY_SOUND

			DEC ENEMIES_REMAINING			;one enemy less
			CALL CHECK_FORMATION_SPEED_UP	;[V2] the last enemies move faster
			CMP ENEMIES_REMAINING, 00h		;were all the enemies destroyed?
			JNE EXIT_BULLET_MOVEMENT		;if not, continue the game
			CALL START_NEXT_WAVE			;if they were, a new (faster) wave begins

		EXIT_BULLET_MOVEMENT:
			RET
	MOVE_BULLET ENDP


	MOVE_ENEMIES PROC NEAR					;process of the movement of the enemies (the whole formation)

;		Move the formation horizontally
		MOV AX, ENEMY_VELOCITY_X
		ADD FORMATION_X, AX

;		Check if the formation has passed the left boundarie (FORMATION_X < 0 + WINDOW_BOUNDS)
;		If it has, it bounces
		MOV AX, WINDOW_BOUNDS
		CMP FORMATION_X, AX
		JL BOUNCE_FORMATION_LEFT

;		Check if the formation has passed the right boundarie
;		(FORMATION_X > WINDOW_WIDTH - FORMATION_WIDTH - WINDOW_BOUNDS)
;		If it has, it bounces
		MOV AX, WINDOW_WIDTH
		SUB AX, FORMATION_WIDTH
		SUB AX, WINDOW_BOUNDS
		CMP FORMATION_X, AX
		JG BOUNCE_FORMATION_RIGHT
		JMP CHECK_ENEMIES_REACHED_BOTTOM

		BOUNCE_FORMATION_LEFT:
			MOV AX, WINDOW_BOUNDS
			MOV FORMATION_X, AX				;put the formation back inside the screen
			JMP BOUNCE_FORMATION

		BOUNCE_FORMATION_RIGHT:
			MOV FORMATION_X, AX				;put the formation back inside the screen (AX has the right limit)

		BOUNCE_FORMATION:
			NEG ENEMY_VELOCITY_X			;reverse the horizontal velocity (ENEMY_VELOCITY_X = - ENEMY_VELOCITY_X)
			MOV AX, ENEMY_DROP
			ADD FORMATION_Y, AX				;the formation goes down a little each time it bounces

			MOV AX, SOUND_BOUNCE			;[V2] play the bounce sound
			MOV BL, 02h						;for 2 frames
			CALL PLAY_SOUND

;		Check if any enemy that is still alive has reached the ship line (ENEMY_Y + ENEMY_HEIGHT > SHIP_Y)
		CHECK_ENEMIES_REACHED_BOTTOM:
			MOV SI, 00h						;start with the first enemy

		CHECK_NEXT_ENEMY_BOTTOM:
			CMP ENEMIES_ALIVE[SI], 00h		;is this enemy destroyed?
			JE SKIP_ENEMY_BOTTOM			;if it is, skip it

			CALL GET_ENEMY_POSITION			;ENEMY_X and ENEMY_Y now have the position of this enemy

			MOV AX, ENEMY_Y
			ADD AX, ENEMY_HEIGHT
			CMP AX, SHIP_Y
			JG ENEMY_REACHED_BOTTOM			;if it is greater, the enemy reached the bottom

		SKIP_ENEMY_BOTTOM:
			INC SI							;go to the next enemy
			CMP SI, ENEMY_COUNT				;have we checked all the enemies?
			JL CHECK_NEXT_ENEMY_BOTTOM		;if not, check the next one
			RET

		ENEMY_REACHED_BOTTOM:
			CALL TRIGGER_GAME_OVER			;an enemy reached the bottom, the game is over
			RET
	MOVE_ENEMIES ENDP


	MOVE_ENEMY_BULLET PROC NEAR				;process of the movement of the enemy bullet
		CMP ENEMY_BULLET_ACTIVE, 01h		;is there an enemy bullet on screen?
		JE MOVE_ENEMY_BULLET_DOWN			;if there is, move it

;		If there is no enemy bullet, an enemy that is still alive fires a new one
;		We jump 5 enemies each time (mod 12), so the shooter looks random but every enemy gets a turn
		FIND_ENEMY_SHOOTER:
			MOV AX, SHOOTER_INDEX
			ADD AX, 05h						;SHOOTER_INDEX = SHOOTER_INDEX + 5
			CMP AX, ENEMY_COUNT				;if it is 12 or more, subtract 12 (go back to the beginning)
			JL SAVE_SHOOTER_INDEX
			SUB AX, ENEMY_COUNT

			SAVE_SHOOTER_INDEX:
				MOV SHOOTER_INDEX, AX
				MOV SI, AX
				CMP ENEMIES_ALIVE[SI], 00h	;is this enemy destroyed?
				JE FIND_ENEMY_SHOOTER		;if it is, try with the next one

			CALL GET_ENEMY_POSITION			;ENEMY_X and ENEMY_Y now have the position of the shooter

			;the bullet starts at the center of the enemy (ENEMY_X + 5) just below it
			MOV AX, ENEMY_X
			ADD AX, 05h
			MOV ENEMY_BULLET_X, AX

			MOV AX, ENEMY_Y
			ADD AX, ENEMY_HEIGHT
			MOV ENEMY_BULLET_Y, AX

			MOV ENEMY_BULLET_ACTIVE, 01h
			RET

		MOVE_ENEMY_BULLET_DOWN:
			MOV AX, ENEMY_BULLET_VELOCITY
			ADD ENEMY_BULLET_Y, AX			;the bullet goes down (Y gets bigger)

;			Check if the bullet has passed the bottom boundarie
;			(ENEMY_BULLET_Y > WINDOW_HEIGHT - BULLET_HEIGHT - WINDOW_BOUNDS)
;			If it has, the bullet disappears
			MOV AX, WINDOW_HEIGHT
			SUB AX, BULLET_HEIGHT
			SUB AX, WINDOW_BOUNDS
			CMP ENEMY_BULLET_Y, AX
			JG DEACTIVATE_ENEMY_BULLET

;			[V2] While the ship is blinking (invulnerable) the bullet can't hit it
			CMP INVULNERABLE_TIMER, 00h
			JNE EXIT_ENEMY_BULLET_MOVEMENT

;			Check if the enemy bullet is colliding with the ship
			;maxx1 > minx2 && minx1 < maxx2 && maxy1 > miny2 && miny1 < maxy2
			;ENEMY_BULLET_X + BULLET_WIDTH > SHIP_X && ENEMY_BULLET_X < SHIP_X + SHIP_WIDTH
			;&& ENEMY_BULLET_Y + BULLET_HEIGHT > SHIP_Y && ENEMY_BULLET_Y < SHIP_Y + SHIP_HEIGHT

			MOV AX, ENEMY_BULLET_X
			ADD AX, BULLET_WIDTH
			CMP AX, SHIP_X
			JNG EXIT_ENEMY_BULLET_MOVEMENT	;if there's no collision exit the procedure

			MOV AX, SHIP_X
			ADD AX, SHIP_WIDTH
			CMP ENEMY_BULLET_X, AX
			JNL EXIT_ENEMY_BULLET_MOVEMENT	;if there's no collision exit the procedure

			MOV AX, ENEMY_BULLET_Y
			ADD AX, BULLET_HEIGHT
			CMP AX, SHIP_Y
			JNG EXIT_ENEMY_BULLET_MOVEMENT	;if there's no collision exit the procedure

			MOV AX, SHIP_Y
			ADD AX, SHIP_HEIGHT
			CMP ENEMY_BULLET_Y, AX
			JNL EXIT_ENEMY_BULLET_MOVEMENT	;if there's no collision exit the procedure

;			If it reaches this point, the ship was hit
			CALL LOSE_LIFE					;[V2] lose one life (game over only if there are no lives left)
			RET

		DEACTIVATE_ENEMY_BULLET:
			MOV ENEMY_BULLET_ACTIVE, 00h	;the bullet left the screen

		EXIT_ENEMY_BULLET_MOVEMENT:
			RET
	MOVE_ENEMY_BULLET ENDP


	GET_ENEMY_POSITION PROC NEAR			;calculate the position of the enemy number SI
		;the offset tables are DW (2 bytes per enemy), so the index in bytes is SI x 2
		MOV BX, SI
		SHL BX, 1							;BX = SI x 2 (shifting left one bit multiplies by 2)

		MOV AX, FORMATION_X
		ADD AX, ENEMY_OFFSET_X[BX]			;ENEMY_X = FORMATION_X + offset of the column
		MOV ENEMY_X, AX

		MOV AX, FORMATION_Y
		ADD AX, ENEMY_OFFSET_Y[BX]			;ENEMY_Y = FORMATION_Y + offset of the row
		MOV ENEMY_Y, AX

		RET
	GET_ENEMY_POSITION ENDP


	ADD_ENEMY_POINTS PROC NEAR				;add 10 points to the score text
		;the score is kept directly as ASCII digits ('0' to '9'), like a car odometer
		;we increment the tens digit (position 9) and if it passes '9' it goes back to '0' and carries to the left
		MOV SI, 09h							;start with the tens digit

		INCREMENT_SCORE_DIGIT:
			INC TEXT_SCORE[SI]				;'0' -> '1', '1' -> '2', ...
			CMP TEXT_SCORE[SI], '9'			;is the digit still between '0' and '9'?
			JNG EXIT_ADD_POINTS				;if it is, we are done

			MOV TEXT_SCORE[SI], '0'			;if not, it goes back to '0'
			DEC SI							;and we carry 1 to the digit on the left
			CMP SI, 07h						;position 7 is the first digit of the score
			JGE INCREMENT_SCORE_DIGIT

		EXIT_ADD_POINTS:
			RET
	ADD_ENEMY_POINTS ENDP


	START_NEXT_WAVE PROC NEAR				;all enemies were destroyed, start a new faster wave
		CMP WAVE_NUMBER, 09h				;the wave text has only one digit, so the maximum is 9
		JGE CONTINUE_NEXT_WAVE
		INC WAVE_NUMBER						;next wave
		INC ENEMY_SPEED						;the enemies move one pixel faster
		INC ENEMY_BULLET_VELOCITY			;[V2] the enemy bullet falls one pixel faster

		CONTINUE_NEXT_WAVE:
			CALL UPDATE_TEXT_WAVE			;update the text of the wave
			CALL RESET_ENEMIES				;all the enemies come back
			MOV BULLET_ACTIVE, 00h			;remove the bullets from the screen
			MOV ENEMY_BULLET_ACTIVE, 00h

			MOV AX, SOUND_WAVE				;play the wave cleared sound
			MOV BL, 06h						;for 6 frames
			CALL PLAY_SOUND
			RET
	START_NEXT_WAVE ENDP


	RESET_ENEMIES PROC NEAR					;restart the formation to the original position with all the enemies alive
		MOV AX, FORMATION_ORIGINAL_X
		MOV FORMATION_X, AX

		MOV AX, FORMATION_ORIGINAL_Y
		MOV FORMATION_Y, AX

		MOV AX, ENEMY_SPEED
		MOV ENEMY_VELOCITY_X, AX			;the formation starts moving to the right

		MOV SI, 00h							;start with the first enemy
		REVIVE_NEXT_ENEMY:
			MOV ENEMIES_ALIVE[SI], 01h		;this enemy is alive again
			INC SI
			CMP SI, ENEMY_COUNT
			JL REVIVE_NEXT_ENEMY

		MOV AX, ENEMY_COUNT
		MOV ENEMIES_REMAINING, AL			;all the enemies are alive (12)

		RET
	RESET_ENEMIES ENDP


	RESET_GAME PROC NEAR					;restart everything for a new game
		MOV AX, SHIP_ORIGINAL_X
		MOV SHIP_X, AX						;the ship goes back to the center

		MOV BULLET_ACTIVE, 00h				;no bullets on screen
		MOV ENEMY_BULLET_ACTIVE, 00h
		MOV SHOOTER_INDEX, 00h

		MOV TEXT_SCORE[7], '0'				;the score goes back to '0000'
		MOV TEXT_SCORE[8], '0'
		MOV TEXT_SCORE[9], '0'
		MOV TEXT_SCORE[10], '0'

		MOV WAVE_NUMBER, 01h				;back to the first wave
		MOV AX, ENEMY_ORIGINAL_SPEED
		MOV ENEMY_SPEED, AX					;with the original speed
		MOV AX, ENEMY_BULLET_ORIGINAL_VELOCITY
		MOV ENEMY_BULLET_VELOCITY, AX		;[V2] and the original enemy bullet speed
		CALL UPDATE_TEXT_WAVE

		MOV LIVES, 03h						;[V2] back to 3 lives
		CALL UPDATE_TEXT_LIVES
		MOV INVULNERABLE_TIMER, 00h			;[V2] the ship is not blinking
		MOV GAME_PAUSED, 00h				;[V2] the game is not paused

		CALL RESET_ENEMIES					;all the enemies come back

		MOV SOUND_TIMER, 00h				;no sound playing
		CALL SPEAKER_OFF

		RET
	RESET_GAME ENDP


	TRIGGER_GAME_OVER PROC NEAR				;the ship was hit or an enemy reached the bottom
		CMP GAME_ACTIVE, 00h				;is the game already over? (it can happen twice in the same frame)
		JE EXIT_TRIGGER_GAME_OVER			;if it is, don't do it again

		MOV GAME_ACTIVE, 00h				;stops the game
		CALL UPDATE_HIGH_SCORE				;[V2] check if the score is a new record

		MOV AX, SOUND_GAME_OVER				;turn on the speaker with a low sound
		CALL SPEAKER_ON
		MOV BL, 0Ch							;wait 12 clock ticks (about 2/3 of a second)
		CALL WAIT_TICKS
		MOV SOUND_TIMER, 00h
		CALL SPEAKER_OFF					;turn off the speaker

		EXIT_TRIGGER_GAME_OVER:
			RET
	TRIGGER_GAME_OVER ENDP


	DRAW_RECTANGLE PROC NEAR				;draw a filled rectangle using RECT_X, RECT_Y, RECT_WIDTH, RECT_HEIGHT and RECT_COLOR

		MOV CX, RECT_X 						;set the initial column (X)
		MOV DX, RECT_Y 						;set the initial line (Y)

		DRAW_RECTANGLE_HORIZONTAL:
			MOV AH, 0Ch 					;set the configuration to writing a pixel
			MOV AL, RECT_COLOR 				;choose the color
			MOV BH, 00h 					;set the page number
			INT 10h							;execute the configuration

			INC CX							;CX = CX + 1
			MOV AX, CX						;CX - RECT_X < RECT_WIDTH (Y -> We continue to the next column, N -> We go to the next line)
			SUB AX, RECT_X
			CMP AX, RECT_WIDTH
			JL DRAW_RECTANGLE_HORIZONTAL

			MOV CX, RECT_X 					;the CX register goes back to the initial column
			INC DX		   					;we advance one line

			MOV AX, DX			   			;DX - RECT_Y < RECT_HEIGHT (Y -> we continue to the next line, N -> we exit this procedure)
			SUB AX, RECT_Y
			CMP AX, RECT_HEIGHT
			JL DRAW_RECTANGLE_HORIZONTAL

		RET
	DRAW_RECTANGLE ENDP


	DRAW_SHIP PROC NEAR						;draw the ship (a body and a cannon on top)

;		[V2] While the ship is invulnerable it blinks: 2 frames visible, 2 frames hidden
		CMP INVULNERABLE_TIMER, 00h			;is the ship invulnerable?
		JE DRAW_SHIP_BODY					;if not, always draw it
		MOV AL, INVULNERABLE_TIMER
		AND AL, 02h							;keep only bit 1 (it changes every 2 frames)
		JZ DRAW_SHIP_BODY					;bit 1 = 0 -> draw the ship this frame
		RET									;bit 1 = 1 -> don't draw it (it looks like blinking)

		DRAW_SHIP_BODY:

;		Draw the body of the ship
		MOV AX, SHIP_X
		MOV RECT_X, AX
		MOV AX, SHIP_Y
		MOV RECT_Y, AX
		MOV AX, SHIP_WIDTH
		MOV RECT_WIDTH, AX
		MOV AX, SHIP_HEIGHT
		MOV RECT_HEIGHT, AX
		MOV RECT_COLOR, 03h					;white
		CALL DRAW_RECTANGLE

;		Draw the cannon (4x4 pixels at the center, above the body)
		MOV AX, SHIP_X
		ADD AX, 06h
		MOV RECT_X, AX
		MOV AX, SHIP_Y
		SUB AX, 04h
		MOV RECT_Y, AX
		MOV RECT_WIDTH, 04h
		MOV RECT_HEIGHT, 04h
		MOV RECT_COLOR, 01h					;cyan
		CALL DRAW_RECTANGLE

		RET
	DRAW_SHIP ENDP


	DRAW_BULLETS PROC NEAR					;draw the player bullet and the enemy bullet (only if they are active)

;		Draw the player bullet
		CMP BULLET_ACTIVE, 00h
		JE DRAW_ENEMY_BULLET				;if there is no player bullet, go to the enemy bullet

		MOV AX, BULLET_X
		MOV RECT_X, AX
		MOV AX, BULLET_Y
		MOV RECT_Y, AX
		MOV AX, BULLET_WIDTH
		MOV RECT_WIDTH, AX
		MOV AX, BULLET_HEIGHT
		MOV RECT_HEIGHT, AX
		MOV RECT_COLOR, 03h					;white
		CALL DRAW_RECTANGLE

;		Draw the enemy bullet
		DRAW_ENEMY_BULLET:
			CMP ENEMY_BULLET_ACTIVE, 00h
			JE EXIT_DRAW_BULLETS			;if there is no enemy bullet, exit the procedure

			MOV AX, ENEMY_BULLET_X
			MOV RECT_X, AX
			MOV AX, ENEMY_BULLET_Y
			MOV RECT_Y, AX
			MOV AX, BULLET_WIDTH
			MOV RECT_WIDTH, AX
			MOV AX, BULLET_HEIGHT
			MOV RECT_HEIGHT, AX
			MOV RECT_COLOR, 02h				;magenta
			CALL DRAW_RECTANGLE

		EXIT_DRAW_BULLETS:
			RET
	DRAW_BULLETS ENDP


	DRAW_ENEMIES PROC NEAR					;draw all the enemies that are still alive
		MOV SI, 00h							;start with the first enemy

		DRAW_NEXT_ENEMY:
			CMP ENEMIES_ALIVE[SI], 00h		;is this enemy destroyed?
			JE SKIP_DRAW_ENEMY				;if it is, don't draw it

			CALL GET_ENEMY_POSITION			;ENEMY_X and ENEMY_Y now have the position of this enemy
			CALL DRAW_ONE_ENEMY				;draw it

		SKIP_DRAW_ENEMY:
			INC SI							;go to the next enemy
			CMP SI, ENEMY_COUNT				;have we drawn all the enemies?
			JL DRAW_NEXT_ENEMY				;if not, draw the next one

		RET
	DRAW_ENEMIES ENDP


	DRAW_ONE_ENEMY PROC NEAR				;draw the enemy number SI at ENEMY_X, ENEMY_Y (a body, two legs and two eyes)

;		Draw the body (12x4 pixels)
		MOV AX, ENEMY_X
		MOV RECT_X, AX
		MOV AX, ENEMY_Y
		MOV RECT_Y, AX
		MOV AX, ENEMY_WIDTH
		MOV RECT_WIDTH, AX
		MOV RECT_HEIGHT, 04h
		MOV AL, ENEMY_COLOR[SI]				;each enemy has its own color (see ENEMY_COLOR)
		MOV RECT_COLOR, AL
		CALL DRAW_RECTANGLE

;		Draw the left leg (2x2 pixels below the body)
		MOV AX, ENEMY_X
		ADD AX, 01h
		MOV RECT_X, AX
		MOV AX, ENEMY_Y
		ADD AX, 04h
		MOV RECT_Y, AX
		MOV RECT_WIDTH, 02h
		MOV RECT_HEIGHT, 02h
		CALL DRAW_RECTANGLE					;same color as the body

;		Draw the right leg (2x2 pixels below the body)
		MOV AX, ENEMY_X
		ADD AX, 09h
		MOV RECT_X, AX
		CALL DRAW_RECTANGLE					;same Y, size and color as the left leg

;		Draw the eyes (2x1 black pixels inside the body)
		MOV AX, ENEMY_X
		ADD AX, 03h
		MOV RECT_X, AX
		MOV AX, ENEMY_Y
		ADD AX, 01h
		MOV RECT_Y, AX
		MOV RECT_WIDTH, 02h
		MOV RECT_HEIGHT, 01h
		MOV RECT_COLOR, 00h					;black
		CALL DRAW_RECTANGLE					;left eye

		MOV AX, ENEMY_X
		ADD AX, 07h
		MOV RECT_X, AX
		CALL DRAW_RECTANGLE					;right eye

		RET
	DRAW_ONE_ENEMY ENDP


	DRAW_UI PROC NEAR
;		Draw the score
		MOV AH, 02h							;set cursor position
		MOV BH, 00h							;set page number
		MOV DH, 01h							;set row
		MOV DL, 01h							;set column
		INT 10h								;bios interrupt

		MOV AH, 09h							;write string to standart output
		LEA DX, TEXT_SCORE					;give DX a pointer to the string text TEXT_SCORE
		INT 21h								;print the string

;		Draw the current wave
		MOV AH, 02h							;set cursor position
		MOV BH, 00h							;set page number
		MOV DH, 01h							;set row
		MOV DL, 20h							;set column
		INT 10h								;bios interrupt

		MOV AH, 09h							;write string to standart output
		LEA DX, TEXT_WAVE					;give DX a pointer to the string text TEXT_WAVE
		INT 21h								;print the string

;		[V2] Draw the lives left (in the middle)
		MOV AH, 02h							;set cursor position
		MOV BH, 00h							;set page number
		MOV DH, 01h							;set row
		MOV DL, 0Fh							;set column
		INT 10h								;bios interrupt

		MOV AH, 09h							;write string to standart output
		LEA DX, TEXT_LIVES					;give DX a pointer to the string text TEXT_LIVES
		INT 21h								;print the string
		RET
	DRAW_UI ENDP


	UPDATE_TEXT_WAVE PROC NEAR
		XOR AX, AX
		MOV AL, WAVE_NUMBER					;given, for example that wave -> 2 => AL, 2

		;now, before printing to the screen, we need to convert the decimal value to the ascii code character
		;we can do this by adding 30h (number to ASCII)
		;and by subtracting 30h (ASCII to number)

		ADD AL, 30h							;AL, '2'
		MOV (TEXT_WAVE + 6), AL				;position 6 is the digit of the wave

		RET
	UPDATE_TEXT_WAVE ENDP


	UPDATE_TEXT_LIVES PROC NEAR				;[V2] same idea as UPDATE_TEXT_WAVE
		XOR AX, AX
		MOV AL, LIVES						;given, for example that lives -> 2 => AL, 2
		ADD AL, 30h							;AL, '2' (number to ASCII)
		MOV (TEXT_LIVES + 7), AL			;position 7 is the digit of the lives
		RET
	UPDATE_TEXT_LIVES ENDP


	DRAW_GAME_OVER_MENU PROC NEAR			;draw the game over menu
		CALL CLEAR_SCREEN					;clear the screem before displaying the menu

;		Shows the menu title
		MOV AH, 02h							;set cursor position
		MOV BH, 00h							;set page number
		MOV DH, 04h							;set row
		MOV DL, 04h							;set column
		INT 10h								;bios interrupt

		MOV AH, 09h							;write string to standart output
		LEA DX, TEXT_GAME_OVER_TITLE		;give DX a pointer
		INT 21h								;print the string

;		Show the final score
		MOV AH, 02h							;set cursor position
		MOV BH, 00h							;set page number
		MOV DH, 06h							;set row
		MOV DL, 04h							;set column
		INT 10h								;bios interrupt

		MOV AH, 09h							;write string to standart output
		LEA DX, TEXT_SCORE					;give DX a pointer
		INT 21h								;print the string

;		Show the wave reached
		MOV AH, 02h							;set cursor position
		MOV BH, 00h							;set page number
		MOV DH, 08h							;set row
		MOV DL, 04h							;set column
		INT 10h								;bios interrupt

		MOV AH, 09h							;write string to standart output
		LEA DX, TEXT_WAVE					;give DX a pointer
		INT 21h								;print the string

;		[V2] Show the high score of the session
		MOV AH, 02h							;set cursor position
		MOV BH, 00h							;set page number
		MOV DH, 0Ah							;set row
		MOV DL, 04h							;set column
		INT 10h								;bios interrupt

		MOV AH, 09h							;write string to standart output
		LEA DX, TEXT_HIGH_SCORE				;give DX a pointer
		INT 21h								;print the string

;		[V2] If the record was beaten, show the new high score message
		CMP NEW_HIGH_SCORE, 01h
		JNE SHOW_PLAY_AGAIN_MESSAGE			;if not, skip the message

		MOV AH, 02h							;set cursor position
		MOV BH, 00h							;set page number
		MOV DH, 0Ch							;set row
		MOV DL, 04h							;set column
		INT 10h								;bios interrupt

		MOV AH, 09h							;write string to standart output
		LEA DX, TEXT_NEW_HIGH_SCORE			;give DX a pointer
		INT 21h								;print the string

;		Show the play again message
		SHOW_PLAY_AGAIN_MESSAGE:
		MOV AH, 02h							;set cursor position
		MOV BH, 00h							;set page number
		MOV DH, 0Eh							;set row
		MOV DL, 04h							;set column
		INT 10h								;bios interrupt

		MOV AH, 09h							;write string to standart output
		LEA DX, TEXT_GAME_OVER_PLAY_AGAIN	;give DX a pointer
		INT 21h								;print the string

;		Show the main menu message
		MOV AH, 02h							;set cursor position
		MOV BH, 00h							;set page number
		MOV DH, 10h							;set row
		MOV DL, 04h							;set column
		INT 10h								;bios interrupt

		MOV AH, 09h							;write string to standart output
		LEA DX, TEXT_GAME_OVER_MAIN_MENU	;give DX a pointer
		INT 21h								;print the string

;		Remove old keys (pressed during the game) so they don't choose an option by accident
		CALL FLUSH_KEYBOARD_BUFFER

;		Waits for a key press
		MOV AH, 00h
		INT 16h

;		If the key is either 'R' or 'r', restart the game
		CMP AL, 'R'
		JE RESTART_GAME
		CMP AL, 'r'
		JE RESTART_GAME

;		If the key is either 'E' or 'e', exit to main menu
		CMP AL, 'E'
		JE EXIT_TO_MAIN_MENU
		CMP AL, 'e'
		JE EXIT_TO_MAIN_MENU
		RET

		RESTART_GAME:
			CALL RESET_GAME					;restart score, wave, ship and enemies
			MOV GAME_ACTIVE, 01h
			RET

		EXIT_TO_MAIN_MENU:
			MOV GAME_ACTIVE, 00h
			MOV CURRENT_SCENE, 00h
			RET

	DRAW_GAME_OVER_MENU ENDP


	DRAW_MAIN_MENU PROC NEAR
		CALL CLEAR_SCREEN

;		Shows the menu title
		MOV AH, 02h							;set cursor position
		MOV BH, 00h							;set page number
		MOV DH, 04h							;set row
		MOV DL, 0Ch							;set column (centered: (40 - 15) / 2 = 12)
		INT 10h								;bios interrupt

		MOV AH, 09h							;write string to standart output
		LEA DX, TEXT_MAIN_MENU_TITLE		;give DX a pointer
		INT 21h								;print the string

;		[V2] Shows the high score of the session
		MOV AH, 02h							;set cursor position
		MOV BH, 00h							;set page number
		MOV DH, 06h							;set row
		MOV DL, 0Dh							;set column (centered: (40 - 14) / 2 = 13)
		INT 10h								;bios interrupt

		MOV AH, 09h							;write string to standart output
		LEA DX, TEXT_HIGH_SCORE				;give DX a pointer
		INT 21h								;print the string

;		Shows the start game message
		MOV AH, 02h							;set cursor position
		MOV BH, 00h							;set page number
		MOV DH, 08h							;set row
		MOV DL, 04h							;set column
		INT 10h								;bios interrupt

		MOV AH, 09h							;write string to standart output
		LEA DX, TEXT_MAIN_MENU_START		;give DX a pointer
		INT 21h								;print the string

;		Shows the exit message
		MOV AH, 02h							;set cursor position
		MOV BH, 00h							;set page number
		MOV DH, 0Ah							;set row
		MOV DL, 04h							;set column
		INT 10h								;bios interrupt

		MOV AH, 09h							;write string to standart output
		LEA DX, TEXT_MAIN_MENU_EXIT			;give DX a pointer
		INT 21h								;print the string

;		Shows the movement controls
		MOV AH, 02h							;set cursor position
		MOV BH, 00h							;set page number
		MOV DH, 0Eh							;set row
		MOV DL, 04h							;set column
		INT 10h								;bios interrupt

		MOV AH, 09h							;write string to standart output
		LEA DX, TEXT_MAIN_MENU_MOVE			;give DX a pointer
		INT 21h								;print the string

;		Shows the fire control
		MOV AH, 02h							;set cursor position
		MOV BH, 00h							;set page number
		MOV DH, 10h							;set row
		MOV DL, 04h							;set column
		INT 10h								;bios interrupt

		MOV AH, 09h							;write string to standart output
		LEA DX, TEXT_MAIN_MENU_FIRE			;give DX a pointer
		INT 21h								;print the string

;		[V2] Shows the pause control
		MOV AH, 02h							;set cursor position
		MOV BH, 00h							;set page number
		MOV DH, 12h							;set row
		MOV DL, 04h							;set column
		INT 10h								;bios interrupt

		MOV AH, 09h							;write string to standart output
		LEA DX, TEXT_MAIN_MENU_PAUSE		;give DX a pointer
		INT 21h								;print the string

;		Remove old keys so they don't choose an option by accident
		CALL FLUSH_KEYBOARD_BUFFER

		MAIN_MENU_WAIT_FOR_KEY:
;		Waits for a key press
			MOV AH, 00h
			INT 16h

;		Check which key was pressed
			CMP AL, 'S'
			JE START_GAME
			CMP AL, 's'
			JE START_GAME

			CMP AL, 'E'
			JE EXIT_GAME
			CMP AL, 'e'
			JE EXIT_GAME
			JMP MAIN_MENU_WAIT_FOR_KEY

		START_GAME:
			CALL RESET_GAME					;start a new game from zero
			MOV CURRENT_SCENE, 01h
			MOV GAME_ACTIVE, 01h
			RET

		EXIT_GAME:
			MOV EXITING_GAME, 01h
			RET

	DRAW_MAIN_MENU ENDP


	DRAW_PAUSE_MENU PROC NEAR				;[V2] show the pause menu over the frozen game
		CALL SPEAKER_OFF					;no sound while paused
		MOV SOUND_TIMER, 00h

;		We don't clear the screen, so the game stays visible behind the text
;		Shows the pause title
		MOV AH, 02h							;set cursor position
		MOV BH, 00h							;set page number
		MOV DH, 0Ah							;set row
		MOV DL, 11h							;set column (centered: (40 - 6) / 2 = 17)
		INT 10h								;bios interrupt

		MOV AH, 09h							;write string to standart output
		LEA DX, TEXT_PAUSED					;give DX a pointer
		INT 21h								;print the string

;		Shows the continue message
		MOV AH, 02h							;set cursor position
		MOV BH, 00h							;set page number
		MOV DH, 0Ch							;set row
		MOV DL, 0Ah							;set column
		INT 10h								;bios interrupt

		MOV AH, 09h							;write string to standart output
		LEA DX, TEXT_PAUSED_CONTINUE		;give DX a pointer
		INT 21h								;print the string

;		Shows the main menu message
		MOV AH, 02h							;set cursor position
		MOV BH, 00h							;set page number
		MOV DH, 0Eh							;set row
		MOV DL, 0Ah							;set column
		INT 10h								;bios interrupt

		MOV AH, 09h							;write string to standart output
		LEA DX, TEXT_PAUSED_MAIN_MENU		;give DX a pointer
		INT 21h								;print the string

;		Remove old keys so they don't choose an option by accident
		CALL FLUSH_KEYBOARD_BUFFER

		PAUSE_MENU_WAIT_FOR_KEY:
;		Waits for a key press
			MOV AH, 00h
			INT 16h

;		If the key is either 'P' or 'p', continue the game
			CMP AL, 'P'
			JE CONTINUE_GAME
			CMP AL, 'p'
			JE CONTINUE_GAME

;		If the key is either 'E' or 'e', exit to main menu
			CMP AL, 'E'
			JE PAUSE_EXIT_TO_MAIN_MENU
			CMP AL, 'e'
			JE PAUSE_EXIT_TO_MAIN_MENU
			JMP PAUSE_MENU_WAIT_FOR_KEY		;any other key is ignored

		CONTINUE_GAME:
			MOV GAME_PAUSED, 00h			;the main loop continues the game
			RET

		PAUSE_EXIT_TO_MAIN_MENU:
			MOV GAME_PAUSED, 00h
			MOV CURRENT_SCENE, 00h			;go back to the main menu
			RET
	DRAW_PAUSE_MENU ENDP


	LOSE_LIFE PROC NEAR						;[V2] the ship was hit by an enemy bullet
		DEC LIVES							;one life less
		CALL UPDATE_TEXT_LIVES				;update the text of the lives
		MOV ENEMY_BULLET_ACTIVE, 00h		;the bullet that hit the ship disappears

		CMP LIVES, 00h						;are there lives left?
		JNE RESPAWN_SHIP					;if there are, the ship comes back
		CALL TRIGGER_GAME_OVER				;if not, the game is over
		RET

		RESPAWN_SHIP:
			MOV AX, SOUND_LIFE_LOST			;turn on the speaker with the life lost sound
			CALL SPEAKER_ON
			MOV BL, 05h						;wait 5 clock ticks (about 1/4 of a second)
			CALL WAIT_TICKS
			MOV SOUND_TIMER, 00h
			CALL SPEAKER_OFF				;turn off the speaker

			MOV AX, SHIP_ORIGINAL_X
			MOV SHIP_X, AX					;the ship goes back to the center
			MOV BULLET_ACTIVE, 00h			;remove the player bullet
			MOV INVULNERABLE_TIMER, 28h		;the ship blinks and can't be hit for 40 frames (about 2 seconds)
			RET
	LOSE_LIFE ENDP


	UPDATE_INVULNERABILITY PROC NEAR		;[V2] called once per frame, counts down the blinking time
		CMP INVULNERABLE_TIMER, 00h			;is the ship invulnerable?
		JE EXIT_UPDATE_INVULNERABILITY		;if not, there's nothing to do
		DEC INVULNERABLE_TIMER				;one frame less

		EXIT_UPDATE_INVULNERABILITY:
			RET
	UPDATE_INVULNERABILITY ENDP


	CHECK_FORMATION_SPEED_UP PROC NEAR		;[V2] when only 3 or 1 enemies are left, they move faster
		CMP ENEMIES_REMAINING, 03h
		JE SPEED_UP_FORMATION
		CMP ENEMIES_REMAINING, 01h
		JE SPEED_UP_FORMATION
		RET

		SPEED_UP_FORMATION:
			;the velocity can be positive (right) or negative (left), so we add 1 to its size keeping the sign
			CMP ENEMY_VELOCITY_X, 00h
			JL SPEED_UP_TO_THE_LEFT			;if it is negative, the formation goes to the left
			INC ENEMY_VELOCITY_X			;going right: 2 -> 3
			RET

			SPEED_UP_TO_THE_LEFT:
				DEC ENEMY_VELOCITY_X		;going left: -2 -> -3
				RET
	CHECK_FORMATION_SPEED_UP ENDP


	UPDATE_HIGH_SCORE PROC NEAR				;[V2] if the score is bigger than the high score, copy it
		;both numbers are ASCII text with 4 digits, so we compare them digit by digit from the left
		;(the first different digit decides which number is bigger, like in a dictionary)
		;score digits are at positions 7 to 10, high score digits at positions 10 to 13 (3 more)
		MOV NEW_HIGH_SCORE, 00h
		MOV SI, 07h							;start with the first digit of the score

		COMPARE_NEXT_DIGIT:
			MOV AL, TEXT_SCORE[SI]
			CMP AL, TEXT_HIGH_SCORE[SI+3]	;compare with the same digit of the high score
			JG SAVE_NEW_HIGH_SCORE			;this digit is bigger -> new record
			JL EXIT_UPDATE_HIGH_SCORE		;this digit is smaller -> not a record
			INC SI							;they are equal, check the next digit
			CMP SI, 0Ah						;position 10 is the last digit of the score
			JNG COMPARE_NEXT_DIGIT
			RET								;all the digits are equal -> not a new record

		SAVE_NEW_HIGH_SCORE:
			MOV NEW_HIGH_SCORE, 01h
			MOV SI, 07h						;copy the 4 digits of the score to the high score
			COPY_NEXT_DIGIT:
				MOV AL, TEXT_SCORE[SI]
				MOV TEXT_HIGH_SCORE[SI+3], AL
				INC SI
				CMP SI, 0Ah
				JNG COPY_NEXT_DIGIT

		EXIT_UPDATE_HIGH_SCORE:
			RET
	UPDATE_HIGH_SCORE ENDP


	FLUSH_KEYBOARD_BUFFER PROC NEAR			;read and throw away all the keys waiting in the keyboard buffer
		CHECK_BUFFER_EMPTY:
			MOV AH, 01h						;is there a key waiting?
			INT 16h
			JZ EXIT_FLUSH_KEYBOARD			;ZF = 1 -> the buffer is empty, we are done
			MOV AH, 00h						;read the key (and ignore it)
			INT 16h
			JMP CHECK_BUFFER_EMPTY

		EXIT_FLUSH_KEYBOARD:
			RET
	FLUSH_KEYBOARD_BUFFER ENDP


	SPEAKER_ON PROC NEAR					;turn on the PC Speaker with the frequency divisor in AX
		;the PC Speaker is controlled by the timer chip (PIT, channel 2)
		;the divisor is 1193180 / frequency (the bigger the divisor, the lower the sound)
		PUSH AX								;save the divisor because we need AL for the command
		MOV AL, 0B6h						;command: channel 2, send low byte then high byte, square wave
		OUT 43h, AL							;port 43h -> commands for the timer chip
		POP AX								;get the divisor back
		OUT 42h, AL							;port 42h -> channel 2, first the low byte of the divisor
		MOV AL, AH
		OUT 42h, AL							;then the high byte of the divisor

		IN AL, 61h							;port 61h -> controls the speaker
		OR AL, 03h							;turn on bits 0 and 1 (connect the timer to the speaker)
		OUT 61h, AL
		RET
	SPEAKER_ON ENDP


	SPEAKER_OFF PROC NEAR					;turn off the PC Speaker
		IN AL, 61h
		AND AL, 0FCh						;turn off bits 0 and 1 (11111100b)
		OUT 61h, AL
		RET
	SPEAKER_OFF ENDP


	PLAY_SOUND PROC NEAR					;play a sound with divisor AX for BL frames (the game doesn't stop)
		CALL SPEAKER_ON
		MOV SOUND_TIMER, BL					;UPDATE_SOUND will turn the speaker off when this reaches 0
		RET
	PLAY_SOUND ENDP


	UPDATE_SOUND PROC NEAR					;called once per frame, turns the speaker off when the sound ends
		CMP SOUND_TIMER, 00h				;is a sound playing?
		JE EXIT_UPDATE_SOUND				;if not, there's nothing to do
		DEC SOUND_TIMER						;one frame less
		JNZ EXIT_UPDATE_SOUND				;if it's not 0 yet, keep playing
		CALL SPEAKER_OFF					;the sound ended

		EXIT_UPDATE_SOUND:
			RET
	UPDATE_SOUND ENDP


	WAIT_TICKS PROC NEAR					;wait until the system time changes BL times (this stops the game)
		MOV AH, 2Ch 						;get system time
		INT 21h								;DL = 1/100 seconds
		MOV TIME_AUX, DL

		WAIT_NEXT_TICK:
			MOV AH, 2Ch 					;get system time
			INT 21h
			CMP DL, TIME_AUX				;has the time changed?
			JE WAIT_NEXT_TICK				;if not, check again
			MOV TIME_AUX, DL				;the time changed
			DEC BL							;one tick less to wait
			JNZ WAIT_NEXT_TICK				;if it's not 0 yet, keep waiting
		RET
	WAIT_TICKS ENDP


	CLEAR_SCREEN PROC NEAR					;clear the screen by restarting the video mode
;	    GRAPHIC MODE
		MOV AH, 00h 						;set the configuration to video mode
		MOV AL, 04h 						;choose the video mode as CGA graphic mode 320x200 (4 colors)
		INT 10h								;execute the configuration

;		BACKGROUND COLOR
		MOV AH, 0Bh 						;set the configuration
		MOV BH, 00h 						;to the background color
		MOV BL, 00h 						;choose black as background color
		INT 10h								;execute the configuration

;		COLOR PALETTE
		MOV AH, 0Bh 						;set the configuration
		MOV BH, 01h 						;to the color palette
		MOV BL, 01h 						;palette 1: 1 -> cyan, 2 -> magenta, 3 -> white
		INT 10h								;execute the configuration

		RET
	CLEAR_SCREEN ENDP


	CONCLUDE_EXIT_GAME PROC NEAR			;goes back to the text mode
		CALL SPEAKER_OFF					;make sure the speaker is off

		MOV AH, 00h 						;set the configuration to video mode
		MOV AL, 03h 						;choose the video mode as text mode (80x25)
		INT 10h								;execute the configuration

		MOV AH, 4Ch							;exit, terminate program
		INT 21h
	CONCLUDE_EXIT_GAME ENDP


CODE ENDS
END MAIN
