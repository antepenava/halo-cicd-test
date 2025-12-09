-- liquibase formatted sql
-- changeset HALODB:1764329275403 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_strength_cd_strength_id_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_strength_cd_strength_id_e.sql:null:511eb6428054f874b7abca083c05ba13c9362693:create

create index halodb.idx_whodd_c_strength_cd_strength_id_e on
    halodb.whodd_c_strength_cd (
        strength_id,
        entity_id
    );

