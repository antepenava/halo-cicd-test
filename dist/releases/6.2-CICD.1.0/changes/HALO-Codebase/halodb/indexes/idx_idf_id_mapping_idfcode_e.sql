-- liquibase formatted sql
-- changeset HALODB:1764329168706 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_idf_id_mapping_idfcode_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_idf_id_mapping_idfcode_e.sql:null:a0c1831b9b08c16c59928ac7bd2cdecb281505b4:create

create index halodb.idx_idf_id_mapping_idfcode_e on
    halodb.idf_id_mapping (
        idfcode,
        entity_id
    );

