-- liquibase formatted sql
-- changeset HALODB:1764329274181 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_prod_group_cd_whodd_c_old_version_id_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_prod_group_cd_whodd_c_old_version_id_e.sql:null:57b6ee37c8cf15488bcfd720df2db002e0c5aa1a:create

create index halodb.idx_whodd_c_prod_group_cd_whodd_c_old_version_id_e on
    halodb.whodd_c_prod_group_cd (
        whodd_c_old_version_id,
        entity_id
    );

