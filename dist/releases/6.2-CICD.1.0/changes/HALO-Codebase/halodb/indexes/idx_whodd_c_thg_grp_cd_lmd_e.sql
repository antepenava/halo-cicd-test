-- liquibase formatted sql
-- changeset HALODB:1764329276497 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_thg_grp_cd_lmd_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_thg_grp_cd_lmd_e.sql:null:35f806485531a4608df8617e0054b44533f105ab:create

create index halodb.idx_whodd_c_thg_grp_cd_lmd_e on
    halodb.whodd_c_thg_grp_cd (
        last_modified_date,
        entity_id
    );

