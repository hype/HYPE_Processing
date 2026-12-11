import hype.*;
import hype.extended.colorist.HColorPool;

int   stageW = 900;
int   stageH = 900;
int   w, h;
color clrBg  = #242424;

// **************************************************

HRect       d1;
HColorPool  colors = new HColorPool(#FFFFFF, #F7F7F7, #ECECEC, #333333, #0095A8, #00616F, #FF3300, #FF6600);
HCanvas     canvas;

HScreenshot screenshot;
boolean     letsRecord = false;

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

	// a canvas the size of the stage that never clears / it fades what was painted before a little every frame
	// the canvas has no background / wherever nothing is painted it stays see-through

	canvas = new HCanvas(P3D).autoClear(false).fade(5).clearDepth(true);

	d1 = new HRect(100);
	d1.rounding(5).stroke(#000000, 55).fill( colors.getColor() ).anchorAt(H.CENTER).rotation(45).loc(w, h);
	canvas.add(d1);

	// graphics() tells the screenshot to save the canvas and not the stage
	// the pictures have no background color and no helper lines / the faded rects are see-through in the PNG

	screenshot = new HScreenshot().filename("frame").graphics( canvas.graphics() );
}

void draw() {
	background(clrBg);

	d1.fill( colors.getColor() ).size( 70+((int)random(5)*35) ).loc( (int)random(stageW), (int)random(stageH) );

	// paint the canvas / then paint the canvas to the stage
	canvas.draw(this.g);

	// save after the canvas is painted / so the picture holds this frame

	if (letsRecord) {
		screenshot.capture(frameCount); // save one picture, of this frame
		screenshot.run();               // run() does the saving
		letsRecord = false;             // wait for the next key press
	}

	visualizeHelper();
}

// **************************************************

void keyPressed() {

	// press the r key to save 1 picture of the canvas as it is now

	if (key == 'r') {
		letsRecord = true;
	}
}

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
