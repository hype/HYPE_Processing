import hype.*;
import hype.extended.behavior.HFollow;
import hype.extended.behavior.HOscillator;
import hype.extended.colorist.HColorField;

int   stageW = 900;
int   stageH = 900;
int   w, h;
color clrBg  = #242424;

// **************************************************

HRect       d1;
HFollow     follow;                           // moves the object after the mouse
HOscillator oscS;                             // swings the size of the object between 14 and 140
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

	follow = new HFollow().target(d1).ease(0.05).spring(0.95);
	oscS = new HOscillator().range(14, 140).speed(1).freq(4);
}

void draw() {
	// no background() here / every frame stays on screen, so the object leaves a trail

	follow.run();
	oscS.run();

	d1.size( oscS.cur() ).anchorAt(H.CENTER); // a new size moves the center, so anchorAt(H.CENTER) is set again after it
	d1.fill(#000000);                         // back to black before the field colors it
	colors.applyColor(d1);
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
