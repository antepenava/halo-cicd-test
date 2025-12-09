-- liquibase formatted sql
-- changeset HALODB:1764329118809 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_c_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_c_entity_id.sql:null:7ad25065ee8a7096516ef0797cc7756663c832f6:create

create index halodb.idx_gom_e2br3_c_entity_id on
    halodb.gom_e2br3_c (
        entity_id
    );

