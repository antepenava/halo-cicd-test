-- liquibase formatted sql
-- changeset HALODB:1764329276442 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_thg_grp_cd_id_pk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_thg_grp_cd_id_pk.sql:null:5de281a4cb47c6459e4aa5eb2b5317dc384e93cd:create

create unique index halodb.idx_whodd_c_thg_grp_cd_id_pk on
    halodb.whodd_c_thg_grp_cd (
        whodd_c_thg_grp_cd_id
    );

