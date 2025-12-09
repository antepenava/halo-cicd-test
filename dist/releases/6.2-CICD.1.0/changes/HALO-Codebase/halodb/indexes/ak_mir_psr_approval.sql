-- liquibase formatted sql
-- changeset HALODB:1764329092068 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\ak_mir_psr_approval.sql
-- sqlcl_snapshot src/database/halodb/indexes/ak_mir_psr_approval.sql:null:ade44b3dd2f65c137512b9a62bf2b855f874c2a9:create

create unique index halodb.ak_mir_psr_approval on
    halodb.psr_approval (
        master_id,
        revision,
        entity_id
    );

