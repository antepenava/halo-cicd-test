-- liquibase formatted sql
-- changeset HALODB:1764329715575 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\report_signal_master_list.sql
-- sqlcl_snapshot src/database/halodb/tables/report_signal_master_list.sql:null:f1033049fa2369970138ee37626103eaf9768eb3:create

create table halodb.report_signal_master_list (
    master_id number(38, 10),
    revision  number(38, 10),
    entity_id number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
);

