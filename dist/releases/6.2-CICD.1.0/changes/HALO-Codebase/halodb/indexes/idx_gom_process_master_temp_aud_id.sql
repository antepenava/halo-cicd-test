-- liquibase formatted sql
-- changeset HALODB:1764329137091 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_process_master_temp_aud_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_process_master_temp_aud_id.sql:null:1d1097a18963583199ef5ce8f694c49f897af927:create

create index halodb.idx_gom_process_master_temp_aud_id on
    halodb.gom_process_master_temp_audit (
        master_id
    );

