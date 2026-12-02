# Escenarios Operacionales (Celda B2 – MagicGrid)

A continuación se documentan los escenarios operacionales del Sistema de Interés **EcoTráfico-IoT** bajo el enfoque de Caja Negra.

---

## UC-01 – Consultar condiciones integradas de una intersección

* **Actor principal:** Analista de movilidad y ambiente[cite: 1].
* **Actor secundario:** Operador del centro de control[cite: 1].
* **Objetivo / Propósito:** Permitir que un analista u operador consulte información ambiental y de flujo vehicular integrada para una intersección y un periodo seleccionados[cite: 1].
* **Sujeto (SoI):** Plataforma IoT Evolutiva para Monitoreo Ambiental y Flujo Vehicular Urbano (EcoTráfico-IoT)[cite: 1].
* **Precondiciones:** La plataforma se encuentra disponible; existen registros recibidos para la intersección o zona consultada; el actor cuenta con autorización de acceso según la política que deberá definirse[cite: 1].
* **Disparador:** El analista necesita revisar las condiciones ambientales y vehiculares de una intersección durante un intervalo determinado[cite: 1].

**Flujo principal:**
1. El actor solicita la consulta e identifica la intersección o zona y el periodo[cite: 1].
2. El SoI verifica que los parámetros de consulta sean válidos[cite: 1].
3. El SoI recupera los registros disponibles para las variables observadas[cite: 1].
4. El SoI organiza la información por tiempo y ubicación[cite: 1].
5. El SoI presenta las condiciones ambientales y el flujo vehicular, indicando la disponibilidad o ausencia de datos[cite: 1].
6. El actor revisa la información presentada[cite: 1].

**Flujos alternativos:**
* **A1.** Si el actor no especifica un periodo, el SoI solicita que lo indique o aplica un periodo predeterminado únicamente si este ha sido acordado y documentado[cite: 1].
* **A2.** Si existen registros parciales, el SoI presenta los datos disponibles e identifica los intervalos sin información, sin completar valores de manera ficticia[cite: 1].

**Excepciones:**
* **E1.** Si la intersección solicitada no pertenece al ámbito configurado, el SoI informa que no hay datos consultables para esa ubicación[cite: 1].
* **E2.** Si no existen registros para el periodo, el SoI comunica que no hay información disponible[cite: 1].
* **E3.** Si ocurre un fallo temporal de consulta, el SoI informa que no pudo completar la operación y evita presentar datos como actuales[cite: 1].

* **Postcondiciones:** La información disponible queda presentada para consulta. No se modifica la medición original ni se infieren datos faltantes[cite: 1].
* **Necesidades B1 relacionadas:** `NEED-01` (disponer de información ambiental y vehicular integrada por zona y periodo)[cite: 1].
* **Flujos B3 relacionados:**
  * `FL-01`: Entorno físico vial → SoI (magnitudes observadas)[cite: 1].
  * `FL-03`: SoI → Analista (información histórica integrada y metadatos de calidad)[cite: 1].
  * `FL-04`: Operador → SoI (consultas, selección de zona/periodo y parámetros autorizados)[cite: 1].
* **MoE B4 relacionados:** `MOE-02` (Actualización oportuna cada 5 s), `MOE-04` (Cobertura de información válida)[cite: 1].
* **Supuestos / asuntos por validar:** Falta definir las intersecciones exactas del piloto en Lima Metropolitana y la política de roles y permisos de acceso[cite: 1].

---

## UC-02 – Gestionar alerta por superación de umbral ambiental

* **Actor principal:** Operador del centro de control[cite: 1].
* **Actor secundario:** Ciudadano/conductor (únicamente si el diseño de comunicación pública y sus permisos se definen dentro del alcance)[cite: 1].
* **Objetivo / Propósito:** Informar oportunamente que una variable ambiental observada ha superado uno de los umbrales establecidos en el caso[cite: 1].
* **Sujeto (SoI):** Plataforma IoT Evolutiva para Monitoreo Ambiental y Flujo Vehicular Urbano (EcoTráfico-IoT)[cite: 1].
* **Precondiciones:** La plataforma está operativa; recibe mediciones; los umbrales aplicables están configurados y versionados ($\text{CO}_2 > 1000\text{ ppm}$, $\text{Temperatura} > 38\text{ }^\circ\text{C}$ o $\text{ICA} > 150$)[cite: 1].
* **Disparador:** Una medición válida recibida por el SoI supera uno de los umbrales ambientales definidos[cite: 1].

