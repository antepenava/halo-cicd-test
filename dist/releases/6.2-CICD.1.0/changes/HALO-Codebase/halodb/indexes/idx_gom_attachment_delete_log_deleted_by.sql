-- liquibase formatted sql
-- changeset HALODB:1764329108632 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_attachment_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_attachment_delete_log_deleted_by.sql:null:de21ad825bb9a1800eed3eff2960c7dececc35b1:create

create index halodb.idx_gom_attachment_delete_log_deleted_by on
    halodb.gom_attachment_delete_log (
        deleted_by
    );

