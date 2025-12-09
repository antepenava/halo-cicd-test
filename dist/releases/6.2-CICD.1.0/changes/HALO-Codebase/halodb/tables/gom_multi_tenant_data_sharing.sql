-- liquibase formatted sql
-- changeset HALODB:1764329664766 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_multi_tenant_data_sharing.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_multi_tenant_data_sharing.sql:null:ac92aa7e014d01354b1f061a012f80486b8fd1c0:create

create table halodb.gom_multi_tenant_data_sharing (
    id                 number not null enable,
    source_tenant_id   number not null enable,
    target_tenant_id   number not null enable,
    module_ords_id     number not null enable,
    api_endpoint       varchar2(200 byte),
    created_date       timestamp(6) default current_timestamp not null enable,
    last_modified_date timestamp(6) not null enable,
    nullified_date     timestamp(6),
    entity_id          number not null enable
);

alter table halodb.gom_multi_tenant_data_sharing
    add constraint gom_multi_tenant_data_sharing_pk primary key ( id,
                                                                  entity_id )
        using index enable;

