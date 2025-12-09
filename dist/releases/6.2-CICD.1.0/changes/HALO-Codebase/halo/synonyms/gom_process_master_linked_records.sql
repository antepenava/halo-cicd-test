-- liquibase formatted sql
-- changeset HALO:1764328974651 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_process_master_linked_records.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_process_master_linked_records.sql:null:46ad63961ca7172934b02b74b5d28ae555ec5a33:create

create or replace editionable synonym halo.gom_process_master_linked_records for halodb.vw_gom_process_master_linked_records;

