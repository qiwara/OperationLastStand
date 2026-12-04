state = "main"
selected = 0

title_text = "Operation Last Stand"
title_scale = 1.5
credits_title_scale = 1.5

action_play = function() {
<<<<<<< Updated upstream
    room_goto(Training)
=======
    room_goto(Combat)
>>>>>>> Stashed changes
}

action_credits = function() {
    state = "credits"
    selected = 0
}

action_back = function() {
    state = "main"
    selected = 1
}

buttons = [
    { label: "Play", action: action_play },
    { label: "Credits", action: action_credits }
]

credits_buttons = [
    { label: "Back", action: action_back }
]

current_buttons = buttons
current_y = room_height * 0.55

button_spacing = 100
title_y = room_height * 0.25
buttons_start_y = room_height * 0.55
credits_buttons_y = room_height - 250

credits_text = "Created by We Tried\nLead Producer: Derek Wang\nDesigner: Qi Ye\nProgrammer: Gavin Bates\nArt: Dustin Ray\nMusic: "