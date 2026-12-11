import hype.*;
import hype.extended.behavior.HOscillator;
import hype.extended.behavior.HSwarm;
import hype.extended.colorist.HPixelColorist;

int    stageW = 900;
int    stageH = 900;
int    w, h;
color  clrBg  = #242424;
String pathToData = "../data/";

// **************************************************

int            canvasW = 500;
int            canvasH = 500;
HCanvas        canvas;
HBox           d1;
HOscillator    oscRX = new HOscillator().range(-360, 360).speed(0.1).freq(1);
HOscillator    oscRY = new HOscillator().range(-360, 360).speed(0.2).freq(1);
HOscillator    oscRZ = new HOscillator().range(-360, 360).speed(0.3).freq(1);

// **************************************************

// SWARM

int            numAssets = 20;
HRect[]        d     = new HRect[numAssets];
HOscillator[]  oscC  = new HOscillator[numAssets];
HSwarm         swarm = new HSwarm().addGoal(canvasW/2, canvasH/2).speed(10).turnEase(0.03).twitch(20);

// COLOR

HImage         clrSRC;
HPixelColorist clrHPC;
int            clrMax = 200;
color[]        clr = new color[clrMax];
HRect[]        clrMarker = new HRect[numAssets];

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

	// a strip of colors stretched across the top of the stage / the colorist reads its pixels

	clrSRC = new HImage(pathToData + "color.png");
	clrSRC.size(stageW, 18).loc(0, 0);
	clrHPC = new HPixelColorist(clrSRC);

	// read 200 colors from the strip once, left to right / the swarm picks from this list

	for (int i = 0; i < clrMax; ++i) {
		float tempPos = (clrSRC.image().width / (float)clrMax) * i;
		clr[i] = clrHPC.getColor(tempPos, 0);
	}

	canvas = new HCanvas(canvasW, canvasH, P3D).autoClear(false).fade(5);

	for (int i = 0; i < numAssets; ++i) {
		// slides back and forth through the list of colors / the marker shows where on the strip
		oscC[i] = new HOscillator().range(0, clrMax-1).speed(1).freq(1).currentStep(i*10);

		clrMarker[i] = new HRect(3, 14);
		clrMarker[i].noStroke().fill(#CCCCCC).loc(0, 20);

		// twice the size of the rects in HBox_008
		d[i] = new HRect();
		d[i].rounding(4).noStroke().fill(#FFFFFF).anchorAt(H.CENTER).size( (int)random(10, 100)*2, (int)random(2, 40)*2 ).loc(canvasW/2, canvasH/2);

		canvas.add(d[i]);
		swarm.addTarget(d[i]);
	}

	d1 = new HBox();
	d1.texture( canvas.graphics() );
	d1.strokeWeight(2).stroke(#FF3300, 100).fill(#FFFFFF, 225).size(500).loc(w, h, -500);
}

void draw() {
	background(clrBg);

	// be wary when using these hints / they are there to help with z depth clipping issues
	// they can have performance issues when there's a lot of overlapping objects on screen
	// the clipping issues occur because the canvas is transparent

	hint(DISABLE_DEPTH_TEST);
	hint(ENABLE_DEPTH_SORT);

	for (int i = 0; i < numAssets; ++i) {
		oscC[i].run();

		float tempPos = (clrSRC.width() / clrMax) * (int)oscC[i].cur();
		clrMarker[i].loc(tempPos, 20);
		d[i].fill( clr[ (int)oscC[i].cur() ] );
	}

	swarm.run();
	canvas.run();

	oscRX.run();
	oscRY.run();
	oscRZ.run();

	d1.rotationX( oscRX.cur() ).rotationY( oscRY.cur() ).rotationZ( oscRZ.cur() ).draw(this.g);

	// the box is done / turn depth sorting off so the flat shapes below are painted in the order they are drawn

	hint(DISABLE_DEPTH_SORT);

	clrSRC.draw(this.g);

	for (int i = 0; i < numAssets; ++i) {
		clrMarker[i].draw(this.g);
	}

	// preview what was painted to the canvas / below the color strip and its markers

	noStroke();
	fill(#111111);
	rect(0, 40, 200, 200);
	image(canvas.graphics(), 0, 40, 200, 200);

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
