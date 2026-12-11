import hype.*;
import hype.extended.behavior.HTween;

int   stageW = 900;
int   stageH = 900;
int   w, h;
color clrBg  = #242424;

// **************************************************

// DRAWABLES

HRect d1;

// **************************************************

// TWEENS

HTween t_1;
int    t_x, t_y;    // x, y
float  t_e = 0.005; // ease
float  t_s = 0.95;  //spring

// **************************************************

void settings() {
	size(stageW, stageH, P3D);
	// fullScreen();
}

void setup() {
	H.init(this);
	background(clrBg);

	w = stageW/2;
	h = stageH/2;
	t_x = w;
	t_y = h;

	d1 = new HRect(100);
	d1.rounding(10).noStroke().fill(#FF3300).loc(t_x, t_y).anchorAt(H.CENTER);

	t_1 = new HTween().start(t_x, t_y).end(t_x, t_y).ease(t_e).spring(t_s);
}

void draw() {
	background(clrBg);

	t_1.run();
	d1.loc(t_1.cur1(), t_1.cur2()).draw(this.g);

	visualizeHelper();
}

// **************************************************

void mousePressed() {
	t_x = mouseX;
	t_y = mouseY;
	t_1.start(d1.x(), d1.y()).end(t_x, t_y).reset();
}

void visualizeHelper() {

	// visualize the x,y anchor point of the object

	strokeWeight(2);
	stroke(#0095a8);
	fill(#333333);
	ellipse(t_x, t_y, 6, 6);

	// visualize the center of the stage

	strokeWeight(1);
	stroke(#666666);
	noFill();
	line(0, h, stageW, h);
	line(w, 0, w, stageH);

	// keep track of the FPS in the title bar

	surface.setTitle(
		"FPS: " + (int)frameRate
		);
}
