-- liquibase formatted sql
-- changeset HALODB:1764329670247 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_rmd_x_rmm.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_rmd_x_rmm.sql:null:55f0b573ab6d51401a69d0cd56c883e3ff686c1c:create

create table halodb.gom_rmd_x_rmm (
    rxr_id             number default halo.gom_rmd_x_rmm_seq.nextval,
    rxr_rmdid          number,
    rxr_rmmid          number,
    rmd_revision       number default 1 not null enable,
    rmm_revision       number default 1 not null enable,
    last_modified_date timestamp(6) default current_timestamp,
    entity_id          number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
)
    parallel;

create unique index halodb.gom_rmd_x_rmm_pk on
    halodb.gom_rmd_x_rmm (
        rxr_id
    );

alter table halodb.gom_rmd_x_rmm
    add constraint gom_rmd_x_rmm_pk
        primary key ( rxr_id )
            using index halodb.gom_rmd_x_rmm_pk enable;

