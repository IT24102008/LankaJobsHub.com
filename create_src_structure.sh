#!/bin/bash

# Script to create the src directory structure as per README.md

# Navigate to the project root (assuming script is run from there)
cd /Users/yowunpansilu/Documents/LankaJobsHub.com/LankaJobsHub.com

# Create src if it doesn't exist
mkdir -p src

cd src

# Create main structure
mkdir -p main/java/com/lankajobshub/config
mkdir -p main/java/com/lankajobshub/controller
mkdir -p main/java/com/lankajobshub/model
mkdir -p main/java/com/lankajobshub/repository
mkdir -p main/java/com/lankajobshub/service

# Create main application file (placeholder)
touch main/java/com/lankajobshub/LankaJobsHubApplication.java
echo "// Placeholder for LankaJobsHubApplication.java" > main/java/com/lankajobshub/LankaJobsHubApplication.java

# Create resources
mkdir -p main/resources
touch main/resources/application.properties
echo "# Placeholder application.properties" > main/resources/application.properties

# Create webapp views
mkdir -p main/webapp/WEB-INF/views

# Create test directory
mkdir -p test

echo "Src structure created successfully!"

#bash create_src_structure.sh