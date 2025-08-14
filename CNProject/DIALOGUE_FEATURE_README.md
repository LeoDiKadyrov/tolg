# PONG Dialogue Feature

## Overview
This feature transforms the classic PONG game into a collaborative dialogue experience. Instead of just competing to win, players now engage in conversation every time they hit the ball.

## How It Works

### Gameplay Changes
- **Traditional PONG**: Players hit the ball back and forth to score points
- **New Dialogue System**: Each time a player hits the ball, the game pauses and opens a dialogue window
- **Conversation Flow**: Players take turns typing messages, creating a unique storytelling experience

### Dialogue Mechanics
1. **Ball Hit Detection**: When a player's paddle hits the ball, the game automatically pauses
2. **Dialogue Window**: A popup appears for the player who hit the ball
3. **Message Input**: The player can type any message (or skip with Enter/Escape)
4. **Message Display**: All messages appear in a chat-like interface on the right side
5. **Game Resume**: After sending/skipping, the game continues with the ball in motion

### Controls
- **Enter**: Send message or skip dialogue
- **Escape**: Skip dialogue without sending message
- **Send Button**: Click to send message
- **Skip Button**: Click to skip dialogue

## Technical Implementation

### New Files Added
- `dialogue_window.tscn` - The popup dialogue interface
- `dialogue_window.gd` - Dialogue window logic and input handling
- `chat_interface.tscn` - Bottom-center chat interface
- `chat_interface.gd` - Chat interface logic and message handling

### Modified Files
- `Player.gd` - Added ball hit signal emission
- `server_game_screen.gd` - Added dialogue triggering and networking
- `client_game_screen.gd` - Added client-side dialogue handling

### Networking
- Dialogue messages are synchronized across all connected players
- Game state (paused/resumed) is managed by the server
- Messages are timestamped and color-coded by player side

## Usage Instructions

### Starting the Game
1. Run the server (one player)
2. Connect clients (other players)
3. Both players select their sides and click ready
4. Game begins with countdown

### During Gameplay
1. Play PONG normally - move paddles to hit the ball
2. When you hit the ball, dialogue window appears
3. Type your message and press Enter, or skip with Escape
4. Watch the conversation unfold in the message display
5. Game resumes automatically after dialogue

### Chat Interface
- **Bottom center**: Chat appears at the bottom center of the screen
- **Collapsible**: Click ▼/▲ to expand/collapse the chat
- **Color coded**: Blue text for left player, pink for right player
- **Timestamps**: Each message shows when it was sent
- **Scrollable**: Messages automatically scroll to show latest
- **Always visible**: Chat header stays visible even when collapsed

## Creative Possibilities

This feature opens up many creative gameplay possibilities:
- **Storytelling**: Players can create collaborative stories
- **Roleplaying**: Players can adopt characters or personas
- **Poetry**: Players can write poems line by line
- **Questions**: Players can ask each other questions
- **Jokes**: Players can tell jokes or share humor

## Tips for Best Experience

1. **Keep messages concise** - The dialogue window is small
2. **Be creative** - Use the feature to tell stories or have conversations
3. **Don't rush** - Take time to think about your message
4. **Skip if needed** - Use Escape if you can't think of anything
5. **Build on others** - Reference previous messages to create continuity

## Future Enhancements

Potential improvements could include:
- Message reactions/emojis
- Voice chat integration
- Message history persistence
- Custom dialogue themes
- Multiplayer support for more than 2 players

Enjoy your new PONG dialogue experience! 