-- liquibase formatted sql
-- changeset HALODB:1764329204985 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_dev_distrib_country_device_info_fk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_dev_distrib_country_device_info_fk.sql:null:76f7c51253d0dad3a036d77b5b63f851359218c5:create

create index halodb.idx_mir_dev_distrib_country_device_info_fk on
    halodb.mir_dev_distrib_country (
        mir_device_info_id
    );

