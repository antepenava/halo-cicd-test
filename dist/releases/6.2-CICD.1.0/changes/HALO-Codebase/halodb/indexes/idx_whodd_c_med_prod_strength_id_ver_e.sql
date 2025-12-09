-- liquibase formatted sql
-- changeset HALODB:1764329271443 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_med_prod_strength_id_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_med_prod_strength_id_ver_e.sql:null:de6130fb783511d6b1c2daa96c7682e8dc45d119:create

create index halodb.idx_whodd_c_med_prod_strength_id_ver_e on
    halodb.whodd_c_med_prod (
        strength_id,
        whodd_c_version_id,
        entity_id
    );

