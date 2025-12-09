-- liquibase formatted sql
-- changeset HALODB:1764329269313 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_med_prod_cd_whodd_c_old_version_id_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_med_prod_cd_whodd_c_old_version_id_e.sql:null:e4e6b57e27a954ecd68acdf80c4da59cf3229dbd:create

create index halodb.idx_whodd_c_med_prod_cd_whodd_c_old_version_id_e on
    halodb.whodd_c_med_prod_cd (
        whodd_c_old_version_id,
        entity_id
    );

