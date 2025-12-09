-- liquibase formatted sql
-- changeset HALODB:1764329168640 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_idf_id_mapping_dddrcode_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_idf_id_mapping_dddrcode_e.sql:null:f59c689ab1e732c82e03540410bb924c72d74fbb:create

create index halodb.idx_idf_id_mapping_dddrcode_e on
    halodb.idf_id_mapping (
        dddrcode,
        entity_id
    );

