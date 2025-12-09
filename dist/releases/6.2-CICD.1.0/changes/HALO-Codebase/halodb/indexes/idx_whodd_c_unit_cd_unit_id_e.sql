-- liquibase formatted sql
-- changeset HALODB:1764329277485 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_unit_cd_unit_id_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_unit_cd_unit_id_e.sql:null:b8023e9b97eb14996b04bcfb5fab584144621c18:create

create index halodb.idx_whodd_c_unit_cd_unit_id_e on
    halodb.whodd_c_unit_cd (
        unit_id,
        entity_id
    );

