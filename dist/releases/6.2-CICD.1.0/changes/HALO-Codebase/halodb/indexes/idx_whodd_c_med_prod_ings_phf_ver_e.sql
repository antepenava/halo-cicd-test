-- liquibase formatted sql
-- changeset HALODB:1764329270268 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_med_prod_ings_phf_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_med_prod_ings_phf_ver_e.sql:null:76217d5886bc2da402278f0b4a06d1bb4ffccd12:create

create index halodb.idx_whodd_c_med_prod_ings_phf_ver_e on
    halodb.whodd_c_med_prod (
        ings_phf,
        whodd_c_version_id,
        entity_id
    );

