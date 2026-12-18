# browser-rando
a script to make a "browser" that randomizes your engine from gecko, chromium, ladybird, webkit, mosaic,etc to prevent fingerprinting

run resolve.sh to download everything
edit paths in bashed.sh aswell as risk depending on the extremity of websites you visit
run bashed.sh for the randomizer


I made this in order to tackle the growing problem of browser fingerprinting. There used to be the main problem of third party cookies tracking you, but you could disable those. Now there is fingerprinting based off your hardware and software, while hardware is hard to randomize I thought why not software? There are two giant trackers for a device, OS, and Browser, this tackles the browser, this randomizes your browser to a point that if it listens to the major signals, it will not track you. 

I implemented this with two scripts
one to install a multitude of browsers, all with their own unique engines

and one script to pseudo-browse, you put in the URL and it will randomize which browser that gets put into, with each browsers ability to launch specific URLs from the cli. While this is not a browser it is a "browser browser". The other major problem was friction, there is not that many browser engines, so I put in some more--broken--engines, these engines will increase your privacy but often suffer from ever changing W3C standards being implemented on the few major browsers, in order to counteract this I made it read the risk level you want, and change off that. The more extreme of a risk level, the more extreme of privacy you use, lesser risk, less privacy. There were other planned issues like after closing the browser placing you back into the script, but that was fixed by bash working like bash thankfully.

There were also some scraps! I originally had some other engines like trident or Ekioh's embedded browser, but they failed to be reproducible for Debian environments consistently, and I also had a 3ds engine, but I figured reviewers wouldn't want to use a virtual D pad and keyboard to browse. Other engines proved too old for even frogfind to save
