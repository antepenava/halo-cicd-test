-- liquibase formatted sql
-- changeset HALODB:1764329660672 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_e2br3_icsr_json_import_log.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_e2br3_icsr_json_import_log.sql:null:f80548bbba3448e0844259bd4d7cf71e5ddd8fc9:create

create table halodb.gom_e2br3_icsr_json_import_log (
    record_date    timestamp(6),
    type           varchar2(500 char),
    module         varchar2(500 char),
    data           clob,
    entertprise_id varchar2(20 char),
    entity_id      number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
)
    parallel;

