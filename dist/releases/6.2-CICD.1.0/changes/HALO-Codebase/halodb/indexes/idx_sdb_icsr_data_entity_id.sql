-- liquibase formatted sql
-- changeset HALODB:1764329251215 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_sdb_icsr_data_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_sdb_icsr_data_entity_id.sql:null:186aff2cbf0bef0cb217223a87a0cb4ad2165f62:create

create index halodb.idx_sdb_icsr_data_entity_id on
    halodb.sdb_icsr_data (
        entity_id
    );

