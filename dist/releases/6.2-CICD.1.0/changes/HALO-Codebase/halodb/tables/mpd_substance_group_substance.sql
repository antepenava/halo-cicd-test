-- liquibase formatted sql
-- changeset HALODB:1764329713348 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\mpd_substance_group_substance.sql
-- sqlcl_snapshot src/database/halodb/tables/mpd_substance_group_substance.sql:null:2ea4076c89e6c402026489e6d9b932b0e6090e7f:create

create table halodb.mpd_substance_group_substance (
    mpd_substance_id                 number,
    mpd_substance_group_id           number,
    mpd_substance_group_substance_id number default halo.seq_mpd_substance_group_substance_pk.nextval not null disable,
    last_modified_date               timestamp(6) default current_timestamp,
    entity_id                        number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null disable
);

alter table halodb.mpd_substance_group_substance add constraint pk_mpd_substance_group_substance primary key ( mpd_substance_group_substance_id
) disable;

