
P12DEV		= ~/prj/p12dev

TOOLS		= $(P12DEV)/sw/tools
LIB		= $(P12DEV)/sw/lib
PMON		= $(P12DEV)/sw/pmon

AW		= 16

APP		= p2mos

OBJECTS		= sim.p2o

all: lib $(APP).asc $(APP).cdb

$(APP).p2h: $(APP).asm $(LIB)/plib.p2l
	php $(TOOLS)/p2as.php -l -o $@ lib.p2l $^


lib: lib.p2l

lib.p2l: $(OBJECTS)
	php $(TOOLS)/p2as.php -c -l -dd -o $@ $^


emu: all
	$(TOOLS)/emu.sh $(APP)


.SUFFIXES: .asm .asc .cdb .p2h .p2o .p2l

.asm.p2o:
	php $(TOOLS)/p2as.php -l -c -o $@ $<

.asm.p2h:
	php $(TOOLS)/p2as.php -l -o $@ $< $(LIB)/plib.p2l

.p2h.asc:
	php $(TOOLS)/hex2asc.php -m $(AW) $(PMON)/pmon.p2h $< >$@

.p2h.cdb:
	php $(TOOLS)/hex2cdb.php $< >$@


clean:
	rm -rf $(APP).p2o $(APP).p2l
	rm -rf $(APP).p2h $(APP).cdb $(APP).asc $(APP).lst
	rm -rf *~
