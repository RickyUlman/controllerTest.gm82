#define Create_0
/*"/*'/**//* YYD ACTION
lib_id=1
action_id=603
applies_to=self
*/
console_open("Button Check")
canTest = 0;
prev_buttons = 0;


if (joystick_exists(1)) {
    console_write("Joypad connected" + vk_crlf)
    console_write(string(joystick_buttons(0)) + vk_crlf);
    canTest = 10;
} else {
    console_write("Joypad not connected" + vk_crlf);
    canTest = 0
}
#define Step_0
/*"/*'/**//* YYD ACTION
lib_id=1
action_id=603
applies_to=self
*/
joystick_update()


while (canTest < 10) {
    if (joystick_found()) {
        console_write(joystick_name(0) + " connected" + vk_crlf)
        console_write("Joypad buttons:  " + string(joystick_buttons(0)) + vk_crlf);
        canTest = 11;
    } else {
        console_write("Joypad not connected" + vk_crlf);
        canTest += 1;
    }
}
#define Draw_0
/*"/*'/**//* YYD ACTION
lib_id=1
action_id=603
applies_to=self
*/
var input, dpad, trigger1, trigger2;
input = joystick_get_button(0);
dpad = 4;
trigger1 = 2;
trigger2 = 2;
// dpad
switch (joystick_pov_direction(0))
{
  case 0:
    dpad = 0; break;
  case 90:
    dpad = 1; break;
  case 180:
    dpad = 2; break;
  case 270:
    dpad = 3; break;
}
// left trigger
if (joystick_axis(0,4) > -1) {
    trigger1 = 0;
} else {
    trigger1 = 2;
}
// right trigger
if (joystick_axis(0,5) > -1) {
    trigger2 = 1;
} else {
    trigger2 = 2;
}

draw_text(x,y,"button number: " + string(input));
draw_sprite(spr_buttons,input,x,y - 15);
draw_sprite(spr_dpad,dpad,x + 15,y - 15);
draw_sprite(spr_triggers,trigger1,x + 30,y - 15);
draw_sprite(spr_triggers,trigger2,x + 45,y - 15);
draw_sprite(spr_sticks,0,x + 60 + (joystick_axis(0,0) * 5),y - 15 + (joystick_axis(0,1) * 5));
draw_sprite(spr_sticks,1,x + 80 + (joystick_axis(0,2) * 5),y - 15 + (joystick_axis(0,3) * 5));
