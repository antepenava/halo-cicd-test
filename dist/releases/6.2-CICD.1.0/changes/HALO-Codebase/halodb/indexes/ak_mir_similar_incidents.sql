-- liquibase formatted sql
-- changeset HALODB:1764329092244 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\ak_mir_similar_incidents.sql
-- sqlcl_snapshot src/database/halodb/indexes/ak_mir_similar_incidents.sql:null:29df5ec511554ded8ff9305145ebb86e6f0c019e:create

create unique index halodb.ak_mir_similar_incidents on
    halodb.mir_similar_incidents (
        master_id,
        revision,
        entity_id
    );

