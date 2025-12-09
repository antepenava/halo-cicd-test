-- liquibase formatted sql
-- changeset HALODB:1764329270092 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_med_prod_drug_name_u_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_med_prod_drug_name_u_ver_e.sql:null:0eaa0a80cca114e500bdc9e01096199c39857431:create

create index halodb.idx_whodd_c_med_prod_drug_name_u_ver_e on
    halodb.whodd_c_med_prod ( upper(drug_name),
        whodd_c_version_id,
        entity_id
    );

