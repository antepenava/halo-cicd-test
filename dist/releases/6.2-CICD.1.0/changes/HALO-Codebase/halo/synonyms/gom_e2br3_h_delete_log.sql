-- liquibase formatted sql
-- changeset HALO:1764328970085 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_e2br3_h_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_e2br3_h_delete_log.sql:null:1a3fd577c32557a0d79c3a04777ce03356229d2c:create

create or replace editionable synonym halo.gom_e2br3_h_delete_log for halodb.vw_gom_e2br3_h_delete_log;

