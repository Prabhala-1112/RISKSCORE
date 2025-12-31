# Build Frontend
Write-Host "Building React Frontend..."
cd frontend
npm install
npm run build

# Ensure Target Directory Exists
Write-Host "Preparing Backend Static Folder..."
$targetDir = "../src/main/resources/static"
if (!(Test-Path -Path $targetDir)) {
    New-Item -ItemType Directory -Force -Path $targetDir
}

# Copy Files
Write-Host "Copying Build Artifacts..."
Copy-Item -Path "dist/*" -Destination $targetDir -Recurse -Force

Write-Host "Success! Frontend is now bundled with Backend."
Write-Host "You can now run './mvnw spring-boot:run' and access the app at http://localhost:8091"
