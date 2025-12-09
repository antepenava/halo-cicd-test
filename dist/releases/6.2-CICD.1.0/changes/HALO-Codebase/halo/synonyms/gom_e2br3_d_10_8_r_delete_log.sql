-- liquibase formatted sql
-- changeset HALO:1764328967453 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_e2br3_d_10_8_r_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_e2br3_d_10_8_r_delete_log.sql:null:bd452ce8733140a5a64357031a5ca7359b43d37b:create

create or replace editionable synonym halo.gom_e2br3_d_10_8_r_delete_log for halodb.vw_gom_e2br3_d_10_8_r_delete_log;

