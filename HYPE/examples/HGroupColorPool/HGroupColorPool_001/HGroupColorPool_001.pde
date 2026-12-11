import hype.*;
import hype.extended.colorist.HColorPool;
import hype.extended.colorist.HGroupColorPool;

int   stageW = 900;
int   stageH = 900;
int   w, h;
color clrBg  = #242424;

// **************************************************

int             numAssets = 100;
HEllipse[]      d = new HEllipse[numAssets];

// 3 pools of colors / oranges, greens, blues / each one also holds white

HColorPool      colors1 = new HColorPool(#FF3300, #FF6600, #FF9900, #FFFFFF);
HColorPool      colors2 = new HColorPool(#33FF00, #66FF00, #99FF00, #FFFFFF);
HColorPool      colors3 = new HColorPool(#0033FF, #0066FF, #0099FF, #FFFFFF);

// create an HGroupColorPool object / a list of pools, for trying different sets of colors without restarting the sketch
// it does not hand out colors itself / ask it for a pool, then ask that pool for colors

HGroupColorPool groupColors = new HGroupColorPool(colors1, colors2, colors3);
HColorPool      colors;          // the pool in use right now

// **************************************************

void settings() {
	size(stageW, stageH, P3D);
	// fullScreen();
}

void setup() {
	H.init(this);                // initialize HYPE library
	background(clrBg);

	w = stageW/2;                // move the origin (0,0) to the center of the stage / x
	h = stageH/2;                // move the origin (0,0) to the center of the stage / y

	for (int i = 0; i < numAssets; ++i) {
		d[i] = new HEllipse();   // create an HEllipse object
		d[i].noStroke();         // remove the stroke
		d[i].size(140);          // set the size of the object
		d[i].anchorAt(H.CENTER); // set the anchor point of the object
	}

	resetAll();
}

void draw() {
	background(clrBg);

	for (int i = 0; i < numAssets; ++i) {
		d[i].draw(this.g);       // object.draw(where to draw) / this.g = processing stage
	}

	visualizeHelper();
}

// **************************************************

void resetAll() {
	// move on to the next pool in the group / after the last one comes the first one again

	colors = groupColors.getNextColorPool();

	// other ways to ask the group for a pool

	// colors = groupColors.getPrevColorPool();
	// colors = groupColors.getRandomColorPool();
	// colors = groupColors.getColorPool(0);

	// a new random spot for every object

	for (int i = 0; i < numAssets; ++i) {
		d[i].loc( (int)random(stageW), (int)random(stageH) );
	}

	resetColors();
}

void resetColors() {
	// a new color for every object, from the pool in use / fill(color, alpha) with a random alpha

	for (int i = 0; i < numAssets; ++i) {
		d[i].fill( colors.getColor(), (int)random(50, 255) );
	}
}

// **************************************************

void mousePressed() {
	// click = new spots and the next pool

	resetAll();
}

void keyPressed() {
	// c = new colors from the same pool / 1, 2, 3 = switch to that pool

	switch (key) {
		case 'c': resetColors(); break;
		case '1': colors = groupColors.getColorPool(0); resetColors(); break;
		case '2': colors = groupColors.getColorPool(1); resetColors(); break;
		case '3': colors = groupColors.getColorPool(2); resetColors(); break;
	}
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
