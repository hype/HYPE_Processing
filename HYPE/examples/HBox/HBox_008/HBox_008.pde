import hype.*;
import hype.extended.behavior.HOscillator;
import hype.extended.behavior.HSwarm;
import hype.extended.colorist.HColorPool;

int   stageW = 900;
int   stageH = 900;
int   w, h;
color clrBg  = #242424;

// **************************************************

int         canvasW = 500;
int         canvasH = 500;
HCanvas     canvas;
HBox        d1;
HOscillator oscRX = new HOscillator().range(-360, 360).speed(0.1).freq(1);
HOscillator oscRY = new HOscillator().range(-360, 360).speed(0.2).freq(1);
HOscillator oscRZ = new HOscillator().range(-360, 360).speed(0.3).freq(1);

// **************************************************

// SWARM

int         numAssets = 20;
HRect[]     d = new HRect[numAssets];
HSwarm      swarm  = new HSwarm().addGoal(canvasW/2, canvasH/2).speed(10).turnEase(0.03).twitch(20);
HColorPool  colors = new HColorPool(#CCE70B, #80C41C, #40A629, #237D26, #FF3300, #FF6600);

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

	canvas = new HCanvas(canvasW, canvasH, P3D).autoClear(false).fade(5);

	// the swarm lives on the canvas / it swims around the center of the canvas, not of the stage

	for (int i = 0; i < numAssets; ++i) {
		d[i] = new HRect();
		d[i].rounding(4).noStroke().fill( colors.getColor() ).anchorAt(H.CENTER).size( (int)random(10, 100), (int)random(2, 40) ).loc(canvasW/2, canvasH/2);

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

	swarm.run();
	canvas.run();

	oscRX.run();
	oscRY.run();
	oscRZ.run();

	d1.rotationX( oscRX.cur() ).rotationY( oscRY.cur() ).rotationZ( oscRZ.cur() ).draw(this.g);

	// the box is done / turn depth sorting off so the flat shapes below are painted in the order they are drawn

	hint(DISABLE_DEPTH_SORT);

	// preview what was painted to the canvas

	noStroke();
	fill(#111111);
	rect(0, 0, 200, 200);
	image(canvas.graphics(), 0, 0, 200, 200);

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
