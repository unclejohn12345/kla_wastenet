#!/bin/bash
# ═══════════════════════════════════════════════════════════════
#  KLA WasteNet MVP — Quick Setup Script
#  Usage: bash setup.sh
# ═══════════════════════════════════════════════════════════════

set -e

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
RED='\033[0;31m'
NC='\033[0m'

info()    { echo -e "${BLUE}ℹ  $1${NC}"; }
success() { echo -e "${GREEN}✅ $1${NC}"; }
warn()    { echo -e "${YELLOW}⚠  $1${NC}"; }
error()   { echo -e "${RED}❌ $1${NC}"; exit 1; }

echo ""
echo -e "${GREEN}╔══════════════════════════════════════════╗${NC}"
echo -e "${GREEN}║   KLA WasteNet MVP — Setup Script        ║${NC}"
echo -e "${GREEN}║   Kampala Waste Management System        ║${NC}"
echo -e "${GREEN}╚══════════════════════════════════════════╝${NC}"
echo ""

# ── 1. Python & pip check ─────────────────────────────────────
info "Checking Python installation..."
python3 --version || error "Python 3 is required. Install it first."
pip3 --version || error "pip3 is required."

# ── 2. Virtual Environment ────────────────────────────────────
if [ ! -d "venv" ]; then
    info "Creating virtual environment..."
    python3 -m venv venv
    success "Virtual environment created."
fi
source venv/bin/activate
success "Virtual environment activated."

# ── 3. Install Dependencies ───────────────────────────────────
info "Installing Python packages..."
pip install --quiet --upgrade pip
pip install --quiet Django==4.2.* python-decouple whitenoise Pillow
# Install africastalking for SMS (optional but recommended)
pip install --quiet africastalking 2>/dev/null && success "Africa's Talking SMS installed." || warn "africastalking install failed (SMS will fall back to console)."
success "Dependencies installed."

# ── 4. Environment File ───────────────────────────────────────
if [ ! -f ".env" ]; then
    info "Creating .env from .env.example..."
    cp .env.example .env
    warn "Please edit .env and fill in your values before production use."
else
    info ".env file already exists — skipping."
fi

# ── 5. Migrations ─────────────────────────────────────────────
info "Running database migrations..."
python manage.py makemigrations accounts waste payments notifications --no-input 2>/dev/null || true
python manage.py makemigrations --no-input 2>/dev/null || true
python manage.py migrate --no-input
success "Database migrations complete."

# ── 6. Seed Initial Data ──────────────────────────────────────
info "Seeding initial data..."
python manage.py seed_data
success "Seed data loaded."

# ── 7. Collect Static Files ───────────────────────────────────
info "Collecting static files..."
python manage.py collectstatic --no-input --quiet 2>/dev/null || true
success "Static files collected."

echo ""
echo -e "${GREEN}═══════════════════════════════════════════════${NC}"
echo -e "${GREEN}✅  KLA WasteNet MVP is ready!                  ${NC}"
echo -e "${GREEN}═══════════════════════════════════════════════${NC}"
echo ""
echo -e "  ${BLUE}Run the server:${NC}  python manage.py runserver"
echo -e "  ${BLUE}Open browser:${NC}    http://localhost:8000"
echo ""
echo -e "  ${YELLOW}Demo Login Credentials:${NC}"
echo -e "  Admin:      admin / Admin@2024"
echo -e "  Collector:  collector1 / Collector@2024"
echo -e "  Resident:   resident1 / Resident@2024"
echo ""
echo -e "  ${YELLOW}Django Admin:${NC}    http://localhost:8000/admin/"
echo ""
