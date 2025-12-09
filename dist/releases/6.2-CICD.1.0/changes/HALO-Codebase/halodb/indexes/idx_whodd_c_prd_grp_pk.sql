-- liquibase formatted sql
-- changeset HALODB:1764329273700 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_prd_grp_pk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_prd_grp_pk.sql:null:28eb0310f2fa1820fbb5b7f19b47afbb33105ae0:create

create unique index halodb.idx_whodd_c_prd_grp_pk on
    halodb.whodd_c_prod_group (
        whodd_c_prod_group_id
    );

