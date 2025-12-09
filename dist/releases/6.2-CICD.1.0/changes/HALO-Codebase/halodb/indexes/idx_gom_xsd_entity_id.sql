-- liquibase formatted sql
-- changeset HALODB:1764329149712 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_xsd_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_xsd_entity_id.sql:null:936c24cf87608c17f6c97239ada25dd7aeb3d5fd:create

create index halodb.idx_gom_xsd_entity_id on
    halodb.gom_xsd (
        entity_id
    );

