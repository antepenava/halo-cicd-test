-- liquibase formatted sql
-- changeset HALODB:1764329168830 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_idf_id_mapping_who_dde_hd_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_idf_id_mapping_who_dde_hd_e.sql:null:d24aa8dea13a4848bea6faf2c9c420d94c425aa3:create

create index halodb.idx_idf_id_mapping_who_dde_hd_e on
    halodb.idf_id_mapping (
        who_dde_hd,
        entity_id
    );

