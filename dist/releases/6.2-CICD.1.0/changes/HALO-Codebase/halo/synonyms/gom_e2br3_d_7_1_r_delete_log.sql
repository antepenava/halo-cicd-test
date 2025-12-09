-- liquibase formatted sql
-- changeset HALO:1764328967706 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_e2br3_d_7_1_r_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_e2br3_d_7_1_r_delete_log.sql:null:e7d30190a862a150f22fa174fd99885d6f37a43c:create

create or replace editionable synonym halo.gom_e2br3_d_7_1_r_delete_log for halodb.vw_gom_e2br3_d_7_1_r_delete_log;

