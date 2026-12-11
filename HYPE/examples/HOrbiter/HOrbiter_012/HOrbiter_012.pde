import hype.*;
import hype.extended.behavior.HOrbiter;
import hype.extended.behavior.HOscillator;
import hype.extended.colorist.HColorPool;

int   stageW = 900;
int   stageH = 900;
int   w, h;
color clrBg  = #242424;

// **************************************************

int           numAssets = 200;
HEllipse[]    d = new HEllipse[numAssets];
HOrbiter[]    orb = new HOrbiter[numAssets];
HOscillator[] oscRadius = new HOscillator[numAssets]; // swings the radius of each orbit
HOscillator[] oscS = new HOscillator[numAssets];      // swings the size of each object
HColorPool    colors = new HColorPool(#FFFFFF, #F7F7F7, #ECECEC, #333333, #0095A8, #00616F, #FF3300, #FF6600);
int           numPetals = 15;
HCanvas       canvas;                                 // keeps what was drawn in earlier frames, and fades it out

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

	// autoClear(false) = do not wipe the canvas each frame / fade(2) = how fast the old frames fade away
	// background(clrBg, 0) = the canvas is see-through, but its hidden color is the color of the stage
	// without it the soft edge of every dot blends with white, and the trail gets pale fringes

	canvas = new HCanvas(P3D).autoClear(false).fade(2).background(clrBg, 0);

	for (int i = 0; i < numAssets; ++i) {
		float angle = i * (360.0/numAssets);

		d[i] = new HEllipse();
		d[i].noStroke().fill( colors.getColor() ).anchorAt(H.CENTER);
		canvas.add(d[i]);

		orb[i] = new HOrbiter(w, h).speed(0.25).startAngle(angle);

		// currentStep(angle * numPetals) = by the time we are once round the ring, the wave has gone round numPetals times
		// that bends the ring into a flower with numPetals petals

		oscRadius[i] = new HOscillator().range(140, 380).speed(1).freq(1).currentStep(angle * numPetals);
		oscS[i] = new HOscillator().range(3, 20).speed(1).freq(5).currentStep(angle * numPetals);
	}
}

void draw() {
	background(clrBg);

	for (int i = 0; i < numAssets; ++i) {
		oscRadius[i].run();
		oscS[i].run();

		orb[i].radius( oscRadius[i].cur() );          // a new radius every frame, before the orbit runs
		orb[i].run();

		d[i].size( oscS[i].cur() ).loc( orb[i].x(), orb[i].y() );
	}

	canvas.draw(this.g);                              // the canvas paints its objects into itself, then paints itself onto the stage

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
