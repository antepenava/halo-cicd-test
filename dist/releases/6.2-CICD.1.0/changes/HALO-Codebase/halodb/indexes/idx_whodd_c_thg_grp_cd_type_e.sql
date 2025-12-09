-- liquibase formatted sql
-- changeset HALODB:1764329276620 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_thg_grp_cd_type_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_thg_grp_cd_type_e.sql:null:34e8f73b830c45483ad5074d2664544e28f3a1e6:create

create index halodb.idx_whodd_c_thg_grp_cd_type_e on
    halodb.whodd_c_thg_grp_cd (
        cd_type,
        entity_id
    );

