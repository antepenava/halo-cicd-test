-- liquibase formatted sql
-- changeset HALODB:1764329249375 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_psr_approval_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_psr_approval_entity_id.sql:null:8700aa54f9195aa956ab6dee9b8b835f5ab08fef:create

create index halodb.idx_psr_approval_entity_id on
    halodb.psr_approval (
        entity_id
    );

