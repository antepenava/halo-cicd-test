-- liquibase formatted sql
-- changeset HALODB:1764329150755 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gpm_nvl_wf.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gpm_nvl_wf.sql:null:a05be394a6e826375ad40362e12cf15207e53d7c:create

create index halodb.idx_gpm_nvl_wf on
    halodb.gom_process_master ( nvl(master_wf_id, 1) );

