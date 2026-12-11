# HYPE Processing Library

A project maintained by [Joshua Davis](https://github.com/hype/).

A collection of classes that performs the heavy lifting for you by writing a minimal amount of code.

[www.hypeframework.io](https://www.hypeframework.io/)

This library is currently under heavy development. You can keep track of the latest changes here in the [CHANGELOG][1].

## Requirements

Tested with Processing 4.5.2.

## What's new in 2.1.0

Behaviors no longer need `H.drawStage()`. Call `run()` once a frame and read the result yourself:

```java
import hype.*;
import hype.extended.behavior.HOscillator;

HRect       d;
HOscillator osc;

void setup() {
	size(600, 600);
	H.init(this);
	d   = new HRect(100).anchorAt(H.CENTER).loc(width/2, height/2);
	osc = new HOscillator().range(-45, 45).speed(1).freq(2);
}

void draw() {
	background(#242424);
	osc.run();
	d.rotation( osc.cur() ).draw(this.g);
}
```

The old way, registering behaviors and calling `H.drawStage()`, still works. See the [CHANGELOG][1] for everything in this release.

## Getting Started ##

### Install to Processing Sketchbook

The easiest way: download `HYPE.zip` from the [latest release](https://github.com/hype/HYPE_Processing/releases/latest) and unzip it into the `libraries` folder of your Processing sketchbook.

Or download HYPE from https://github.com/hype/HYPE_Processing and copy the `HYPE` folder into the `libraries` folder of your Processing sketchbook. You will need to create this `libraries` folder if it does not exist.

To find (and change) the Processing sketchbook location on your computer, open the Preferences window from the Processing application (PDE) and look for the "Sketchbook location" item at the top.

By default the following locations are used for your sketchbook folder:
  * For Mac users, the sketchbook folder is located inside `~/Documents/Processing`
  * For Windows users, the sketchbook folder is located inside `My Documents/Processing`
  * For Linux users, the sketchbook folder is usually `~/sketchbook` or `~/Documents/Processing`

The folder structure for HYPE should be as follows:

```
Processing
  libraries
    HYPE
      examples
      library
        HYPE.jar
      reference
      src
```

After HYPE has been successfully installed, restart the Processing application.

#### Build Sources with ANT
Copy example-build.properties to build.properties
You'll need to update 'sketchbook.location' and 'classpath.local.location' in build.properties to match your local environment.
Run build.xml in the Resources folder.

The HYPE library will be added to your sketchbook folder automatically as part of the build process.

Note: the build replaces the `HYPE` folder in your sketchbook's `libraries` folder, and regenerates this README and `library.properties` from the templates in `HYPE/resources`. Edit the templates, not the generated files. Its javadoc step does not run on Java 9 or later; regenerate the reference with the command below instead.

#### Regenerate the Reference
Run from the `HYPE` folder, with the path to Processing's core jar (Processing 4.5.2 ships `core-4.5.2.jar`):

```
javadoc -d reference -sourcepath src/main/java -subpackages hype \
  -classpath /path/to/core-4.5.2.jar \
  -public -notimestamp -Xdoclint:none -quiet \
  -tag 'chainable:a:Chainable (returns this object, so calls can be chained)' \
  -doctitle "Javadocs: HYPE" -windowtitle "Javadocs: HYPE" \
  -bottom "Processing library HYPE by Joshua Davis. (c) 2013-2016" \
  -link https://docs.oracle.com/javase/8/docs/api/ \
  -link https://processing.github.io/processing-javadocs/core/
```

Delete the old `reference` folder first, so pages for removed classes do not linger.

#### Publish a Release
Processing's Contribution Manager reads `HYPE.txt` and `HYPE.zip` from the latest GitHub release, so every release needs all three files below, with exactly these names. Before tagging, raise `version` in `HYPE/library.properties` by one and set `prettyVersion` (building with ANT: `library.version` and `library.prettyVersion` in `build.properties`), and update the version and date on the website (`docs/js/content.js`).

Run from the repository root, with the release tag (e.g. `v2.1.0`):

```
git archive --format=zip -9 --prefix=HYPE/ --add-file=LICENSE.txt v2.1.0:HYPE -o HYPE.zip
cp HYPE.zip HYPE.pdex
git show v2.1.0:HYPE/library.properties > HYPE.txt
gh release upload v2.1.0 HYPE.zip HYPE.pdex HYPE.txt --clobber
```

### Documentation
The reference ships with the library: open `HYPE/reference/index.html` in a browser.

The examples gallery is at https://www.hypeframework.io/ (served from the `docs` folder).

### Contributors
James Cruz, [Benjamin Fox](https://github.com/tracerstar), [Christopher Tino](https://github.com/christophertino)

### License
HYPE is available under the BSD license. See [LICENSE][2] for full details.

[1]: CHANGELOG.md
[2]: LICENSE.txt
