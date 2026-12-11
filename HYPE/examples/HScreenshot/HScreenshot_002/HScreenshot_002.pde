import hype.*;
import hype.extended.colorist.HColorPool;

int   stageW = 900;
int   stageH = 900;
int   w, h;
color clrBg  = #242424;

// **************************************************

HRect       d1;
HColorPool  colors = new HColorPool(#FFFFFF, #F7F7F7, #ECECEC, #333333, #0095A8, #00616F, #FF3300, #FF6600);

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

	// nothing clears the stage in draw() / this keeps every new rect on top of the ones before it

	hint(DISABLE_DEPTH_TEST);

	screenshot = new HScreenshot().filename("frame");

	d1 = new HRect(100);
	d1.rounding(5).stroke(#000000, 55).fill( colors.getColor() ).anchorAt(H.CENTER).rotation(45).loc(w, h);
}

void draw() {
	// no background(clrBg) here / every frame is painted on top of the last one, so the rects pile up

	d1.fill( colors.getColor() ).size( 70+((int)random(5)*35) ).loc( (int)random(stageW), (int)random(stageH) );
	d1.draw(this.g);

	// run() is called every frame while recording / it saves a picture only on the frames it was asked for
	// the pictures are saved here, before visualizeHelper() / so the helper lines are not in them

	if (letsRecord) screenshot.run();

	visualizeHelper();
}

// **************************************************

void keyPressed() {

	// press the r key to start recording
	// start() and end() = the first and the last frame to save / here the next 200 frames
	// frequency(3) = save every third frame / so about 66 pictures
	// exit(true) = close the sketch once the last frame has passed

	if (key == 'r' && !letsRecord) {
		screenshot.start(frameCount).end(frameCount+200).frequency(3).exit(true);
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
