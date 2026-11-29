text_content = @"February 12th, 200X

Hey Hello Hi Heyo!

I don't know how to start these kindsa things, LMAO. 

My name is Amari and I’m 13. People tell me I think a lot, and my grandparents tell me I have a big imagination. I don’t really talk much in person.

Sometimes, I feel like there's a huge world outside that I’m missing out on, you know? :P
I mean, not like, the real world. EVERYONE’s seen that before. I mean that there is a place beyond the clouds and skies. Somewhere no man or woman has been. Like, a new place. Civilizations untouched by us people. But, when I tell my friends, they just say I’m going crazy. 

Many people say I’m crazy or mentally “off”. The doctor tells me that I have some kind of condition called “Asperger’s”. My mom says that I’m different from the other kids, but she says that it doesn't mean I’m less of a person. I don’t quite know what she means by it. I mean, I think I’m pretty normal, whatever normal even really means. 

I think everyday is starting to lose its thrill. Each day just seems the same. Like that movie where the guy wakes up and it's the same day over and over. Wake up, get ready, go to school, come back, sleep, rinse aaaand repeat. :P
In my little “head-world”, you can just choose what you do, when you sleep, what you eat, everything. No parents yelling at you, no people in your way telling you that you aren’t like them. 

I’ve always wondered what it’d feel like to be the first person to discover things. Like Christopher Columbus. 

Anyways, I think it’s time I go eat something. Maybe I’ll write more later.

See you soon.

";
wrap_width = 275;
line_height = 24;
scroll_speed = 8;

view_height = 300;
padding = 10;

scroll_y = 0;
text_surface = -1;

// Calculate text dimensions
text_height = string_height_ext(text_content, line_height, wrap_width);
text_height = max(text_height, 1);

// Create surface
text_surface = surface_create(wrap_width, text_height);

// Draw text onto surface
surface_set_target(text_surface);
draw_clear_alpha(c_black, 0);
draw_set_font(fnt_csans);
draw_set_color(c_white);
draw_text_ext(0, 0, text_content, line_height, wrap_width);
surface_reset_target();