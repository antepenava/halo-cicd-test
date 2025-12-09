-- liquibase formatted sql
-- changeset HALODB:1764329116044 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_argus_message_queue_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_argus_message_queue_entity_id.sql:null:87f9c012938d942f328d68846dd3602bb437aa8d:create

create index halodb.idx_gom_e2br3_argus_message_queue_entity_id on
    halodb.gom_e2br3_argus_message_queue (
        entity_id
    );

