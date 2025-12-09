-- liquibase formatted sql
-- changeset HALODB:1764329128634 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_icsr_message_queue_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_icsr_message_queue_entity_id.sql:null:97c9f6423dea1f0c1e020cf8249a9e652200f3dd:create

create index halodb.idx_gom_e2br3_icsr_message_queue_entity_id on
    halodb.gom_e2br3_icsr_message_queue (
        entity_id
    );

