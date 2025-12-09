-- liquibase formatted sql
-- changeset HALODB:1764329277954 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_unit_l_cd_unit_id_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_unit_l_cd_unit_id_e.sql:null:06f68d1c314e10fe2bb3a53d18a28575a33795dc:create

create index halodb.idx_whodd_c_unit_l_cd_unit_id_e on
    halodb.whodd_c_unit_l_cd (
        unit_id,
        entity_id
    );

