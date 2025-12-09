-- liquibase formatted sql
-- changeset HALODB:1764329260769 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_sub_sub_name_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_sub_sub_name_ver_e.sql:null:c235c2941ec057130d0aa2335e63065b1b3f3028:create

create index halodb.idx_whodd_b_sub_sub_name_ver_e on
    halodb.whodd_b_substances (
        substance_name,
        whodd_b_version_id,
        entity_id
    );

