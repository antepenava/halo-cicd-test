-- liquibase formatted sql
-- changeset HALODB:1764329205730 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_dev_nb_id_num_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_dev_nb_id_num_delete_log_entity_id.sql:null:978bc148c82fb0516e7d949671d14d7a9b23966f:create

create index halodb.idx_mir_dev_nb_id_num_delete_log_entity_id on
    halodb.mir_dev_nb_id_num_delete_log (
        entity_id
    );

