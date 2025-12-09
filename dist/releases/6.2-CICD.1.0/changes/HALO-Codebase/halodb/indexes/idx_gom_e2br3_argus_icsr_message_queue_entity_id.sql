-- liquibase formatted sql
-- changeset HALODB:1764329115916 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_argus_icsr_message_queue_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_argus_icsr_message_queue_entity_id.sql:null:857d8dfb6fbcf7696b78a1b675ab21e7a50ddac0:create

create index halodb.idx_gom_e2br3_argus_icsr_message_queue_entity_id on
    halodb.gom_e2br3_argus_icsr_message_queue (
        entity_id
    );

