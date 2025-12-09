-- liquibase formatted sql
-- changeset HALODB:1764329144790 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_textract_queue_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_textract_queue_entity_id.sql:null:77032fc0733e82a8f08da374118b961b9d610318:create

create index halodb.idx_gom_textract_queue_entity_id on
    halodb.gom_textract_queue (
        entity_id
    );

