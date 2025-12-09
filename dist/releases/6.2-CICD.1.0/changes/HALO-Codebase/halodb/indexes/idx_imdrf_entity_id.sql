-- liquibase formatted sql
-- changeset HALODB:1764329169434 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_imdrf_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_imdrf_entity_id.sql:null:6266905ddacf787570058bd8c7a414922220adde:create

create index halodb.idx_imdrf_entity_id on
    halodb.imdrf (
        entity_id
    );

