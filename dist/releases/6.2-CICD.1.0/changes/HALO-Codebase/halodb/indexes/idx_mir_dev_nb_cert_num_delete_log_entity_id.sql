-- liquibase formatted sql
-- changeset HALODB:1764329205322 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_dev_nb_cert_num_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_dev_nb_cert_num_delete_log_entity_id.sql:null:2264188a0af2e3fc27403a663395a26bd6139897:create

create index halodb.idx_mir_dev_nb_cert_num_delete_log_entity_id on
    halodb.mir_dev_nb_cert_num_delete_log (
        entity_id
    );

