$containerId = docker ps --filter "publish=8080" --format "{{.ID}}"

if ($containerId) {
    Write-Host "✅ Container found: $containerId"
    Write-Host "Stopping container..."
    docker stop $containerId
    Write-Host "Removing container..."
    docker rm $containerId
    Write-Host "✅ Container removed!"
} else {
    Write-Host "ℹ️  No container found on port 8080 - nothing to stop"
}

Start-Sleep -Seconds 2

echo 'start docker run from image in file'

docker run -d -p 8080:8080 java-maven-app

echo 'docker was builded'

echo ========== START LOGGING ==========
echo Build number: %build.number%
echo Time now %teamcity.agent.jvm.user.timezone%
echo ====================================
echo ========== END LOGGING =============