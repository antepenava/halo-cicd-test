-- liquibase formatted sql
-- changeset HALODB:1764329713093 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\mpd_substance_group.sql
-- sqlcl_snapshot src/database/halodb/tables/mpd_substance_group.sql:null:5f7b5dd09d6faa1bb69704b2af185c50e5ef3b6d:create

create table halodb.mpd_substance_group (
    substance_group_type_id  number,
    base_substance_halo_code varchar2(60 char),
    mpd_st_source_id         number,
    sender_local_code        varchar2(60 char),
    master_id                number not null disable,
    revision                 number not null disable,
    mpd_substance_group_id   number default halo.seq_mpd_substance_group_pk.nextval not null disable,
    comment_sub_grp          varchar2(2000 char),
    last_modified_date       timestamp(6) default current_timestamp not null disable,
    suppress_coding_flag     number(1, 0),
    entity_id                number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null disable,
    halo_code                varchar2(43 byte) generated always as ( 'SGR' || trim(to_char(master_id)) ) virtual,
    mpd_pi_id                number,
    name_variation_type_id   number default 3
);

create unique index halodb.idx_mpd_sub_grp_pk on
    halodb.mpd_substance_group (
        mpd_substance_group_id
    );

alter table halodb.mpd_substance_group add constraint ak_mpd_sub_group_master_rev unique ( master_id,
                                                                                           revision ) disable;

alter table halodb.mpd_substance_group
    add constraint mpd_substance_group_pk
        primary key ( mpd_substance_group_id )
            using index halodb.idx_mpd_sub_grp_pk enable;

