-- liquibase formatted sql
-- changeset HALODB:1764329276681 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_thg_grp_cd_whodd_c_new_version_id_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_thg_grp_cd_whodd_c_new_version_id_e.sql:null:823ea74b03ea51a8058042720faeb2486f77df10:create

create index halodb.idx_whodd_c_thg_grp_cd_whodd_c_new_version_id_e on
    halodb.whodd_c_thg_grp_cd (
        whodd_c_new_version_id,
        entity_id
    );

