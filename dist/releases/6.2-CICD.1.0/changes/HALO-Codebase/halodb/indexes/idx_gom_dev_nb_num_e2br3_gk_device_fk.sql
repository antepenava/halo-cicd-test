-- liquibase formatted sql
-- changeset HALODB:1764329113722 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_dev_nb_num_e2br3_gk_device_fk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_dev_nb_num_e2br3_gk_device_fk.sql:null:d0e26b46e8f53988941c6a1601fc142d7ad75866:create

create index halodb.idx_gom_dev_nb_num_e2br3_gk_device_fk on
    halodb.gom_dev_nb_num (
        gom_e2br3_g_k_device_id
    );

