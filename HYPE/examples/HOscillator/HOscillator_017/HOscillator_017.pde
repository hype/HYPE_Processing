import hype.*;
import hype.extended.behavior.HOscillator;
import hype.extended.colorist.HColorPool;
import hype.extended.layout.HGridLayout;

int   stageW = 900;
int   stageH = 900;
int   w, h;
color clrBg  = #242424;

// **************************************************

int           numAssets = 90;
HRect[]       d = new HRect[numAssets];
HOscillator[] oscY = new HOscillator[numAssets];
HOscillator   oscRed = new HOscillator().range(-140, 140).speed(1).freq(2).waveform(H.TRIANGLE);
HGridLayout   layout = new HGridLayout().startLoc(5, stageH/2).spacing(10, 0).cols(numAssets);
HColorPool    colors = new HColorPool(#FFFFFF, #F7F7F7, #ECECEC, #333333, #0095A8, #00616F, #FF3300, #FF6600);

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

	for (int i = 0; i < numAssets; ++i) {
		PVector pt = layout.getNextPoint();

		d[i] = new HRect(8);
		d[i].rounding(3).anchorAt(H.CENTER).noStroke().fill( colors.getColor() ).loc(pt.x, pt.y);

		oscY[i] = new HOscillator().relativeVal(h).range(-140, 140).speed(1).freq(1.6).addReducer(oscRed).currentStep(i*3);
	}
}

void draw() {
	background(clrBg);

	for (int i = 0; i < numAssets; ++i) {
		oscY[i].run();
		d[i].y( oscY[i].cur() ).draw(this.g);
	}

	fill(#ECECEC);
	textSize(34);
	text("Hold spacebar to change wave reducer speed", 77, stageH - 34);

	visualizeHelper();
}

// **************************************************

void keyPressed() {
	if (key == ' ') oscRed.speed(2);
}

void keyReleased() {
	oscRed.speed(1);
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
