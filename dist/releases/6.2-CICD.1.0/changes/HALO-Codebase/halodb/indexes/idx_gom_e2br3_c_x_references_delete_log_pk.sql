-- liquibase formatted sql
-- changeset HALODB:1764329119088 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_c_x_references_delete_log_pk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_c_x_references_delete_log_pk.sql:null:816c26319538cb30ce4b02871c51e7a80052369f:create

create index halodb.idx_gom_e2br3_c_x_references_delete_log_pk on
    halodb.gom_e2br3_c_x_references_delete_log (
        gom_e2br3_c_x_references_id
    );

