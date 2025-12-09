-- liquibase formatted sql
-- changeset HALODB:1764329170881 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_imdrf_status.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_imdrf_status.sql:null:c8802367a8810df657b3af803146cda261df206e:create

create index halodb.idx_imdrf_status on
    halodb.imdrf (
        entity_id,
        status
    );

