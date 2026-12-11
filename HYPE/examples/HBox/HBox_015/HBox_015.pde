import hype.*;
import hype.extended.behavior.HOscillator;
import hype.extended.behavior.HSwarm;
import hype.extended.layout.HGridLayout;

int   stageW = 900;
int   stageH = 900;
int   w, h;
color clrBg  = #242424;

// **************************************************

int           numAssets = 100;
HBox[]        d = new HBox[numAssets];

// 10 x 10 grid / wider than the stage because the boxes are pushed back on z
HGridLayout   layout = new HGridLayout().startX(-180).startY(-180).spacing(140, 140).cols(10);

// **************************************************

// LIGHTS

int           numLights = 3;
HEllipse[]    dLight    = new HEllipse[numLights];
color[]       clrLight  = { #FF3300, #0095A8, #FFCC00 };
HOscillator[] oscZ      = new HOscillator[numLights];
HSwarm        swarm;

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

		int _size = 35 + ( (int)random(5)*35 );

		d[i] = new HBox();
		d[i].noStroke().size(_size).rotationZ( random(360) ).loc( pt.x, pt.y, (int)random(-600, 0) );
	}

	swarm = new HSwarm().speed(4).turnEase(0.02).twitch(20).addGoal(w, h);

	for (int i = 0; i < numLights; ++i) {
		// moves the light back and forth on z / through the boxes and out in front of them
		oscZ[i] = new HOscillator().range(-300, 300).speed(0.1).freq(15).currentStep(i*5);

		dLight[i] = new HEllipse(10);
		dLight[i].strokeWeight(2).stroke(clrLight[i]).fill(#111111).anchorAt(H.CENTER).loc( (int)random(stageW), (int)random(stageH) );

		swarm.addTarget(dLight[i]);
	}
}

void draw() {
	background(clrBg);

	swarm.run();

	// the swarm moves each light on x and y / the oscillator moves it on z

	for (int i = 0; i < numLights; ++i) {
		oscZ[i].run();
		dLight[i].z( oscZ[i].cur() );

		pointLight( red(clrLight[i]), green(clrLight[i]), blue(clrLight[i]), dLight[i].x(), dLight[i].y(), dLight[i].z() );
	}

	for (int i = 0; i < numAssets; ++i) {
		d[i].draw(this.g);
	}

	for (int i = 0; i < numLights; ++i) {
		dLight[i].draw(this.g);
	}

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
