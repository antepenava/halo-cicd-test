-- liquibase formatted sql
-- changeset HALODB:1764329644461 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_burn_links.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_burn_links.sql:null:2583dca20733bdbdf95fc4a94d06ebdf9c7f9a73:create

create table halodb.gom_burn_links (
    id            number default halo.gom_burn_links_seq.nextval,
    created       timestamp(6) default current_timestamp,
    used          timestamp(6),
    user_login_id varchar2(255 char),
    hash          varchar2(255 char),
    entity_id     number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
)
    parallel;

create unique index halodb.gom_burn_links_pk on
    halodb.gom_burn_links (
        id
    );

alter table halodb.gom_burn_links
    add constraint gom_burn_links_id_nn check ( id is not null ) enable;

alter table halodb.gom_burn_links
    add constraint gom_burn_links_pk
        primary key ( id )
            using index halodb.gom_burn_links_pk enable;

