-- liquibase formatted sql
-- changeset HALODB:1764329206575 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_dev_ukab_id_num_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_dev_ukab_id_num_delete_log_entity_id.sql:null:6605045f27032a5cc462b28961efd6e3a132d4c7:create

create index halodb.idx_mir_dev_ukab_id_num_delete_log_entity_id on
    halodb.mir_dev_ukab_id_num_delete_log (
        entity_id
    );

