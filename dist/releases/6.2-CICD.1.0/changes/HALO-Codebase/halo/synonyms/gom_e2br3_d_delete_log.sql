-- liquibase formatted sql
-- changeset HALO:1764328968290 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_e2br3_d_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_e2br3_d_delete_log.sql:null:bdcadcc17e183dbc1c89057263715e4bf54b0067:create

create or replace editionable synonym halo.gom_e2br3_d_delete_log for halodb.vw_gom_e2br3_d_delete_log;

