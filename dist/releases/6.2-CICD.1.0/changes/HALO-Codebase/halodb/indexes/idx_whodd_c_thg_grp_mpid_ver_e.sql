-- liquibase formatted sql
-- changeset HALODB:1764329277068 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_thg_grp_mpid_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_thg_grp_mpid_ver_e.sql:null:c71cb7b534368d958f990f23dfd6e65c128b3181:create

create index halodb.idx_whodd_c_thg_grp_mpid_ver_e on
    halodb.whodd_c_thg_grp (
        med_prod_id,
        whodd_c_version_id,
        entity_id
    );

