import hype.*;
import hype.extended.behavior.HOscillator;
import hype.extended.colorist.HColorPool;
import hype.extended.layout.HSphereLayout;

int   stageW = 900;
int   stageH = 900;
int   w, h;
color clrBg  = #242424;

// **************************************************

int           numAssets = 200;
HBox[]        d = new HBox[numAssets];
HSphereLayout layout = new HSphereLayout()
	.startLoc(stageW/2, stageH/2, 0)
	.radius(210)
	.ignorePoles()
	.offsetRows(true)
;
HColorPool    colors = new HColorPool(#FF6600, #0095A8, #EEEEEE, #FF3300, #00616F);
int           dSize  = 7;
int           dDepth = 70;
float         r = 0;                                                     // the rotation of the whole sphere

// **************************************************

HOscillator   oscReducer;                                                // a second wave that is taken away from every oscS wave
HOscillator[] oscS = new HOscillator[numAssets];                         // scale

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

	oscReducer = new HOscillator().range(-0.5, 2.5).speed(1.5).freq(2.2).waveform(H.TRIANGLE);

	for (int i = 0; i < numAssets; ++i) {
		PVector pt = layout.getNextPoint();
		PVector ax = layout.getRotationAxis();

		d[i] = new HBox();
		d[i].size(dSize).depth(dDepth).noStroke().fill( colors.getColorAt((i/10)%5) ).rotationX( layout.getRotationX() ).rotationOnAxis( layout.getRotationAxisAngle(), ax.x, ax.y, ax.z ).loc(pt.x, pt.y, pt.z);

		// addReducer() / oscS runs oscReducer for us, so we never call oscReducer.run()
		oscS[i] = new HOscillator().range(1.25, 3.5).speed(0.75).freq(1.6).addReducer(oscReducer).currentStep(i*3);
	}
}

void draw() {
	background(clrBg);

	push();
		translate(w, h);
		rotateY(r);
		translate(-w, -h);

		lights();

		for (int i = 0; i < numAssets; ++i) {
			oscS[i].run();
			float _s = oscS[i].cur();
			d[i].size(dSize * _s, dSize * _s, dDepth * _s).draw(this.g); // size(width, height, depth)
		}

		visualizeHelper();
	pop();

	r += radians(0.1);
}

// **************************************************

void visualizeHelper() {

	// visualize the center of the stage

	strokeWeight(1);
	noFill();
	stroke(#FF0000);
	line(0, h, stageW, h);
	stroke(#00FF00);
	line(w, 0, w, stageH);
	stroke(#0000FF);
	line(w, h, -450, w, h, 450);

	// keep track of the FPS in the title bar

	surface.setTitle(
		"FPS: " + (int)frameRate
	);
}
