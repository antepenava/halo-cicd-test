-- liquibase formatted sql
-- changeset HALODB:1764329270151 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_med_prod_drug_name_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_med_prod_drug_name_ver_e.sql:null:15b5cbee29857a26071f827b720a34559cd11aee:create

create index halodb.idx_whodd_c_med_prod_drug_name_ver_e on
    halodb.whodd_c_med_prod (
        drug_name,
        whodd_c_version_id,
        entity_id
    );

