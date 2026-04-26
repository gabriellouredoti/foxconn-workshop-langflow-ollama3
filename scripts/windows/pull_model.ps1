$CONTAINER = "ollama"
$MODEL = "gemma:2b"

Write-Host "Verificando container..."

$running = docker ps -q -f name=$CONTAINER

if ($running -ne "") {
    Write-Host "Baixando $MODEL..."
    docker exec -it $CONTAINER ollama pull $MODEL
    Write-Host "Concluido!"
}
else {
    Write-Host "Container $CONTAINER nao esta rodando"
}