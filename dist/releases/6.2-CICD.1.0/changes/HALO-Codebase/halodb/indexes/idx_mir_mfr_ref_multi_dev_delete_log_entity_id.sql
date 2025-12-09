-- liquibase formatted sql
-- changeset HALODB:1764329212188 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_mfr_ref_multi_dev_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_mfr_ref_multi_dev_delete_log_entity_id.sql:null:509928702779fb54542da22efb4e5feb91e5dab3:create

create index halodb.idx_mir_mfr_ref_multi_dev_delete_log_entity_id on
    halodb.mir_mfr_ref_multi_dev_delete_log (
        entity_id
    );

