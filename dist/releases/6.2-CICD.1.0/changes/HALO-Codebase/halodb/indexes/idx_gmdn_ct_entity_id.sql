-- liquibase formatted sql
-- changeset HALODB:1764329105181 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gmdn_ct_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gmdn_ct_entity_id.sql:null:93ba47130345680208491b11fec49fb79b8a8341:create

create index halodb.idx_gmdn_ct_entity_id on
    halodb.gmdn_ct (
        entity_id
    );

