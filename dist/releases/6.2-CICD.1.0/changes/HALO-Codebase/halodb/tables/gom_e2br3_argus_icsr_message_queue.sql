-- liquibase formatted sql
-- changeset HALODB:1764329650543 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_e2br3_argus_icsr_message_queue.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_e2br3_argus_icsr_message_queue.sql:null:c2e41665d09001028afc0f6e5a333cfd2f363cc1:create

create table halodb.gom_e2br3_argus_icsr_message_queue (
    error_timestamp timestamp(6),
    json_data       clob,
    entity_id       number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
)
    parallel;

