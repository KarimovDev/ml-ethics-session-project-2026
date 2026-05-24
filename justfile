# Курсовой проект: этика AI в найме

set shell := ["bash", "-cu"]

default:
    @just --list

# Установить зависимости (uv sync)
install:
    uv sync

# Jupyter Lab в корне проекта
lab:
    uv run jupyter lab

# Jupyter Lab с открытым ноутбуком аудита
notebook:
    uv run jupyter lab notebooks/fairness_audit.ipynb

# Выполнить ноутбук целиком (без UI)
execute:
    uv run jupyter nbconvert --to notebook --execute notebooks/fairness_audit.ipynb --inplace
