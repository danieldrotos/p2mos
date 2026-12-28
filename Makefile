
P12DEV		= ../p12dev

TOOLS		= $(P12DEV)/sw/tools
LIB		= $(P12DEV)/sw/lib
PMON		= $(P12DEV)/sw/pmon


ifeq ($(OS),Windows_NT)
RM		= php $(TOOLS)/tool.php -rm
RMR		= php $(TOOLS)/tool.php -rm
ISS		= $(TOOLS)/sim.bat
EMU		= $(TOOLS)/emu.bat
else
RM		= rm -f
RMR		= rm -f -r
ISS		= $(TOOLS)/sim.sh
EMU		= $(TOOLS)/emu.sh
endif

AW		= 16

APP		= p2mos
TEST		= test

OBJECTS		= ui.p2o sim.p2o uc.p2o itab.p2o infotab.p2o \
		  disass.p2o \
		  inst.p2o inst_mov.p2o inst_alu.p2o inst_branch.p2o
LIBS		= plib.p2l


all: lib $(APP).asc $(APP).cdb $(TEST).asc $(TEST).cdb

$(APP).p2h: $(APP).asm lib.p2l $(LIBS)
	php $(TOOLS)/p2as.php -l -o $@ $^

$(TEST).p2h: $(TEST).asm
	php $(TOOLS)/p2as.php -l -o $@ $^


lib: lib.p2l

lib.p2l: $(OBJECTS)
	php $(TOOLS)/p2as.php -c -l -dd -o $@ $^


emu: all
	"$(EMU)" $(APP) $(TEST)

iss: all
	"$(ISS)" $(APP) $(TEST)

ft: all
	$(MAKE) -C ft ft.p2h
	"$(ISS)" $(APP) "ft/ft.p2h:0x10000"

ftc: all
	$(MAKE) -C ft ftc.p2h
	"$(ISS)" $(APP) "ft/ftc.p2h:0x10000"


# Dependencies
p2mos.p2h: p2mos.asm
test.p2h: test.asm
sim.p2o: sim.asm defs.inc
uc.p2o: uc.asm defs.inc
itab.p2o: itab.asm
infotab.p2o: infotab.asm
inst.p2o: inst.asm defs.inc
inst_mov.p2o: inst_mov.asm defs.inc
inst_alu.p2o: inst_alu.asm defs.inc
inst_branch.p2o: inst_branch.asm defs.inc
disass.p20: disass.asm defs.inc


infotab.asm: infotab.php infotab.txt
	php infotab.php >infotab.asm


# Tool calling methods
.SUFFIXES: .asm .asc .cdb .p2h .p2o .p2l

.asm.p2o:
	php $(TOOLS)/p2as.php -l -c -o $@ $<

#.asm.p2h:
#	php $(TOOLS)/p2as.php -l -o $@ $<

.p2h.asc:
	php $(TOOLS)/hex2asc.php -m $(AW) $(PMON)/pmon.p2h $< >$@

.p2h.cdb:
	php $(TOOLS)/hex2cdb.php $< >$@


clean:
	$(RM) $(APP).p2o $(APP).p2l lib.p2l
	$(RM) $(APP).p2h $(APP).cdb $(APP).asc $(APP).lst
	$(RM) *.log *.lst *.p2o
	$(RM) *~
	$(RM) infotab.asm
