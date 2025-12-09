-- liquibase formatted sql
-- changeset HALODB:1764329205049 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_dev_distrib_country_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_dev_distrib_country_entity_id.sql:null:03d6fbf0be5cf431886e20d7f90e205d9dbd2ea2:create

create index halodb.idx_mir_dev_distrib_country_entity_id on
    halodb.mir_dev_distrib_country (
        entity_id
    );

