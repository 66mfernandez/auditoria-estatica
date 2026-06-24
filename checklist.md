# Checklist de Auditoría Estática de Código (Basado en IEEE 1028)

**Proyecto:** DemoAuditApp  
**Rol:** Auditores de Sistemas  
**Alcance:** Control preventivo automatizado en Pipeline CI/CD  

---

## 1. Estándares de Código C#
- [ ] **COD-01:** ¿Las clases y métodos siguen la convención de nombres PascalCase?
- [ ] **COD-02:** ¿Las variables locales y argumentos usan camelCase?
- [ ] **COD-03:** ¿Se evita el uso de números mágicos (hardcoded strings o enteros) utilizando constantes o configuraciones?
- [ ] **COD-04:** ¿El formato de llaves `{ }` e indentación cumple con el estándar oficial de .NET?

## 2. Seguridad Básica
- [ ] **SEC-01:** ¿Se sanitizan y validan todas las entradas del usuario antes de ser procesadas? (Evitar inyecciones o desbordamientos).
- [ ] **SEC-02:** ¿El código está libre de credenciales, tokens o datos sensibles expuestos en texto plano (hardcoded)?
- [ ] **SEC-03:** ¿Se utilizan APIs seguras y actualizadas en lugar de funciones obsoletas o vulnerables?

## 3. Mantenibilidad
- [ ] **MNT-01:** ¿Los métodos tienen una longitud adecuada (menos de 25-30 líneas) y cumplen con el Principio de Responsabilidad Única?
- [ ] **MNT-02:** ¿La complejidad ciclomática de los métodos se mantiene baja (evitando excesiva anidación de `if`, `for`, `switch`)?
- [ ] **MNT-03:** ¿Se cuenta con un mecanismo formal de Logging/Monitoreo para rastrear el comportamiento de la aplicación en producción?

## 4. Documentación
- [ ] **DOC-01:** ¿Las clases públicas y métodos principales cuentan con comentarios de documentación XML (`///`)?
- [ ] **DOC-02:** ¿El código complejo o contraintuitivo está documentado de forma clara con comentarios de línea (`//`)?

## 5. Buenas Prácticas DevOps y Pruebas
- [ ] **DEV-01:** ¿El proyecto cuenta con un archivo de configuración de análisis estático (ej. analizadores .NET activos con advertencias como errores)?
- [ ] **DEV-02:** ¿Existe una suite de pruebas unitarias automatizadas que valide la lógica de negocio?
- [ ] **DEV-03:** ¿El código implementa un control de excepciones robusto (`try-catch`) para evitar caídas abruptas en los entornos de despliegue?