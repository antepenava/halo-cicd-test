-- liquibase formatted sql
-- changeset HALODB:1764329660727 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_e2br3_icsr_message_queue.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_e2br3_icsr_message_queue.sql:null:1821e80ffd48e74f1784ebc643231e6cadcafa96:create

create table halodb.gom_e2br3_icsr_message_queue (
    error_timestamp timestamp(6),
    json_data       clob,
    entity_id       number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
)
    parallel;

