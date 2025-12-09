-- liquibase formatted sql
-- changeset HALODB:1764329129733 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_event_listedness_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_event_listedness_entity_id.sql:null:e9fa9a3c447fe67889a3617c6c94db8ce181cdf0:create

create index halodb.idx_gom_event_listedness_entity_id on
    halodb.gom_event_listedness (
        entity_id
    );

