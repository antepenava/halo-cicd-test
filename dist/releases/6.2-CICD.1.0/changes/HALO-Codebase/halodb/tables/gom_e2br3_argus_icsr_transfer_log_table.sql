-- liquibase formatted sql
-- changeset HALODB:1764329650615 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_e2br3_argus_icsr_transfer_log_table.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_e2br3_argus_icsr_transfer_log_table.sql:null:b036c81d5fb9424cfbe572b9c6ab0ba0ed0feed9:create

create table halodb.gom_e2br3_argus_icsr_transfer_log_table (
    error_timestamp timestamp(6),
    message         varchar2(2000 char),
    text            clob,
    entity_id       number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
)
    parallel;

