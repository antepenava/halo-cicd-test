-- liquibase formatted sql
-- changeset HALODB:1764329205389 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_dev_nb_cert_num_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_dev_nb_cert_num_delete_log_session_id.sql:null:c37afda7a346933b751f401ab95daeb9dcc954fb:create

create index halodb.idx_mir_dev_nb_cert_num_delete_log_session_id on
    halodb.mir_dev_nb_cert_num_delete_log (
        session_id
    );

