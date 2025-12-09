-- liquibase formatted sql
-- changeset HALODB:1764329170042 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_imdrf_map_fda_ncit_code_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_imdrf_map_fda_ncit_code_id.sql:null:e30021356a6d575797781f70c448cd1316718798:create

create index halodb.idx_imdrf_map_fda_ncit_code_id on
    halodb.imdrf_map_fda (
        ncit_code,
        entity_id
    );

