-- liquibase formatted sql
-- changeset HALODB:1764329212355 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_nb_cert_num_2_device_info_fk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_nb_cert_num_2_device_info_fk.sql:null:99506eda01eab60ca203ac1defed87a36717d387:create

create index halodb.idx_mir_nb_cert_num_2_device_info_fk on
    halodb.mir_dev_nb_cert_num (
        mir_device_info_id
    );

