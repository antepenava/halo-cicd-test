-- liquibase formatted sql
-- changeset HALODB:1764329670476 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_rmd_x_territory.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_rmd_x_territory.sql:null:f1fd04b5678abdcd6e9e9994ab42d7e52b04daa4:create

create table halodb.gom_rmd_x_territory (
    rxt_id             number default halo.gom_rmd_x_territory_seq.nextval,
    rxt_rmdid          number,
    rxt_territoryid    number,
    rmd_revision       number default 1 not null enable,
    last_modified_date timestamp(6) default current_timestamp,
    entity_id          number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
)
    parallel;

create unique index halodb.gom_rmd_x_territory_pk on
    halodb.gom_rmd_x_territory (
        rxt_id
    );

alter table halodb.gom_rmd_x_territory
    add constraint gom_rmd_x_territory_pk
        primary key ( rxt_id )
            using index halodb.gom_rmd_x_territory_pk enable;

