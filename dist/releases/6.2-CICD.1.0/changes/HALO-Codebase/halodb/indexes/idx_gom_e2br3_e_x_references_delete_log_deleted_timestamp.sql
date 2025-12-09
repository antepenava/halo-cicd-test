-- liquibase formatted sql
-- changeset HALODB:1764329123234 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_e_x_references_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_e_x_references_delete_log_deleted_timestamp.sql:null:791d23c8106025cb79937ce7415185f9c2a897bf:create

create index halodb.idx_gom_e2br3_e_x_references_delete_log_deleted_timestamp on
    halodb.gom_e2br3_e_x_references_delete_log (
        deleted_timestamp
    );

