-- liquibase formatted sql
-- changeset HALODB:1764329129283 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_event_listedness_de.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_event_listedness_de.sql:null:24e02f92d2a15feaa22d358d8112baa700598057:create

create index halodb.idx_gom_event_listedness_de on
    halodb.gom_event_listedness (
        product_id,
        event_id
    );

