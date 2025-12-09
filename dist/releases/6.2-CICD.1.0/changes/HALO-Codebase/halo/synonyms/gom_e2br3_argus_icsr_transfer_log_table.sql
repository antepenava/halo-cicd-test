-- liquibase formatted sql
-- changeset HALO:1764328966115 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_e2br3_argus_icsr_transfer_log_table.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_e2br3_argus_icsr_transfer_log_table.sql:null:ae9e4d096a31aba46107446750922f4739a553b4:create

create or replace editionable synonym halo.gom_e2br3_argus_icsr_transfer_log_table for halodb.vw_gom_e2br3_argus_icsr_transfer_log_table
;

