-- liquibase formatted sql
-- changeset HALODB:1764329647198 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_cvw_export_status_queue.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_cvw_export_status_queue.sql:null:1142246a1e5f99db56a72857c0c82b197dd98836:create

create table halodb.gom_cvw_export_status_queue (
    queue_id           number(38, 0) default halo.gom_cvw_export_status_queue_seq.nextval,
    master_id          number(38, 0),
    status             number(1, 0),
    revision           number(38, 0),
    entity_id          number default 1,
    last_modified_date timestamp(6) default current_timestamp
);

alter table halodb.gom_cvw_export_status_queue add primary key ( queue_id )
    using index enable;

