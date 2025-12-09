-- liquibase formatted sql
-- changeset HALODB:1764329276561 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_thg_grp_cd_thg_grp_id_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_thg_grp_cd_thg_grp_id_e.sql:null:58214566bd5788596b2d8817c139252ea4c47343:create

create index halodb.idx_whodd_c_thg_grp_cd_thg_grp_id_e on
    halodb.whodd_c_thg_grp_cd (
        thg_grp_id,
        entity_id
    );

