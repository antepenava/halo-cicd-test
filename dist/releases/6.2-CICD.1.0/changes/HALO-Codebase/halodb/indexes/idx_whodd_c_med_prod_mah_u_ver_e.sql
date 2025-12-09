-- liquibase formatted sql
-- changeset HALODB:1764329270602 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_med_prod_mah_u_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_med_prod_mah_u_ver_e.sql:null:302aee880d4e655bd1a7b68baa0e05cfde98da95:create

create index halodb.idx_whodd_c_med_prod_mah_u_ver_e on
    halodb.whodd_c_med_prod ( upper(marketing_auth_holder),
        whodd_c_version_id,
        entity_id
    );

