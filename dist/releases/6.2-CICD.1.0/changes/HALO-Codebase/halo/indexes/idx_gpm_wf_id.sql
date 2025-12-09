-- liquibase formatted sql
-- changeset HALO:1764328441260 stripComments:false  logicalFilePath:HALO-Codebase\halo\indexes\idx_gpm_wf_id.sql
-- sqlcl_snapshot src/database/halo/indexes/idx_gpm_wf_id.sql:null:8ed83f8fb5995137bd1b3113ad27d6530d69eb57:create

create index halo.idx_gpm_wf_id on
    halodb.gom_process_master ( nvl(master_wf_id, 0) );

