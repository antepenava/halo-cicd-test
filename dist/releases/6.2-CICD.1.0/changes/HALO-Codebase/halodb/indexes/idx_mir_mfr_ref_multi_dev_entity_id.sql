-- liquibase formatted sql
-- changeset HALODB:1764329212303 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_mfr_ref_multi_dev_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_mfr_ref_multi_dev_entity_id.sql:null:c4d15f2bba09ddc902af3cd39704f70f95f9762c:create

create index halodb.idx_mir_mfr_ref_multi_dev_entity_id on
    halodb.mir_mfr_ref_multi_dev (
        entity_id
    );

