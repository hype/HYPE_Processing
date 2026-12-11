import hype.*;
import hype.extended.behavior.HOscillator;
import hype.extended.colorist.HColorField;
import hype.extended.layout.HGridLayout;

int   stageW = 900;
int   stageH = 900;
int   w, h;
color clrBg  = #242424;

// **************************************************

int           gridCols = 9;                      // how many spheres across / x
int           gridRows = 7;                      // how many spheres down / y
int           gridDepth = 9;                     // how many layers of spheres, front to back / z
int           numAssets = gridCols * gridRows * gridDepth;
HSphere[]     d = new HSphere[numAssets];
int           sphereSize = 56;                   // the size of a sphere at scale 1
HOscillator[] oscS = new HOscillator[numAssets]; // one HOscillator for each sphere / swings its scale

// a grid in 3D / when a layer of cols x rows is full, the layout starts the next layer, one step further on z
// the middle of the grid sits on the center of the stage

HGridLayout   layout = new HGridLayout().startX(stageW/2 - 840).startY(stageH/2 - 630).startZ(-840).spacing(210, 210, 210).cols(gridCols).rows(gridRows);

// the field only looks at x and y / spheres in front of each other get the same color

HColorField   colors = new HColorField(stageW, stageH)
	.addPoint(30, stageH/2, #FF0066, 0.6)
	.addPoint(stageW + 30, stageH/2, #3300FF, 0.6)
	.fillOnly()
	// .strokeOnly()
	// .fillAndStroke()
;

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

		d[i] = new HSphere();
		d[i].size(sphereSize).noStroke().fill(#000000).anchorAt(H.CENTER).loc(pt.x, pt.y, pt.z);

		colors.applyColor(d[i]);                 // the spheres never move inside the grid, so each one is colored once, here

		// currentStep(i*3) starts each sphere a little further along than the one before, so the scale moves through the grid as a wave
		oscS[i] = new HOscillator().range(0.25, 2.5).speed(0.25).freq(10).currentStep(i*3);
	}
}

void draw() {
	background(clrBg);

	push();
		translate(w, h, -1120);                  // push the whole scene back, so all of the grid fits on screen
		rotateY( radians(frameCount/2) );        // turn the scene around its center
		translate(-w, -h);

		lights();
		sphereDetail(10);                        // how many segments each sphere is built from / fewer = faster to draw

		for (int i = 0; i < numAssets; ++i) {
			oscS[i].run();

			// scale() multiplies the size the object has right now
			// so set the size back to sphereSize first, or every frame would scale the result of the frame before

			d[i].size(sphereSize).scale( oscS[i].cur() ).draw(this.g);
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
