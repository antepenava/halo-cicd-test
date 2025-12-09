-- liquibase formatted sql
-- changeset HALODB:1764329274362 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_prod_type_cd_prd_type_id_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_prod_type_cd_prd_type_id_e.sql:null:801b315cd1dea57f5848a4a1ce696632d3cb5a32:create

create index halodb.idx_whodd_c_prod_type_cd_prd_type_id_e on
    halodb.whodd_c_prod_type_cd (
        prd_type_id,
        entity_id
    );

