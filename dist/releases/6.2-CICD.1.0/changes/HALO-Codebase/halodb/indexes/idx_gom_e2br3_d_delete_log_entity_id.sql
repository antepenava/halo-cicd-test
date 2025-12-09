-- liquibase formatted sql
-- changeset HALODB:1764329122477 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_d_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_d_delete_log_entity_id.sql:null:febaa649025617dbed857bf5ffc0deea9d053470:create

create index halodb.idx_gom_e2br3_d_delete_log_entity_id on
    halodb.gom_e2br3_d_delete_log (
        entity_id
    );