**Flujo principal:**
1. El SoI recibe una medición con variable, valor, unidad, instante y referencia espacial[cite: 1].
2. Verifica que la medición sea utilizable conforme a reglas de validación que deberán precisarse[cite: 1].
3. Compara el valor con el umbral correspondiente[cite: 1].
4. Al detectar la superación, genera una alerta local[cite: 1].
5. Registra la variable, el valor, el umbral, la ubicación y la marca temporal[cite: 1].
6. Comunica la alerta al operador por el mecanismo de interacción disponible[cite: 1].
7. El operador consulta el detalle de la alerta[cite: 1].

**Flujos alternativos:**
* **A1.** Si la medición no supera el umbral, no se genera esta alerta y el registro continúa disponible para consulta[cite: 1].
* **A2.** Si se detectan varias variables sobre sus umbrales, el SoI registra las condiciones correspondientes y evita duplicidades no justificadas[cite: 1].
* **A3.** Si la conectividad a internet no está disponible, la alerta local se genera sin depender de la conexión externa; los datos pendientes se conservan para sincronización posterior[cite: 1].

**Excepciones:**
* **E1.** Si la medición no supera la validación de calidad, no se debe tratar como una superación confirmada; el SoI registra o comunica la condición de dato no válido según reglas por definir[cite: 1].
* **E2.** Si falla el canal de comunicación con el operador, el SoI conserva el evento y aplica el mecanismo alternativo que se defina[cite: 1].

* **Postcondiciones:** La alerta local queda generada en menos de $500\text{ ms}$ según la condición establecida en el caso, y el evento queda registrado con contexto suficiente para su consulta[cite: 1].
* **Necesidades B1 relacionadas:** `NEED-02` (recibir avisos oportunos y contextualizados ante condiciones críticas)[cite: 1].
* **Flujos B3 relacionados:**
  * `FL-01`: Entorno físico vial → SoI (magnitudes observadas)[cite: 1].
  * `FL-02`: SoI → Operador (alerta crítica contextualizada)[cite: 1].
* **MoE B4 relacionados:** `MOE-01` (Oportunidad de alerta local < 500 ms)[cite: 1].
* **Supuestos / asuntos por validar:** El caso indica que $> 25\text{ vehículos/minuto}$ más "mala calidad del aire" es condición crítica, pero no define el umbral numérico de mala calidad del aire; queda registrado como pendiente sin inventar valores[cite: 1].

---

## UC-05 – Gestionar continuidad y sincronización ante pérdida/restablecimiento de conectividad (Escenario Obligatorio)

* **Actor principal:** Personal técnico de operación y mantenimiento[cite: 1].
* **Actor secundario:** Infraestructura de conectividad (actor/entidad externa de enlace)[cite: 1].
* **Objetivo / Propósito:** Garantizar que las mediciones recolectadas durante una interrupción de red se conserven localmente y se sincronicen ordenadamente al restablecerse la conectividad, permitiendo al personal técnico supervisar el estado de continuidad[cite: 1].
* **Sujeto (SoI):** Plataforma IoT Evolutiva para Monitoreo Ambiental y Flujo Vehicular Urbano (EcoTráfico-IoT)[cite: 1].
* **Precondiciones:** El SoI se encuentra operando en campo con alimentación energética disponible (restricción máxima $1.5\text{ W}$); existen mediciones periódicas cada $5\text{ s}$ y capacidad de almacenamiento local habilitada para al menos $50$ lecturas[cite: 1].
* **Disparador:** La infraestructura de conectividad externa pierde disponibilidad o deja de confirmar la recepción de paquetes enviados por el SoI[cite: 1].

**Flujo principal:**
1. El SoI detecta la pérdida de disponibilidad del enlace externo de conectividad[cite: 1].
2. El SoI continúa adquiriendo y validando las cinco variables ambientales y vehiculares cada $5\text{ s}$ de forma autónoma[cite: 1].
3. El SoI conserva localmente cada lectura con su marca temporal y referencia espacial[cite: 1].
4. El SoI mantiene operativa la evaluación de umbrales y la emisión de alertas locales ($< 500\text{ ms}$) sin depender de internet[cite: 1].
5. La infraestructura de conectividad restablece el enlace externo y el SoI detecta la disponibilidad de red[cite: 1].
6. El SoI inicia la sincronización de las lecturas retenidas en orden cronológico[cite: 1].
7. El SoI recibe confirmación de sincronización y actualiza su estado operativo para consulta del personal técnico[cite: 1].

