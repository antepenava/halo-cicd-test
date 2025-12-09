-- liquibase formatted sql
-- changeset HALODB:1764329715396 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\record_series.sql
-- sqlcl_snapshot src/database/halodb/tables/record_series.sql:null:acc953103c7bc2c9cc4327b68bc9c62acd8641ff:create

create table halodb.record_series (
    series_id   number,
    delete_time timestamp(6),
    deleted     number(1, 0),
    master_id   number,
    create_time timestamp(6) default current_timestamp,
    comments    varchar2(4000 char),
    status_id   number,
    category_id number,
    entity_id   number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
)
    parallel;

alter table halodb.record_series
    add constraint record_series_master_id_nn check ( master_id is not null ) enable;

