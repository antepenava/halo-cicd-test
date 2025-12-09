-- liquibase formatted sql
-- changeset HALODB:1764329644574 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_capa_x_group.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_capa_x_group.sql:null:41903f55e4307884a99359d9106fcabb585e6997:create

create table halodb.gom_capa_x_group (
    cxg_id             number default halo.gom_capa_x_group_seq.nextval,
    cxg_capaid         number,
    cxg_groupid        number,
    capa_revision      number default 1 not null enable,
    last_modified_date timestamp(6) default current_timestamp not null enable,
    entity_id          number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
)
    parallel;

create unique index halodb.gom_capa_x_group_pk on
    halodb.gom_capa_x_group (
        cxg_id
    );

alter table halodb.gom_capa_x_group
    add constraint gom_capa_x_group_pk
        primary key ( cxg_id )
            using index halodb.gom_capa_x_group_pk enable;

