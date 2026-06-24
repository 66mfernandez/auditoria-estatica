# Registro de Uso de IA Generativa (Asistencia en Auditoría)

### Prompt Enviado a la IA:
> Actúa como auditor de sistemas y experto en IEEE 1028. Necesito estructurar un checklist de pruebas estáticas y automatizarlo dentro de un pipeline DevOps para C# .NET 8. Proporcióname un enfoque de reglas que capture vulnerabilidades comunes de falta de validación de entradas y carencia de manejo de excepciones, asegurando romper el build si fallan.

### Resumen de la Respuesta de la IA:
1. **Recomendación Metodológica:** Utilizar las propiedades `<AnalysisLevel>latest</AnalysisLevel>` y `<TreatWarningsAsErrors>true</TreatWarningsAsErrors>` incrustadas de forma nativa en el archivo `.csproj` para obligar al compilador Roslyn a actuar como un linter de severidad bloqueante.
2. **Estrategia Automática:** Se sugirió vincular reglas de los analizadores estándar de .NET (como las familias `CA` para diseño y seguridad) con los disparadores automáticos del pipeline en GitHub Actions.