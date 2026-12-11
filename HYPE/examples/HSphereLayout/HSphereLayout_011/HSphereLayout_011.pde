import hype.*;
import hype.extended.behavior.HOscillator;
import hype.extended.colorist.HColorPool;
import hype.extended.layout.HSphereLayout;

int   stageW = 900;
int   stageH = 900;
int   w, h;
color clrBg  = #242424;

// **************************************************

int            numAssets = 100;
HIcosahedron[] d = new HIcosahedron[numAssets];
HSphereLayout  layout = new HSphereLayout()
	.startLoc(stageW/2, stageH/2, 0)
	.radius(210)
	.ignorePoles()
	.offsetRows(true)
;
HColorPool     colors = new HColorPool(#FF6600, #0095A8, #EEEEEE, #FF3300, #00616F);
int            dSize = 14;

// **************************************************

HOscillator[]  oscX = new HOscillator[numAssets]; // x position
HOscillator[]  oscY = new HOscillator[numAssets]; // y position
HOscillator[]  oscZ = new HOscillator[numAssets]; // z position
HOscillator[]  oscS = new HOscillator[numAssets]; // scale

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
		PVector ax = layout.getRotationAxis();

		d[i] = new HIcosahedron();
		// (i/10)%5 = a new color every 10 objects
		d[i].size(dSize).noStroke().fill( colors.getColorAt((i/10)%5) ).rotationX( layout.getRotationX() ).rotationOnAxis( layout.getRotationAxisAngle(), ax.x, ax.y, ax.z ).loc(pt.x, pt.y, pt.z);

		// relativeVal() = the value the oscillator swings around / here it is the point the layout gave us

		oscX[i] = new HOscillator().waveform(H.EASE).relativeVal(pt.x).range(-140, 140).speed(2.0).freq(1.5).currentStep(i*3);
		oscY[i] = new HOscillator().waveform(H.EASE).relativeVal(pt.y).range(-140, 140).speed(1.0).freq(1.5).currentStep(i*3);
		oscZ[i] = new HOscillator().waveform(H.EASE).relativeVal(pt.z).range(-280, 140).speed(0.15).freq(10).currentStep(i*3);
		oscS[i] = new HOscillator().waveform(H.EASE).range(1, 2.5).speed(0.15).freq(10).currentStep(i*3);
	}
}

void draw() {
	background(clrBg);

	push();
		if (mousePressed) {
			translate(w, h);
			rotateX( map(mouseY, 0, stageH, -PI, PI) );
			rotateY( map(mouseX, 0, stageW, -PI, PI) );
			translate(-w, -h);
		}

		lights();

		for (int i = 0; i < numAssets; ++i) {
			oscX[i].run();
			oscY[i].run();
			oscZ[i].run();
			oscS[i].run();
			d[i].size( dSize * oscS[i].cur() ).loc( oscX[i].cur(), oscY[i].cur(), oscZ[i].cur() ).draw(this.g);
		}

		visualizeHelper();
	pop();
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
