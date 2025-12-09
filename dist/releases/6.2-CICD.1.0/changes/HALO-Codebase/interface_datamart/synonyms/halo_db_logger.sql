-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329948374 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\synonyms\halo_db_logger.sql
-- sqlcl_snapshot src/database/interface_datamart/synonyms/halo_db_logger.sql:null:217e9f473f80ba258d22b06828aec52f7ef2e638:create

create or replace editionable synonym interface_datamart.halo_db_logger for halodb.halo_db_logger;

