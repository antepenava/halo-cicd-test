-- liquibase formatted sql
-- changeset HALODB:1764329123695 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_f_r_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_f_r_delete_log_entity_id.sql:null:65e311cb361ddb18f7f6445e4d3aa13a317d22f4:create

create index halodb.idx_gom_e2br3_f_r_delete_log_entity_id on
    halodb.gom_e2br3_f_r_delete_log (
        entity_id
    );

