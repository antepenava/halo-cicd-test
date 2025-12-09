-- liquibase formatted sql
-- changeset HALODB:1764329673179 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_tenants.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_tenants.sql:null:56da823f731e4480c1ae5306e55fd6f3d3ab98d5:create

create table halodb.gom_tenants (
    id                 number not null enable,
    tenant_id          number not null enable,
    tenant_name        varchar2(1000 char) not null enable,
    created_date       timestamp(6) default current_timestamp,
    last_modified_date timestamp(6),
    entity_id          number not null enable,
    tenant_environment varchar2(100 byte) not null enable
);

alter table halodb.gom_tenants add constraint gom_tenants_id unique ( id )
    using index enable;

alter table halodb.gom_tenants
    add constraint gom_tenants_pk primary key ( id,
                                                entity_id )
        using index enable;

