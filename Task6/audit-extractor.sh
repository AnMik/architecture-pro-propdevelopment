#!/bin/bash

analyze_audit_log() {
    local log_file="${1:-audit.log}"
    
    if [[ ! -f "$log_file" ]]; then
        echo "Ошибка: файл $log_file не существует"
        return 1
    fi
    
    echo "Анализ подозрительных событий в аудит-логе:"
    echo "============================================"
    
    # 1. Доступ к секретам
    echo -e "\n1. ДОСТУП К СЕКРЕТАМ:"
    jq -c 'select(.objectRef.resource=="secrets" and .verb=="list")' "$log_file" 2>/dev/null
    
    # 2. Привилегированные поды
    echo -e "\n2. ПРИВИЛЕГИРОВАННЫЕ ПОДЫ:"
    jq -c 'select(.objectRef.resource=="pods" and .requestObject != null and .requestObject.spec != null and .requestObject.spec.containers != null and any(.requestObject.spec.containers[]; .securityContext != null and .securityContext.privileged == true))' "$log_file" 2>/dev/null
    
    # 3. Использование kubectl exec
    echo -e "\n3. ИСПОЛЬЗОВАНИЕ KUBECTL EXEC:"
    jq -c 'select(.objectRef.subresource == "exec" and .objectRef.resource == "pods")' "$log_file" 2>/dev/null
    
    # 4. Упоминания audit-policy
    echo -e "\n4. УПОМИНАНИЯ AUDIT-POLICY:"
    grep -i 'audit-policy' "$log_file" 2>/dev/null
    
    # 5. Создание RoleBinding с правами cluster-admin
    echo -e "\n5. СОЗДАНИЕ ROLEBINDING С CLUSTER-ADMIN:"
    jq -c 'select((.objectRef.resource == "rolebindings" or .objectRef.resource == "clusterrolebindings") and .requestObject != null and .requestObject.roleRef != null and .requestObject.roleRef.name == "cluster-admin")' "$log_file" 2>/dev/null
    
    echo -e "\nАнализ завершен."
}

analyze_audit_log "audit.log"