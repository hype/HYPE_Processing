import hype.*;
import hype.extended.behavior.HOscillator;

int   stageW = 900;
int   stageH = 900;
int   w, h;
color clrBg  = #242424;

// **************************************************

int         canvasW = 500;
int         canvasH = 500;
HCanvas     canvas;
HRect       d1;
HBox        d2;
HOscillator oscRX = new HOscillator().range(-360, 360).speed(0.1).freq(1);
HOscillator oscRY = new HOscillator().range(-360, 360).speed(0.2).freq(1);
HOscillator oscRZ = new HOscillator().range(-360, 360).speed(0.3).freq(1);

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

	// an offscreen canvas that never clears / it fades what was painted before a little every frame

	canvas = new HCanvas(canvasW, canvasH, P3D).autoClear(false).fade(5);

	d1 = new HRect(50);
	d1.noStroke().fill(#FF3300).anchorAt(H.CENTER).rotation(45);
	canvas.add(d1);

	// the canvas buffer is the texture / every frame painted to the canvas shows up on the box

	d2 = new HBox();
	d2.texture( canvas.graphics() );
	d2.strokeWeight(2).stroke(#FF3300, 100).fill(#FFFFFF, 225).size(500).loc(w, h, -500);
}

void draw() {
	background(clrBg);

	// be wary when using these hints / they are there to help with z depth clipping issues
	// they can have performance issues when there's a lot of overlapping objects on screen
	// the clipping issues occur because the canvas is transparent

	hint(DISABLE_DEPTH_TEST);
	hint(ENABLE_DEPTH_SORT);

	// a new size and spot for the rect every frame / then paint the canvas offscreen

	d1.size( 20+((int)random(5)*20) ).loc( (int)random(canvasW), (int)random(canvasH) );
	canvas.run();

	oscRX.run();
	oscRY.run();
	oscRZ.run();

	d2.rotationX( oscRX.cur() ).rotationY( oscRY.cur() ).rotationZ( oscRZ.cur() ).draw(this.g);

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
