-- liquibase formatted sql
-- changeset HALODB:1764329115848 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_ack_imp_queue_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_ack_imp_queue_entity_id.sql:null:2002703a618d5e678361376e9f17841fa78045f2:create

create index halodb.idx_gom_e2br3_ack_imp_queue_entity_id on
    halodb.gom_e2br3_ack_imp_queue (
        entity_id
    );

