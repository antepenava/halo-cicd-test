-- liquibase formatted sql
-- changeset HALO:1764328987187 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\meddra_smq_x_pt_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/meddra_smq_x_pt_delete_log.sql:null:b1fffc6f89e721de330e6d6b6777ecb822ad98a3:create

create or replace editionable synonym halo.meddra_smq_x_pt_delete_log for halodb.vw_meddra_smq_x_pt_delete_log;

