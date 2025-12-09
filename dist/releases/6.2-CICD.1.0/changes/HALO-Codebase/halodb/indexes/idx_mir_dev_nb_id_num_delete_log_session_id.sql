-- liquibase formatted sql
-- changeset HALODB:1764329205794 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_dev_nb_id_num_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_dev_nb_id_num_delete_log_session_id.sql:null:57b6b62e7d9a294861fa400ed8f7579a0ef0c911:create

create index halodb.idx_mir_dev_nb_id_num_delete_log_session_id on
    halodb.mir_dev_nb_id_num_delete_log (
        session_id
    );

