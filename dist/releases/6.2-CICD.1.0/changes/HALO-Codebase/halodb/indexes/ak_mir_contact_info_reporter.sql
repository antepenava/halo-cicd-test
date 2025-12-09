-- liquibase formatted sql
-- changeset HALODB:1764329091523 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\ak_mir_contact_info_reporter.sql
-- sqlcl_snapshot src/database/halodb/indexes/ak_mir_contact_info_reporter.sql:null:9bcd1e88f1b6848fa796b48c22a7eb967672995b:create

create unique index halodb.ak_mir_contact_info_reporter on
    halodb.mir_contact_info_reporter (
        master_id,
        revision,
        entity_id
    );

