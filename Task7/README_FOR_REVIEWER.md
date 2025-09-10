# Kubernetes Security Configuration for PropDevelopment

## Обзор

Данная конфигурация обеспечивает безопасное развертывание приложений в кластере Kubernetes для компании PropDevelopment. Решение включает:

1. Namespace `audit-zone` с политикой безопасности PodSecurity restricted
2. OPA Gatekeeper с настраиваемыми политиками безопасности
3. Безопасные манифесты для развертывания приложений
4. Скрипты для проверки и валидации конфигурации

## Установка и использование

1. Создание неймспейса:
```bash
kubectl apply -f 01-create-namespace.yaml
```

2. Установка Gatekeeper:
```bash
kubectl apply -f https://raw.githubusercontent.com/open-policy-agent/gatekeeper/release-3.20/deploy/gatekeeper.yaml
```

3. Применение ConstraintTemplates:
```bash
kubectl apply -f gatekeeper/constraint-templates/
```

4. Применение Constraints:
```bash
kubectl apply -f gatekeeper/constraints/
```

5. Проверка работы политик:
```bash
./verify/verify-admission.sh
```

6. Проверка безопасности конфигурации:
```bash
./verify/validate-security.sh
```
