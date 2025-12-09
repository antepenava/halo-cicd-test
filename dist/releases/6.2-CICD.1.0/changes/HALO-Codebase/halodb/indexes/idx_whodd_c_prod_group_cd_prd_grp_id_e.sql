-- liquibase formatted sql
-- changeset HALODB:1764329274019 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_prod_group_cd_prd_grp_id_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_prod_group_cd_prd_grp_id_e.sql:null:2466d34ad89914d32f0516013eff975982792c27:create

create index halodb.idx_whodd_c_prod_group_cd_prd_grp_id_e on
    halodb.whodd_c_prod_group_cd (
        prd_grp_id,
        entity_id
    );

