UNIVERSIDAD PERUANA UNIÓN - FILIAL TARAPOTO
Curso: Inteligencia de Negocios (2026-2) - Unidad 3
Proyecto: Solución End-to-End de BI para Tiendas de Conveniencia Tambo+ (DM_TAMBO)
Docente: Ing. Wilder Marlo Rimarachin

Integrantes:
- Jhordy Manuel Vela Rojas
- Milagros del Pilar Arévalo Zegarra
- Héctor Brian Hurtado Espino

Contenido del Paquete (VELA_AREVALO_HURTADO_BI_U3):
- 01_DOCUMENTO/: Informe_Final_BI.docx e Informe_Final_BI.pdf
- 02_PRESENTACION/: Presentacion_Ejecutiva_BI.pptx
- 03_SQL_SERVER/: Scripts_DataMart.sql y Consultas_Validacion.sql
- 04_SSIS/: Proyecto_Integration_Services/ (Solución TAMBO.slnx y paquete ETL)
- 05_POWER_BI/: Dashboard_BI.pbix
- 06_EVIDENCIAS/: Capturas_y_validaciones/ y README.txt

Orden de Reproducción Técnica:
1. Origen OLTP: Esquema TAMBO_JHORDY en Oracle Database 21c XE.
2. Data Mart: Ejecutar 03_SQL_SERVER/Scripts_DataMart.sql en SQL Server 2022 para crear DM_TAMBO.
3. ETL SSIS: Abrir 04_SSIS/Proyecto_Integration_Services/TAMBO.slnx en Visual Studio, verificar conexiones Oracle/SQL Server y ejecutar Package (1).dtsx.
4. Validación: Ejecutar 03_SQL_SERVER/Consultas_Validacion.sql en SSMS para conciliar conteos (30,000 filas base / 30,001 incremental) y KPIs.
5. Visualización: Abrir 05_POWER_BI/Dashboard_BI.pbix en Power BI Desktop y pulsar "Actualizar".