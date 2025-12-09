-- liquibase formatted sql
-- changeset HALODB:1764329097328 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\gom_process_child_con.sql
-- sqlcl_snapshot src/database/halodb/indexes/gom_process_child_con.sql:null:eaf1ec5bb06d634749097376b4b9f563eb555025:create

create unique index halodb.gom_process_child_con on
    halodb.gom_process_child (
        child_id,
        child_revision,
        child_sequence_no,
        page_id,
        entity_id
    );

