import hype.*;
import hype.extended.behavior.HOscillator;
import hype.extended.colorist.HColorPool;
import hype.extended.layout.HSphereLayout;

int   stageW = 900;
int   stageH = 900;
int   w, h;
color clrBg  = #242424;

// **************************************************

int           numAssets = 500;
HBox[]        d = new HBox[numAssets];
HSphereLayout layout = new HSphereLayout()
	.startLoc(stageW/2, stageH/2, 0)
	.radius(140)
	.useSpiral()                                    // the spiral holds 100 points / 500 objects = 5 shells
	.phiModifier(3.0001)
	.extendRadius(49)                               // each new shell is 49 bigger than the one before
;
// one color for each shell
HColorPool    colors = new HColorPool(#FF6600, #0095A8, #333333, #FF3300, #00616F);

// **************************************************

HOscillator[] oscS = new HOscillator[5];            // size / one oscillator for each shell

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

		d[i] = new HBox();
		// i/100 = which shell this object is on / 0 to 4
		d[i].size(7).depth(49).noStroke().fill( colors.getColorAt(i/100) ).rotationX( layout.getRotationX() ).rotationOnAxis( layout.getRotationAxisAngle(), ax.x, ax.y, ax.z ).loc(pt.x, pt.y, pt.z);
	}

	for (int i = 0; i < oscS.length; ++i) {
		oscS[i] = new HOscillator().waveform(H.EASE).range(49.0, 0.14).speed(0.7).freq(5).currentStep(-i*5);
	}
}

void draw() {
	background(clrBg);

	for (int i = 0; i < oscS.length; ++i) {
		oscS[i].run();
	}

	push();
		if (mousePressed) {
			translate(w, h);
			rotateX( map(mouseY, 0, stageH, -PI, PI) );
			rotateY( map(mouseX, 0, stageW, -PI, PI) );
			translate(-w, -h);
		}

		lights();

		for (int i = 0; i < numAssets; ++i) {
			float _s = oscS[i/100].cur();
			d[i].width(_s).height(_s).draw(this.g); // width and height follow the oscillator / depth stays the same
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
