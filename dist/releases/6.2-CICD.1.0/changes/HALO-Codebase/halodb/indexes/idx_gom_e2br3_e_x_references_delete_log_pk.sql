-- liquibase formatted sql
-- changeset HALODB:1764329123371 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_e_x_references_delete_log_pk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_e_x_references_delete_log_pk.sql:null:2c6cd422be19eddc90e125dc05355a078180f133:create

create index halodb.idx_gom_e2br3_e_x_references_delete_log_pk on
    halodb.gom_e2br3_e_x_references_delete_log (
        gom_e2br3_e_x_references_id
    );

