-- liquibase formatted sql
-- changeset HALO:1764328968227 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_e2br3_d_9_4_r_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_e2br3_d_9_4_r_delete_log.sql:null:e07deb86076d31f78f878a080bdeafb317df9ac1:create

create or replace editionable synonym halo.gom_e2br3_d_9_4_r_delete_log for halodb.vw_gom_e2br3_d_9_4_r_delete_log;

