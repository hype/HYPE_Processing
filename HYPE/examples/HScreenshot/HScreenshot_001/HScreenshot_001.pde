import hype.*;
import hype.extended.colorist.HColorPool;

int   stageW = 900;
int   stageH = 900;
int   w, h;
color clrBg  = #242424;

// **************************************************

HRect       d1;                                         // declare an HRect object/drawable

// a pool of colors to pick from
HColorPool  colors = new HColorPool(#FFFFFF, #F7F7F7, #ECECEC, #333333, #0095A8, #00616F, #FF3300, #FF6600);

HScreenshot screenshot;                                 // declare an HScreenshot object / it saves pictures of the stage
boolean     letsRecord = false;                         // turns true when the r key is pressed

// **************************************************

void settings() {
	size(stageW, stageH, P3D);
	// fullScreen();
}

void setup() {
	H.init(this);                                       // initialize HYPE library
	background(clrBg);

	w = stageW/2;                                       // move the origin (0,0) to the center of the stage / x
	h = stageH/2;                                       // move the origin (0,0) to the center of the stage / y

	// pictures are saved in a new folder called "output" inside the sketch folder / change it with filepath()
	// pictures are numbered in the order they are saved / "frame00001", "frame00002", "frame00003"
	// pictures are saved as ".png" / change it with fileformat()

	screenshot = new HScreenshot();                     // create an HScreenshot object
	screenshot.filename("frame");                       // every file name starts with this word

	d1 = new HRect(100).rounding(5).stroke(#000000, 55).fill( colors.getColor() ).anchorAt(H.CENTER).rotation(45).loc(w, h);
}

void draw() {
	background(clrBg);

	d1.fill( colors.getColor() );                       // a new random color every frame
	d1.size( 70+((int)random(5)*35) );                  // one of five sizes / 70, 105, 140, 175 or 210
	d1.loc( (int)random(stageW), (int)random(stageH) ); // a new random spot on the stage
	d1.draw(this.g);                                    // object.draw(where to draw) / this.g = processing stage

	// the picture is saved here, before visualizeHelper() / so the helper lines are not in it

	if (letsRecord) {
		screenshot.capture(frameCount);                 // save one picture, of this frame
		screenshot.run();                               // run() does the saving
		letsRecord = false;                             // wait for the next key press
	}

	visualizeHelper();
}

// **************************************************

void keyPressed() {

	// press the r key to save 1 picture of the stage as it is now

	if (key == 'r') {
		letsRecord = true;
	}
}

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
