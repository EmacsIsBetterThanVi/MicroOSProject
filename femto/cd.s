	;; C style psudo code for cd for dir is the first parameter.
	;; DSTACK = DSTACK + dir;
	;; fd = open(dir); // No longer needs the old buffer
	;; resetDir(); // Saves and deallocs the old directory, if it was not the root buffer.
	;; data = alloc(fd.len*512);
	;; load(data, fd);
	;; setDir(data);
