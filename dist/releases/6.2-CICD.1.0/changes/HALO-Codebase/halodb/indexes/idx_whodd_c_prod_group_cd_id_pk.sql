-- liquibase formatted sql
-- changeset HALODB:1764329273920 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_prod_group_cd_id_pk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_prod_group_cd_id_pk.sql:null:8d224f34962a1ea34e77a458ffb97a09ea0e2380:create

create unique index halodb.idx_whodd_c_prod_group_cd_id_pk on
    halodb.whodd_c_prod_group_cd (
        whodd_c_prod_group_cd_id
    );

