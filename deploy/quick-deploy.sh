#!/bin/bash

# EduAdapt Quick Deployment Script
# This script automates the deployment process for the EduAdapt platform

set -e  # Exit on any error

echo "🚀 Starting EduAdapt deployment..."

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Function to print colored output
print_status() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

print_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# Check if Node.js is installed
if ! command -v node &> /dev/null; then
    print_error "Node.js is not installed. Please install Node.js 16 or higher."
    exit 1
fi

# Check Node.js version
NODE_VERSION=$(node -v | cut -d'v' -f2 | cut -d'.' -f1)
if [ "$NODE_VERSION" -lt 16 ]; then
    print_error "Node.js version 16 or higher is required. Current version: $(node -v)"
    exit 1
fi

print_success "Node.js version check passed: $(node -v)"

# Check if npm is installed
if ! command -v npm &> /dev/null; then
    print_error "npm is not installed. Please install npm."
    exit 1
fi

print_success "npm version: $(npm -v)"

# Install dependencies
print_status "Installing dependencies..."
if [ -f "package-lock.json" ]; then
    npm ci
else
    npm install
fi

print_success "Dependencies installed successfully"

# Run linting
print_status "Running linter..."
npm run lint || print_warning "Linting issues found, but continuing with deployment"

# Run tests
print_status "Running tests..."
npm run test || print_warning "Some tests failed, but continuing with deployment"

# Build the application
print_status "Building application for production..."
npm run build

print_success "Application built successfully"

# Check if build was successful
if [ ! -d ".next" ]; then
    print_error "Build failed - .next directory not found"
    exit 1
fi

print_success "Build verification passed"

# Optional: Start the application
if [ "$1" = "--start" ]; then
    print_status "Starting production server..."
    npm run start
else
    print_success "Deployment completed successfully!"
    print_status "To start the production server, run: npm run start"
    print_status "To start the development server, run: npm run dev"
fi

echo ""
echo "🎉 EduAdapt deployment completed successfully!"
echo "📚 Your educational platform is ready to use!"
