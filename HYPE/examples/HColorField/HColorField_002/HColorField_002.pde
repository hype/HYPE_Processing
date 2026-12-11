import hype.*;
import hype.extended.behavior.HFollow;
import hype.extended.colorist.HColorField;

int   stageW = 900;
int   stageH = 900;
int   w, h;
color clrBg  = #242424;

// **************************************************

HRect       d1;
HFollow     follow;        // moves the object after the mouse
HColorField colors = new HColorField(stageW, stageH)
	.addPoint(0, stageH/2, #FF0066, 0.5)
	.addPoint(stageW, stageH/2, #3300FF, 0.5)
	.fillOnly()
	// .strokeOnly()
	// .fillAndStroke()
;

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

	// P3D remembers how near every pixel is, and a stroke counts as a little nearer than a fill
	// with no background() to wipe that memory, the old strokes would stay on top of every new fill
	// switch the depth test off, so each new frame is simply painted over the last

	hint(DISABLE_DEPTH_TEST);

	d1 = new HRect(140);
	d1.rounding(56).strokeWeight(2).stroke(0, 150).fill(#000000).anchorAt(H.CENTER).loc(w, h).rotation(45);

	// ease = how fast the object closes in on the mouse / spring = how much it overshoots and bounces back
	follow = new HFollow().target(d1).ease(0.05).spring(0.95);
}

void draw() {
	// no background() here / every frame stays on screen, so the object leaves a trail

	follow.run();          // move the object one step towards the mouse / nothing happens until the mouse has moved

	d1.fill(#000000, 225); // back to black before the field colors it / the field keeps this alpha
	colors.applyColor(d1); // color the object from where it is right now
	d1.draw(this.g);

	visualizeHelper();
}

// **************************************************

void visualizeHelper() {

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