**Flujos alternativos:**
* **A1.** Si el personal técnico consulta el estado operativo durante la desconexión (por vía local o tras reconexión), el SoI reporta el tiempo sin enlace y la cantidad de lecturas pendientes de sincronizar[cite: 1].
* **A2.** Si ocurren microcortes intermitentes, el SoI sincroniza por lotes conforme el enlace esté disponible, evitando duplicar registros ya confirmados[cite: 1].

**Excepciones:**
* **E1.** Si la interrupción de conectividad supera la capacidad de retención configurada (más de $50$ lecturas), el SoI aplica la política de sobrescritura o priorización que deberá definirse y registra la brecha de datos perdidos para auditoría[cite: 1].
* **E2.** Si durante la sincronización se interrumpe nuevamente el enlace, el SoI conserva las lecturas aún no confirmadas y reintenta al siguiente restablecimiento[cite: 1].

* **Postcondiciones:** Al menos las últimas $50$ lecturas generadas durante el corte quedan sincronizadas con sus marcas temporales originales y el personal técnico dispone del registro de continuidad del evento[cite: 1].
* **Necesidades B1 relacionadas:** `NEED-05` (conocer el estado de operación y detectar pérdida de conectividad o fallas de continuidad)[cite: 1].
* **Flujos B3 relacionados:**
  * `FL-01`: Entorno físico vial → SoI (magnitudes observadas)[cite: 1].
  * `FL-06`: Infraestructura de conectividad ↔ SoI (disponibilidad de enlace, transmisión y confirmaciones de sincronización)[cite: 1].
  * `FL-07`: Personal técnico ↔ SoI (información de estado, diagnóstico y acciones autorizadas de mantenimiento)[cite: 1].
* **MoE B4 relacionados:** `MOE-03` (Continuidad de datos: mínimo 50 lecturas conservadas y sincronizadas)[cite: 1].
* **Supuestos / asuntos por validar:** Debe precisarse si el mínimo de "50 lecturas" corresponde a 50 registros completos (las 5 variables juntas), 50 lecturas individuales por variable o por punto de medición, así como la política de reemplazo si se llena el almacenamiento[cite: 1].

---

## UC-03 – Consultar históricos y tendencias

* **Actor principal:** Analista de movilidad y ambiente[cite: 1].
* **Actor secundario:** Gerencia de Movilidad y Gestión Ambiental[cite: 1].
* **Objetivo / Propósito:** Permitir al analista recuperar series temporales históricas de múltiples zonas y periodos para identificar focos críticos de contaminación y congestión[cite: 1].
* **Sujeto (SoI):** Plataforma IoT Evolutiva para Monitoreo Ambiental y Flujo Vehicular Urbano (EcoTráfico-IoT)[cite: 1].
* **Precondiciones:** El analista cuenta con autorización de acceso; existen datos históricos sincronizados en el SoI[cite: 1].
* **Disparador:** El analista requiere comparar el comportamiento ambiental y vehicular entre distintas intersecciones o franjas horarias[cite: 1].

**Flujo principal:**
1. El analista ingresa los criterios de búsqueda (rango de fechas, intersecciones y variables de interés)[cite: 1].
2. El SoI valida los permisos y la coherencia del rango temporal solicitado[cite: 1].
3. El SoI recupera las series históricas sincronizadas junto con sus metadatos de calidad[cite: 1].
4. El SoI presenta las series temporales comparables indicando explícitamente los intervalos con ausencia de datos o lecturas inválidas[cite: 1].
5. El analista exporta o revisa los resultados para su estudio[cite: 1].

**Flujos alternativos:**
* **A1.** Si el analista solicita comparación entre dos intersecciones con distinta disponibilidad de registros, el SoI alinea las marcas temporales y señala las diferencias de cobertura[cite: 1].

**Excepciones:**
* **E1.** Si el rango de fechas solicitado excede el histórico disponible, el SoI informa el periodo máximo consultable[cite: 1].
* **E2.** Si no existen registros válidos en el periodo seleccionado, el SoI notifica la ausencia de datos sin generar valores estimados[cite: 1].

* **Postcondiciones:** El analista obtiene las series históricas íntegras y trazables con indicación clara de calidad y continuidad[cite: 1].
* **Necesidades B1 relacionadas:** `NEED-03` (consultar históricos consistentes para analizar tendencias y comparar periodos)[cite: 1].
* **Flujos B3 relacionados:**
  * `FL-03`: SoI → Analista (información histórica y metadatos de calidad)[cite: 1].
* **MoE B4 relacionados:** `MOE-04` (Cobertura de información válida), `MOE-06` (Preparación para analítica futura)[cite: 1].
* **Supuestos / asuntos por validar:** Falta definir el tiempo mínimo de retención histórica en el sistema y los formatos estándar de exportación[cite: 1].