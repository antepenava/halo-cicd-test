-- liquibase formatted sql
-- changeset HALODB:1764329715757 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\result_report_data.sql
-- sqlcl_snapshot src/database/halodb/tables/result_report_data.sql:null:0c743fbc334dfede934442026653ba64082aad8e:create

create table halodb.result_report_data (
    master_id           number,
    record_revision     number,
    incident_product_id number,
    product_event_id    number,
    rno                 number
);

