-- liquibase formatted sql
-- changeset HALODB:1764329091761 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\ak_mir_fsca_desc.sql
-- sqlcl_snapshot src/database/halodb/indexes/ak_mir_fsca_desc.sql:null:af50552cd76179785555fd291fa14679432b0eb5:create

create unique index halodb.ak_mir_fsca_desc on
    halodb.mir_fsca (
        master_id,
        revision,
        entity_id
    );

