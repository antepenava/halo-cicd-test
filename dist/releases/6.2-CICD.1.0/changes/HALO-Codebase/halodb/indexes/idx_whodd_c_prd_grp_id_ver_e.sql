-- liquibase formatted sql
-- changeset HALODB:1764329273597 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_prd_grp_id_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_prd_grp_id_ver_e.sql:null:0bb421549cc96b51407c4829a0415d01132da9c9:create

create unique index halodb.idx_whodd_c_prd_grp_id_ver_e on
    halodb.whodd_c_prod_group (
        prd_grp_id,
        whodd_c_version_id,
        entity_id
    );

