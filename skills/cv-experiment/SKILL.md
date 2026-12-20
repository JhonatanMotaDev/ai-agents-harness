---
name: cv-experiment
description: Estruturação e validação de experimentos de Visão Computacional com YOLO e OpenCV.
---

# Computer Vision Experiment

1. Garanta reprodutibilidade: fixe seeds, registre versões de dataset, hiperparâmetros e métricas.
2. Verifique vazamento de dados (*data leakage*) entre treino, validação e teste.
3. Valide pré-processamento de imagens (OpenCV: espaço de cor BGR/RGB, resolução, normalização).
4. Avalie métricas adequadas ao problema (mAP, IoU, latência de inferência) antes de concluir melhorias.
