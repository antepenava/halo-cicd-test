-- liquibase formatted sql
-- changeset HALODB:1764329206111 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_dev_ukab_cert_num_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_dev_ukab_cert_num_delete_log_entity_id.sql:null:5f07bdc4ee26c8b2b61a7aac21b371205de86810:create

create index halodb.idx_mir_dev_ukab_cert_num_delete_log_entity_id on
    halodb.mir_dev_ukab_cert_num_delete_log (
        entity_id
    );

