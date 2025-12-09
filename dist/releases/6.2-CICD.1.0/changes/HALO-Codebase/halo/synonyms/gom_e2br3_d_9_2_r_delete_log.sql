-- liquibase formatted sql
-- changeset HALO:1764328968097 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_e2br3_d_9_2_r_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_e2br3_d_9_2_r_delete_log.sql:null:ac0e0cca1017534863a6e8b88d6eb1bd9b757d01:create

create or replace editionable synonym halo.gom_e2br3_d_9_2_r_delete_log for halodb.vw_gom_e2br3_d_9_2_r_delete_log;

