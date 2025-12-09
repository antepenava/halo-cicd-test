-- liquibase formatted sql
-- changeset HALODB:1764329122308 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_d_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_d_delete_log_deleted_by.sql:null:264aa260c50f63fc88a78ffa384d8228e9fa1b5e:create

create index halodb.idx_gom_e2br3_d_delete_log_deleted_by on
    halodb.gom_e2br3_d_delete_log (
        deleted_by
    );

