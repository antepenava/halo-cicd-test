-- liquibase formatted sql
-- changeset HALODB:1764329169310 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_imdrf_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_imdrf_delete_log_entity_id.sql:null:b7ecae24c40766593460401c2f8b56b27275cbff:create

create index halodb.idx_imdrf_delete_log_entity_id on
    halodb.imdrf_delete_log (
        entity_id
    );

