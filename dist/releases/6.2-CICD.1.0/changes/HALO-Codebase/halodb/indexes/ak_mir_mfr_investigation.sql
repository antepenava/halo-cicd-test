-- liquibase formatted sql
-- changeset HALODB:1764329091949 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\ak_mir_mfr_investigation.sql
-- sqlcl_snapshot src/database/halodb/indexes/ak_mir_mfr_investigation.sql:null:236d94e13600bba3c6d97b15d3b7d819b903a319:create

create unique index halodb.ak_mir_mfr_investigation on
    halodb.mir_mfr_investigation (
        master_id,
        revision,
        entity_id
    );

