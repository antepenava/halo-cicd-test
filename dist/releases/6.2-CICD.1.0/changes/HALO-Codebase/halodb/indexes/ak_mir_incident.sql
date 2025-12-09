-- liquibase formatted sql
-- changeset HALODB:1764329091822 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\ak_mir_incident.sql
-- sqlcl_snapshot src/database/halodb/indexes/ak_mir_incident.sql:null:86ae8025f792ab899ec8fefada55443d9d7066e3:create

create unique index halodb.ak_mir_incident on
    halodb.mir_incident (
        master_id,
        revision,
        entity_id
    );

