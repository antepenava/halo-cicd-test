-- liquibase formatted sql
-- changeset HALODB:1764329168766 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_idf_id_mapping_lmd_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_idf_id_mapping_lmd_e.sql:null:3ecdf6632209b8760587d6263b9a4ba8bb94ef16:create

create index halodb.idx_idf_id_mapping_lmd_e on
    halodb.idf_id_mapping (
        last_modified_date,
        entity_id
    );

