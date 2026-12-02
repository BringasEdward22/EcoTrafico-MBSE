package EcoTrafico_CajaNegra {
    doc /* Modelo de Caja Negra (Capa Problema B1-B4) - Plataforma EcoTrafico-IoT */

    // =========================================================================
    // 1. DEFINICION DE PUERTOS DE FRONTERA (Intercambios B3)
    // =========================================================================
    port def PuertoMagnitudesFisicas;
    port def PuertoAlertasOperador;
    port def PuertoConsultasOperador;
    port def PuertoHistoricosAnalista;
    port def PuertoInfoPublica;
    port def PuertoConectividad;
    port def PuertoMantenimiento;
    port def PuertoAnaliticaFutura;

    // =========================================================================
    // 2. SISTEMA DE INTERES (SoI - Caja Negra, sin arquitectura interna)
    // =========================================================================
    part def PlataformaEcoTraficoIoT {
        doc /* Plataforma IoT Evolutiva para Monitoreo Ambiental y Flujo Vehicular Urbano.
               Delimitada como Caja Negra: sin sensores, ESP32, brokers ni bases de datos. */

        port inEntorno : ~PuertoMagnitudesFisicas;
        port outAlertaOperador : PuertoAlertasOperador;
        port inConsultaOperador : ~PuertoConsultasOperador;
        port outDatosAnalista : PuertoHistoricosAnalista;
        port outInfoCiudadano : PuertoInfoPublica;
        port ioRed : PuertoConectividad;
        port ioMantenimiento : PuertoMantenimiento;
        port outDatasetIA : PuertoAnaliticaFutura;
    }

    // =========================================================================
    // 3. ENTIDADES EXTERNAS Y ACTORES (Celdas B2 y B3)
    // =========================================================================
    part def EntornoFisicoVial {
        port outMagnitudes : PuertoMagnitudesFisicas;
    }

    part def OperadorCentroControl {
        port inAlertas : ~PuertoAlertasOperador;
        port outConsultas : PuertoConsultasOperador;
    }

    part def AnalistaMovilidadAmbiente {
        port inHistoricos : ~PuertoHistoricosAnalista;
    }

    part def CiudadanoConductor {
        port inInfoPublica : ~PuertoInfoPublica;
    }

    part def PersonalTecnicoMantenimiento {
        port ioSoporte : ~PuertoMantenimiento;
    }

    part def InfraestructuraConectividad {
        port ioEnlace : ~PuertoConectividad;
    }

    part def AdministradorSistema;
    part def GerenciaMovilidadGestionAmbiental;

    part def ServicioAnaliticaFutura {
        port inDataset : ~PuertoAnaliticaFutura;
    }

    // =========================================================================
    // 4. CASOS DE USO (Celda B2 - Alineados con 02_casos_uso_B2.csv)
    // =========================================================================
    use case def UC01_ConsultarCondicionesIntegradas {
        subject sistema : PlataformaEcoTraficoIoT;
        actor operador : OperadorCentroControl;
        actor analista : AnalistaMovilidadAmbiente;
        objective {
            doc /* Obtener variables ambientales y flujo vehicular integrados por ubicacion y periodo. */
        }
    }

    use case def UC02_GestionarAlertaUmbralAmbiental {
        subject sistema : PlataformaEcoTraficoIoT;
        actor operador : OperadorCentroControl;
        objective {
            doc /* Generar y comunicar alerta local oportuna (< 500 ms) al superar umbrales (CO2 > 1000 ppm, Temp > 38 C o ICA > 150). */
        }
    }

    use case def UC03_ConsultarHistoricosTendencias {
        subject sistema : PlataformaEcoTraficoIoT;
        actor analista : AnalistaMovilidadAmbiente;
        objective {
            doc /* Recuperar series temporales consistentes para comparar zonas y periodos. */
        }
    }

    use case def UC04_ConsultarInformacionPublica {
        subject sistema : PlataformaEcoTraficoIoT;
        actor ciudadano : CiudadanoConductor;
        objective {
            doc /* Visualizar el estado ambiental y vehicular publico del corredor vial. */
        }
    }

    use case def UC05_GestionarContinuidadSincronizacion {
        subject sistema : PlataformaEcoTraficoIoT;
        actor tecnico : PersonalTecnicoMantenimiento;
        actor red : InfraestructuraConectividad;
        objective {
            doc /* Retener localmente al menos 50 lecturas sin red y sincronizar al restablecerse la conectividad. */
        }
    }

    use case def UC06_RevisarCalidadEstadoInformacion {
        subject sistema : PlataformaEcoTraficoIoT;
        actor admin : AdministradorSistema;
        objective {
            doc /* Verificar validez de registros, continuidad de datos y reglas de acceso. */
        }
    }

    use case def UC07_ConsultarIndicadoresGestion {
        subject sistema : PlataformaEcoTraficoIoT;
        actor gerencia : GerenciaMovilidadGestionAmbiental;
        objective {
            doc /* Obtener reportes consolidados por arteria vial para evaluar impacto urbano y apoyar decisiones. */
        }
    }

    // =========================================================================
    // 5. CONTEXTO DEL SISTEMA (Celda B3 - Frontera y flujos FL-01 a FL-08)
    // =========================================================================
    part def ContextoEcoTrafico {
        part soi : PlataformaEcoTraficoIoT;

        // Entidades externas Fase 1
        part entorno : EntornoFisicoVial;
        part operador : OperadorCentroControl;
        part analista : AnalistaMovilidadAmbiente;
        part ciudadano : CiudadanoConductor;
        part tecnico : PersonalTecnicoMantenimiento;
        part conectividad : InfraestructuraConectividad;
        part admin : AdministradorSistema;
        part gerencia : GerenciaMovilidadGestionAmbiental;

        // Entidad externa Fase 2 (Futura)
        part analiticaFutura : ServicioAnaliticaFutura;

        // Conexiones de frontera (FL-01 a FL-08)
        connect entorno.outMagnitudes to soi.inEntorno;
        connect soi.outAlertaOperador to operador.inAlertas;
        connect soi.outDatosAnalista to analista.inHistoricos;
        connect operador.outConsultas to soi.inConsultaOperador;
        connect soi.outInfoCiudadano to ciudadano.inInfoPublica;
        connect conectividad.ioEnlace to soi.ioRed;
        connect tecnico.ioSoporte to soi.ioMantenimiento;
        connect soi.outDatasetIA to analiticaFutura.inDataset;
    }

    // =========================================================================
    // 6. VISTAS PARA DIAGRAMAS EN SYSIDE (Para exportar a evidence/diagrams/)
    // =========================================================================
    private import Views::*;

    view Vista_1_ContextoCajaNegra {
        expose ContextoEcoTrafico::*;
    }

    view Vista_2_CasosDeUso {
        expose UC01_ConsultarCondicionesIntegradas;
        expose UC02_GestionarAlertaUmbralAmbiental;
        expose UC03_ConsultarHistoricosTendencias;
        expose UC04_ConsultarInformacionPublica;
        expose UC05_GestionarContinuidadSincronizacion;
        expose UC06_RevisarCalidadEstadoInformacion;
        expose UC07_ConsultarIndicadoresGestion;
    }
}