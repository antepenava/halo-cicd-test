-- liquibase formatted sql
-- changeset HALODB:1764329122698 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_e_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_e_delete_log_deleted_by.sql:null:ffb41ce320b9d0752e92021e9392324666cc643d:create

create index halodb.idx_gom_e2br3_e_delete_log_deleted_by on
    halodb.gom_e2br3_e_delete_log (
        deleted_by
    );

