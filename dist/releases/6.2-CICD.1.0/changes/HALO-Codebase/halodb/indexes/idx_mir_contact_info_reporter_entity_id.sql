-- liquibase formatted sql
-- changeset HALODB:1764329204584 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_contact_info_reporter_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_contact_info_reporter_entity_id.sql:null:326cd58633a847fe10e429e0d863f4eb57da0d53:create

create index halodb.idx_mir_contact_info_reporter_entity_id on
    halodb.mir_contact_info_reporter (
        entity_id
    );

