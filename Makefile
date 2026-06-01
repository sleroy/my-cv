
# Swiss Market 3-CV Strategy Makefile
# Builds 3 targeted CV variants optimized for Swiss market
# See README.md for strategy details

default: all-swiss

#-------------------------------------------------------------------------------
# SWISS MARKET CV VARIANTS (Recommended)
#-------------------------------------------------------------------------------

# CV #1: Principal Cloud & Modernization Architect
# Target: Principal/Lead Architects, Senior Engineering Managers, Banks
principal:
	@echo "Building CV #1: Principal Cloud & Modernization Architect..."
	rm -f *.aux *.log *.out
	xelatex cv-principal-architect.tex
	@echo "✓ Generated: cv-principal-architect.pdf"

# CV #2: Director / Head of Cloud & Architecture
# Target: CIOs, CTOs, HR Business Partners, Enterprise IT Leadership
director:
	@echo "Building CV #2: Director of Cloud & Architecture..."
	rm -f *.aux *.log *.out
	xelatex cv-director-architecture.tex
	@echo "✓ Generated: cv-director-architecture.pdf"

# CV #3: CTO / Fractional CTO / Advisor
# Target: Startup founders, Scale-up CEOs, Boards, Investors
cto:
	@echo "Building CV #3: CTO / Fractional CTO..."
	rm -f *.aux *.log *.out
	xelatex cv-cto-fractional.tex
	@echo "✓ Generated: cv-cto-fractional.pdf"

# CV #4: Lecturer / Academic
# Target: Business schools, universities, training institutes
lecturer:
	@echo "Building CV #4: Lecturer in Business Analytics, AI & IS..."
	rm -f *.aux *.log *.out
	xelatex cv-lecturer-academic.tex
	@echo "✓ Generated: cv-lecturer-academic.pdf"

# Build all 4 Swiss market variants
all-swiss: principal director cto lecturer
	@echo ""
	@echo "=========================================="
	@echo "All 4 Swiss market CVs generated:"
	@echo "  1. cv-principal-architect.pdf"
	@echo "  2. cv-director-architecture.pdf"
	@echo "  3. cv-cto-fractional.pdf"
	@echo "  4. cv-lecturer-academic.pdf"
	@echo "=========================================="

#-------------------------------------------------------------------------------
# LEGACY BUILDS (Kept for reference)
#-------------------------------------------------------------------------------

# PlushCV Template - Final Version (Enhanced TOCEA description)
final:
	rm mycv/*.aux -f
	rm mycv/*.log -f
	rm mycv/*.out -f
	cd mycv/ ; xelatex cv_plushcv_final.tex
	cp mycv/cv_plushcv_final.pdf cv_sylvain_leroy.pdf

# PlushCV Template (Modern two-column layout - Fixed spacing)
plushcv:
	rm mycv/*.aux -f
	rm mycv/*.log -f
	rm mycv/*.out -f
	cd mycv/ ; xelatex cv_plushcv_fixed.tex
	cp mycv/cv_plushcv_fixed.pdf cv_sylvain_leroy_plushcv.pdf

# Awesome CV Template (Compact one-page)
improved:
	rm mycv/*.aux -f
	rm mycv/*.log -f
	rm mycv/*.out -f
	cd mycv/ ; xelatex cv_improved.tex
	cp mycv/cv_improved.pdf cv_sylvain_leroy_awesome.pdf

# Build all legacy templates
all-legacy: final plushcv improved

# Build everything
all: all-swiss all-legacy

# Legacy build (kept for reference)
legacy:
	rm mycv/*.aux -f
	rm mycv/*.log -f
	rm mycv/*.out -f
	cd mycv/ ; for f in *.tex; do xelatex $$f; done
	cp mycv/cv.pdf cv_legacy_sylvain_leroy.pdf

#-------------------------------------------------------------------------------
# UTILITIES
#-------------------------------------------------------------------------------

# Clean all build artifacts
clean:
	@echo "Cleaning build artifacts..."
	rm -f *.aux *.log *.out *.pdf
	rm mycv/*.aux -f
	rm mycv/*.log -f
	rm mycv/*.out -f
	rm mycv/*.pdf -f
	@echo "✓ Clean complete"

# Show help
help:
	@echo ""
	@echo "Swiss Market 3-CV Strategy - Makefile Help"
	@echo "=========================================="
	@echo ""
	@echo "RECOMMENDED TARGETS:"
	@echo "  make all-swiss    - Build all 4 Swiss market CV variants (default)"
	@echo "  make principal    - Build CV #1: Principal Architect"
	@echo "  make director     - Build CV #2: Director of Architecture"
	@echo "  make cto          - Build CV #3: CTO/Fractional CTO"
	@echo "  make lecturer     - Build CV #4: Lecturer / Academic"
	@echo ""
	@echo "LEGACY TARGETS:"
	@echo "  make final        - Build PlushCV final version"
	@echo "  make plushcv      - Build PlushCV template"
	@echo "  make improved     - Build Awesome CV compact version"
	@echo "  make all-legacy   - Build all legacy templates"
	@echo ""
	@echo "UTILITIES:"
	@echo "  make clean        - Remove all build artifacts"
	@echo "  make help         - Show this help message"
	@echo ""
	@echo "See README.md for CV strategy details"
	@echo ""

.PHONY: default principal director cto lecturer all-swiss final plushcv improved all-legacy all legacy clean help
