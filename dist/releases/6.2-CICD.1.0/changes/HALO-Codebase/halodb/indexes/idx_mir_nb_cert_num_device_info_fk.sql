-- liquibase formatted sql
-- changeset HALODB:1764329212412 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_nb_cert_num_device_info_fk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_nb_cert_num_device_info_fk.sql:null:138b571bb1b894cb17436973a0bfbd7975eb34cd:create

create index halodb.idx_mir_nb_cert_num_device_info_fk on
    halodb.mir_dev_nb_id_num (
        mir_device_info_id
    );

