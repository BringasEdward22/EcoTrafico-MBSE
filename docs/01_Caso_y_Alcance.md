
# Definición del Sistema de Interés (SoI) y Alcance – EcoTráfico-IoT

## 1. Ficha del Sistema de Interés (Caja Negra)

| Campo | Definición |
| :--- | :--- |
| **Nombre del SoI** | Plataforma IoT Evolutiva para Monitoreo Ambiental y Flujo Vehicular Urbano (EcoTráfico-IoT) |
| **Propósito** | Integrar espacial y temporalmente las mediciones ambientales y el flujo vehicular de intersecciones críticas para emitir alertas oportunas ante condiciones de riesgo, conservar datos históricos y apoyar la gestión de la movilidad urbana. |
| **Beneficiarios principales** | Gerencia de Movilidad y Gestión Ambiental, operadores del centro de control, analistas de movilidad/ambiente y ciudadanos/conductores. |
| **Incluye en primera fase** | Monitoreo continuo cada 5 s de 5 variables (temperatura, humedad relativa, calidad del aire/ICA, concentración de CO₂ y flujo vehicular); validación de calidad de datos; emisión de alertas locales en menos de 500 ms (CO₂ > 1000 ppm, temperatura > 38 °C o ICA > 150); conservación local de al menos 50 lecturas ante pérdida de conectividad y sincronización automática; consulta de información integrada e histórica. |
| **Se reserva para fase futura** | Analítica predictiva basada en IA para anticipar picos de contaminación con un horizonte de 30 minutos y generar recomendaciones preventivas de desvío vehicular. |
| **Exclusiones** | Control directo de semáforos, imposición de infracciones de tránsito, intervención física en la vía y capacidades de predicción en la primera fase. |

## 2. Restricciones Operacionales Conocidas
* Operación en exterior con alimentación mediante energía solar y baterías, con un consumo máximo de **1.5 W**.
* Frecuencia de actualización de las cinco variables cada **5 segundos**.
* Latencia máxima de emisión de alerta local menor a **500 milisegundos**.
* Retención local mínima de **50 lecturas** durante interrupciones de conectividad.

## 3. Supuestos y Asuntos Pendientes de Validación
1. **Alcance territorial del piloto:** Las intersecciones y arterias viales específicas de Lima Metropolitana donde se desplegará la primera fase aún no están delimitadas; faltan estudios de línea base vehicular y ambiental para seleccionarlas.
2. **Regla operacional de condición crítica combinada:** El caso define congestión alta (> 25 vehículos/minuto) y señala que es crítica si coincide con "mala calidad del aire", pero no especifica el umbral numérico de ICA o material particulado que define dicha mala calidad.
3. **Unidad del almacenamiento offline:** Debe precisarse si el mínimo de "50 lecturas" conservadas sin internet equivale a 50 registros completos (las 5 variables juntas), 50 lecturas individuales por variable o por punto de medición.
4. **Política de acceso y visualización:** Falta definir qué subconjunto de datos y alertas será de acceso público para ciudadanos/conductores y qué información requiere autorización para operadores, analistas y gerencia.
5. **Criterios de validación de datos:** No están especificadas las reglas exactas (rangos físicos, detección de valores atípicos o fallas) para marcar una lectura como válida o inválida.
6. **Definición de calidad del aire:** Falta confirmar si la medición de calidad del aire se expresará exclusivamente mediante índice ICA, concentración de material particulado o ambos.