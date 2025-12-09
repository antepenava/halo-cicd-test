-- liquibase formatted sql
-- changeset HALODB:1764329139242 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_rca_capa_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_rca_capa_delete_log_deleted_timestamp.sql:null:aecbb442c46d99e24c14acab01681f19a3a1780b:create

create index halodb.idx_gom_rca_capa_delete_log_deleted_timestamp on
    halodb.gom_rca_capa_delete_log (
        deleted_timestamp
    );

