-- liquibase formatted sql
-- changeset HALODB:1764329206641 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_dev_ukab_id_num_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_dev_ukab_id_num_delete_log_session_id.sql:null:8c6ff81a2654a039c5395af63b2dddc2d8469ed4:create

create index halodb.idx_mir_dev_ukab_id_num_delete_log_session_id on
    halodb.mir_dev_ukab_id_num_delete_log (
        session_id
    );

