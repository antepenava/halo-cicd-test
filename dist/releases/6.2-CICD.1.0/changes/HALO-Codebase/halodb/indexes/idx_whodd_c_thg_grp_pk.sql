-- liquibase formatted sql
-- changeset HALODB:1764329277205 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_thg_grp_pk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_thg_grp_pk.sql:null:a6ac63700c34ec862cee613751242780e600ccc4:create

create unique index halodb.idx_whodd_c_thg_grp_pk on
    halodb.whodd_c_thg_grp (
        whodd_c_thg_grp_id
    );

