-- liquibase formatted sql
-- changeset HALODB:1764329715499 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\report_signal_config_det.sql
-- sqlcl_snapshot src/database/halodb/tables/report_signal_config_det.sql:null:a9af5a92ea26f24924e824a6dded55e6d84b83f6:create

create table halodb.report_signal_config_det (
    parameter varchar2(50 byte),
    value     varchar2(200 byte),
    entity_id number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
);

